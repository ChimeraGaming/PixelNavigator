$ErrorActionPreference = 'Stop'
$projectRoot = Split-Path $PSScriptRoot -Parent
$javaRoot = (Get-ChildItem -LiteralPath "$projectRoot/Tools/java" -Directory | Select-Object -First 1).FullName
$output = Join-Path $projectRoot 'build/tests/apk-chooser/classes'
New-Item -ItemType Directory -Path $output -Force | Out-Null
$fixtures = Get-ChildItem -LiteralPath "$projectRoot/Scripts/tests/fixtures/updater" -Filter '*.java' -Recurse | Select-Object -ExpandProperty FullName
& "$javaRoot/bin/javac.exe" -encoding UTF-8 --release 8 -d $output @fixtures
if ($LASTEXITCODE -ne 0) { throw 'APK selection fixtures did not compile' }
# The release bridge/catalog class files come from the production Android helper compilation.
& "$javaRoot/bin/javac.exe" -encoding UTF-8 --release 8 -cp "$output;$projectRoot/build/about/classes" -d $output "$projectRoot/Android/source/com/chimeragaming/pixelnavigator/ui/ReleaseBuildPolicy.java" "$projectRoot/Android/source/com/chimeragaming/pixelnavigator/ui/ReleaseChannelCatalog.java" "$projectRoot/Scripts/tests/ReleaseApkSelectionTest.java" "$projectRoot/Scripts/tests/ReleaseChannelCatalogTest.java" "$projectRoot/Scripts/tests/ReleaseBuildPolicyTest.java"
if ($LASTEXITCODE -ne 0) { throw 'APK selection test did not compile' }
& "$javaRoot/bin/java.exe" -cp "$output;$projectRoot/build/about/classes" ReleaseApkSelectionTest
if ($LASTEXITCODE -ne 0) { throw 'APK selection checks failed' }
& "$javaRoot/bin/java.exe" -cp "$output;$projectRoot/build/about/classes" ReleaseChannelCatalogTest
if ($LASTEXITCODE -ne 0) { throw 'Release channel checks failed' }

& "$javaRoot/bin/java.exe" -cp "$output;$projectRoot/build/about/classes" ReleaseBuildPolicyTest
if ($LASTEXITCODE -ne 0) { throw 'Build-aware update policy checks failed' }
