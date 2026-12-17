$ErrorActionPreference='Stop'
$projectRoot=[IO.Path]::GetFullPath((Join-Path $PSScriptRoot '../../..'))
$javaRoot=(Get-ChildItem -LiteralPath (Join-Path $projectRoot 'Tools/java') -Directory | Select-Object -First 1).FullName
$classes=Join-Path $projectRoot 'build/ff6-advance/lookup-research/classes'
$apktool=Join-Path $projectRoot 'Tools/apktool.jar'
New-Item -ItemType Directory -Path $classes -Force | Out-Null
$policy=Join-Path $projectRoot 'Android/source/com/chimeragaming/pixelnavigator/ui/RomLookupPolicy.java'
& "$javaRoot/bin/javac.exe" -encoding UTF-8 --release 8 -cp $apktool -d $classes $policy (Join-Path $PSScriptRoot 'RomLookupPolicyTest.java')
if($LASTEXITCODE -ne 0){throw 'ROM lookup regression test compilation failed'}
& "$javaRoot/bin/java.exe" -cp "$classes;$apktool" com.chimeragaming.pixelnavigator.ui.RomLookupPolicyTest $projectRoot
if($LASTEXITCODE -ne 0){throw 'ROM lookup regression checks failed'}
