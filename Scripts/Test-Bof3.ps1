$ErrorActionPreference='Stop'
$projectRoot=Split-Path $PSScriptRoot -Parent
$javaRoot=(Get-ChildItem -LiteralPath "$projectRoot/Tools/java" -Directory | Select-Object -First 1).FullName
$output=Join-Path $projectRoot 'build/tests/bof3/classes'
New-Item -ItemType Directory -Path $output -Force | Out-Null
$fixtures=Get-ChildItem -LiteralPath "$PSScriptRoot/tests/bof3/fixtures" -Filter '*.java' -Recurse | Select-Object -ExpandProperty FullName
& "$javaRoot/bin/javac.exe" -encoding UTF-8 --release 8 -d $output @fixtures
if($LASTEXITCODE -ne 0){throw 'BOF3 model fixtures did not compile'}
$classpath="$output;$projectRoot/build/about/classes;$projectRoot/Tools/android-platform/android-35/android.jar"
& "$javaRoot/bin/javac.exe" -encoding UTF-8 --release 8 -cp $classpath -d $output "$PSScriptRoot/tests/bof3/Bof3NativeStateTest.java"
if($LASTEXITCODE -ne 0){throw 'BOF3 state test did not compile'}
& "$javaRoot/bin/java.exe" -cp $classpath com.chimeragaming.pixelnavigator.games.breathoffireiii.Bof3NativeStateTest "$projectRoot/build/issues/bof3"
if($LASTEXITCODE -ne 0){throw 'BOF3 captured-state checks failed'}
