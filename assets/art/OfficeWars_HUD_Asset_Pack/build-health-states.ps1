$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$src = Join-Path $root 'sprites/health'
$dst = Join-Path $root 'sprites/health_stages'
New-Item -ItemType Directory -Force $dst | Out-Null
$manifestPath = Join-Path $root 'atlas-manifest.json'
$manifest = @(Get-Content -LiteralPath $manifestPath -Raw | ConvertFrom-Json) | Where-Object {$_.path -notlike 'sprites/health_stages/*'}
$new = [System.Collections.Generic.List[Object]]::new()
foreach ($player in @('p1','p2')) {
    $frame = Join-Path $src "health_frame_$player.png"
    $x = if ($player -eq 'p1') {151} else {60}
    $y = 106
    $w = if ($player -eq 'p1') {675} else {682}
    $h = 68
    foreach ($hp in @(100,75,50,25,10,0)) {
        $name = "health_${player}_${hp}"
        $out = Join-Path $dst "$name.png"
        if ($hp -eq 0) {
            Copy-Item -LiteralPath $frame -Destination $out -Force
        } else {
            $critical = ($hp -le 25)
            $fill = if ($critical) {'health_fill_critical.png'} else {"health_fill_$player.png"}
            $crop = if ($critical) {'815x74+36+47'} else {'813x71+38+44'}
            $clip = [int][math]::Round($w*$hp/100)
            $offset = if ($player -eq 'p1') {$w-$clip} else {0}
            $placeX = $x+$offset
            # Layer already-created artwork, never squeeze the fill as health drops.
            $cmd = @($frame,'(', (Join-Path $src $fill),'-crop',$crop,'+repage')
            if ($player -eq 'p2') {$cmd += '-flop'}
            $cmd += @('-resize',"${w}x${h}!",'-crop',"${clip}x${h}+${offset}+0",'+repage',')','-geometry',"+${placeX}+${y}",'-compose','over','-composite','-define','png:color-type=6',$out)
            & magick @cmd
            if ($LASTEXITCODE -ne 0) {throw "Compositing $name failed"}
        }
        $new.Add([ordered]@{id=$name;path="sprites/health_stages/$name.png";width=887;height=226;healthPercent=$hp;source='Composited from sprites/health original PNG layers';player=$player})
    }
}
@($manifest)+@($new.ToArray()) | ConvertTo-Json -Depth 6 | Set-Content -LiteralPath $manifestPath -Encoding UTF8
Write-Output "Built $($new.Count) health state snapshots."
