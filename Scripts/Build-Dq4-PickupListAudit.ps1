$ErrorActionPreference='Stop'
$projectRoot=Split-Path $PSScriptRoot -Parent
Set-Location -LiteralPath $projectRoot
$taskRoot='build/dq4-ps1-053/pickup-list-audit'
$taskJava='Tools/java/jdk-17.0.20.1+1/bin'
New-Item -ItemType Directory -Path "$taskRoot/classes","$taskRoot/dex","$taskRoot/ram" -Force | Out-Null
function Check([string]$step){if($LASTEXITCODE -ne 0){throw "$step failed"}}
$taskSources=@('DragonQuestIVState.java','DragonQuestIVWorldState.java','DragonQuestIVItemNames.java','DragonQuestIVAtlas.java','DragonQuestIVScene.java','DragonQuestIVScenePainter.java','DragonQuestIVCameraView.java','DragonQuestIVPickupList.java') | ForEach-Object { 'Android/source/com/chimeragaming/pixelnavigator/games/dragonquestiv/'+$_ }
$taskSources+=@('Scripts/tests/device/Dq4OffscreenAudit.java','Scripts/tests/device/Dq4PickupListAudit.java')
& "$taskJava/javac.exe" --release 8 -classpath 'Tools/android-platform/android-35/android.jar;build/about/classes;build/about/stubs' -d "$taskRoot/classes" @taskSources
Check 'Camera audit compilation'
& "$taskJava/jar.exe" cf "$taskRoot/audit.jar" -C "$taskRoot/classes" .
Check 'Camera audit archive'
& "$taskJava/java.exe" -cp Tools/android-build-tools/android-15/lib/d8.jar com.android.tools.r8.D8 --min-api 26 --lib Tools/android-platform/android-35/android.jar --output "$taskRoot/dex" "$taskRoot/audit.jar"
Check 'Camera audit DEX'
Write-Output "Private pickup-list audit: $taskRoot/dex/classes.dex"
