$ErrorActionPreference='Stop'
$projectRoot=Split-Path $PSScriptRoot -Parent
Set-Location -LiteralPath $projectRoot
$taskJava=(Get-ChildItem -LiteralPath 'Tools/java' -Directory | Select-Object -First 1).FullName
$taskRoot=[IO.Path]::GetFullPath((Join-Path $projectRoot 'build/dq4-ps1-053/offscreen-audit'))
$taskAndroid=Join-Path $projectRoot 'Tools/android-platform/android-35/android.jar'
New-Item -ItemType Directory -Path "$taskRoot/classes","$taskRoot/dex" -Force | Out-Null
$taskSources=@('DragonQuestIVState.java','DragonQuestIVWorldState.java','DragonQuestIVItemNames.java','DragonQuestIVAtlas.java','DragonQuestIVTrackingView.java') | ForEach-Object { Join-Path $projectRoot "Android/source/com/chimeragaming/pixelnavigator/games/dragonquestiv/$_" }
$taskSources+=Join-Path $projectRoot 'Android/source/com/chimeragaming/pixelnavigator/ui/GameWaitingArt.java'
$taskSources+=Join-Path $projectRoot 'Scripts/tests/device/Dq4OffscreenAudit.java'
function Check([string]$label){if($LASTEXITCODE -ne 0){throw "$label failed"}}
& "$taskJava/bin/javac.exe" -encoding UTF-8 --release 8 -classpath "$taskAndroid;$projectRoot/build/about/classes;$projectRoot/build/about/stubs" -d "$taskRoot/classes" @taskSources
Check 'DQ4 offscreen audit compilation'
& "$taskJava/bin/jar.exe" cf "$taskRoot/audit.jar" -C "$taskRoot/classes" .
Check 'DQ4 offscreen audit JAR'
& "$taskJava/bin/java.exe" -cp 'Tools/android-build-tools/android-15/lib/d8.jar' com.android.tools.r8.D8 --min-api 26 --lib $taskAndroid --output "$taskRoot/dex" "$taskRoot/audit.jar"
Check 'DQ4 offscreen audit DEX'
Write-Output "Read-only offscreen audit DEX: $taskRoot/dex/classes.dex"
