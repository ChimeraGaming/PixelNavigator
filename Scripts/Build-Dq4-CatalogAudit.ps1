$ErrorActionPreference='Stop'
$projectRoot=Split-Path $PSScriptRoot -Parent
Set-Location -LiteralPath $projectRoot
$taskRoot=Join-Path $projectRoot 'build/dq4-ps1-053/catalog-audit'
$taskJava=Join-Path $projectRoot 'Tools/java/jdk-17.0.20.1+1/bin'
New-Item -ItemType Directory -Path "$taskRoot/classes","$taskRoot/dex" -Force | Out-Null
function Check([string]$name){if($LASTEXITCODE -ne 0){throw "$name failed"}}
& "$taskJava/javac.exe" --release 8 -classpath 'Tools/android-platform/android-35/android.jar;build/dq4-ps1-053/offscreen-audit/classes;build/about/classes' -d "$taskRoot/classes" Scripts/tests/device/Dq4CatalogAudit.java
Check 'Catalog audit compilation'
Get-ChildItem build/dq4-ps1-053/offscreen-audit/classes/com/chimeragaming/pixelnavigator/games/dragonquestiv -Filter 'Dq4OffscreenAudit*.class' | Copy-Item -Destination "$taskRoot/classes/com/chimeragaming/pixelnavigator/games/dragonquestiv" -Force
& "$taskJava/jar.exe" cf "$taskRoot/audit.jar" -C "$taskRoot/classes" .
Check 'Catalog audit archive'
& "$taskJava/java.exe" -cp Tools/android-build-tools/android-15/lib/d8.jar com.android.tools.r8.D8 --min-api 26 --lib Tools/android-platform/android-35/android.jar --output "$taskRoot/dex" "$taskRoot/audit.jar"
Check 'Catalog audit DEX'
Write-Output "Unattached catalog audit: $taskRoot/dex/classes.dex"
