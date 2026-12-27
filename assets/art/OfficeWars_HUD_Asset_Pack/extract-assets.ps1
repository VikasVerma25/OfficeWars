$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$assets = Join-Path $root 'sprites'
$atlas = Join-Path $root 'atlases'
$entries = [System.Collections.Generic.List[object]]::new()
function Export-Sprite($sheet, $category, $name, $x, $y, $w, $h, $mirror=$false) {
    $dir = Join-Path $assets $category
    New-Item -ItemType Directory -Force $dir | Out-Null
    $file = Join-Path $dir "$name.png"
    $args = @((Join-Path $atlas "$sheet.png"), '-crop', "${w}x${h}+${x}+${y}", '+repage')
    if ($mirror) { $args += '-flop' }
    $args += @('-define', 'png:color-type=6', $file)
    & magick @args
    if ($LASTEXITCODE -ne 0) { throw "Could not extract $name" }
    $entries.Add([ordered]@{
        id=$name; path="sprites/$category/$name.png"; source="atlases/$sheet.png"
        sourceRect=@{x=$x;y=$y;width=$w;height=$h}; width=$w; height=$h; mirrored=$mirror
    })
}

# Frame and overlay layers. Use these with runtime clipping, not width scaling.
Export-Sprite 'hud-core' 'health' 'health_frame_p1' 0 0 887 226
Export-Sprite 'hud-core' 'health' 'health_frame_p2' 887 0 887 226
Export-Sprite 'hud-core' 'health' 'health_fill_p1' 0 249 887 150
Export-Sprite 'hud-core' 'health' 'health_fill_p2' 887 249 887 150
Export-Sprite 'hud-core' 'health' 'health_fill_critical' 0 427 887 150
Export-Sprite 'hud-core' 'health' 'health_fill_damage_trail' 887 427 887 150
Export-Sprite 'hud-core' 'portrait' 'portrait_nameplate_p1' 0 578 887 309
Export-Sprite 'hud-core' 'portrait' 'portrait_nameplate_p2' 887 578 887 309

# Fixed cell dimensions maintain registration as power stages change.
$ys = @(14,226,440,652)
for ($r=0; $r -lt 4; $r++) {
    for ($c=0; $c -lt 2; $c++) {
        $player = if ($r -lt 2) {'p1'} else {'p2'}
        $stage = ($r % 2)*2 + $c
        Export-Sprite 'power-states' 'power' "power_${player}_${stage}" ($c*887) $ys[$r] 887 215 ($player -eq 'p2')
    }
}

$icons = @(
    'timer_normal','timer_urgent','quarter_label',
    'quarter_empty','quarter_won_p1','quarter_won_p2',
    'status_guard','status_attack','status_critical',
    'ultimate_charging','ultimate_ready','ultimate_cooldown'
)
for ($i=0; $i -lt $icons.Length; $i++) {
    $r = [math]::Floor($i/3)
    $c = $i%3
    $category = if ($i -lt 2) {'timer'} elseif($i -lt 6) {'quarters'} elseif($i -lt 9) {'status'} else {'ultimate'}
    Export-Sprite 'status-icons' $category $icons[$i] ($c*362) ($r*362) 362 362
}

$callouts = @('quarter_1','fight','counter','critical','combo','ultimate_ready_text','time_up','ko')
$bounds = @(0,320,642,945,1263)
for ($i=0; $i -lt $callouts.Length; $i++) {
    $r=[math]::Floor($i/2); $c=$i%2
    Export-Sprite 'combat-callouts' 'callouts' $callouts[$i] ($c*623) $bounds[$r] 623 ($bounds[$r+1]-$bounds[$r])
}

$results = @('you_win','you_lose','draw','perfect','exceeds_expectations','needs_improvement')
$bounds = @(0,330,663,1024)
for ($i=0; $i -lt $results.Length; $i++) {
    $r=[math]::Floor($i/2); $c=$i%2
    Export-Sprite 'result-banners' 'results' $results[$i] ($c*768) $bounds[$r] 768 ($bounds[$r+1]-$bounds[$r])
}

$entries | ConvertTo-Json -Depth 5 | Set-Content -Encoding UTF8 (Join-Path $root 'atlas-manifest.json')
Write-Output "Exported $($entries.Count) transparent PNG sprites."
