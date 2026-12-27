$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$src = Join-Path $root 'sprites'
$dst = Join-Path $src 'portrait_states'
New-Item -ItemType Directory -Force $dst | Out-Null
$manifestPath = Join-Path $root 'atlas-manifest.json'
$manifest = @(Get-Content -LiteralPath $manifestPath -Raw | ConvertFrom-Json) | Where-Object {$_.path -notlike 'sprites/portrait_states/*'}
$new = [System.Collections.Generic.List[Object]]::new()
$badges = [ordered]@{guard='status/status_guard.png';attack='status/status_attack.png';critical='status/status_critical.png';ultimate='ultimate/ultimate_ready.png'}
foreach ($p in @('p1','p2')) {
    $frame = Join-Path $src "portrait/portrait_nameplate_$p.png"
    $x = if ($p -eq 'p1') {16} else {731}
    foreach ($state in $badges.Keys) {
        $name = "portrait_${p}_${state}"
        $out = Join-Path $dst "$name.png"
        & magick $frame '(' (Join-Path $src $badges[$state]) '-resize' '140x140' ')' '-geometry' "+${x}+155" '-compose' 'over' '-composite' '-define' 'png:color-type=6' $out
        if ($LASTEXITCODE -ne 0) {throw "Compositing $name failed"}
        $new.Add([ordered]@{id=$name;path="sprites/portrait_states/$name.png";width=887;height=309;source='Composited from original portrait and status PNG layers';state=$state;player=$p})
    }
}
@($manifest)+@($new.ToArray()) | ConvertTo-Json -Depth 6 | Set-Content -LiteralPath $manifestPath -Encoding UTF8
Write-Output "Built $($new.Count) portrait state snapshots."
