$ErrorActionPreference = 'Stop'
$pnFixtureRoot = Split-Path (Split-Path $PSScriptRoot -Parent) -Parent
$pnFixtureAudit = Join-Path $pnFixtureRoot 'build/live-audit-20261006'
$pnFixtureJava = Join-Path $pnFixtureRoot 'Tools/java/jdk-17.0.20.1+1/bin'
$pnFixtureClasses = Join-Path $pnFixtureRoot 'build/gba-party-reader-check/classes'
New-Item -ItemType Directory -Force -Path $pnFixtureClasses | Out-Null
& (Join-Path $pnFixtureJava 'javac.exe') -encoding UTF-8 --release 8 -classpath 'Tools/android-platform/android-35/android.jar;build/about/about-page.jar;build/about/stubs' -d $pnFixtureClasses Android/source/com/chimeragaming/pixelnavigator/ui/GbaPokemonRecord.java Android/source/com/chimeragaming/pixelnavigator/ui/PokemonRamReader.java Android/source/com/chimeragaming/pixelnavigator/ui/CrystalNativeMenus.java Android/source/com/chimeragaming/pixelnavigator/ui/UnboundNativeMenus.java Android/source/com/chimeragaming/pixelnavigator/ui/OdysseyRamActions.java Android/source/com/chimeragaming/pixelnavigator/ui/PokemonGamePages.java Scripts/tests/GbaPokemonRecordFixtureTests.java Scripts/tests/GbaBagCapturedFixtureTests.java Scripts/tests/OdysseyRamActionsFixtureTests.java Scripts/tests/GbaCloverSnapshotFixtureTests.java Scripts/tests/GbaSeaglassPartyFixtureTests.java Scripts/tests/CrystalExperienceFixtureTests.java Scripts/tests/PokemonNativeMenuStatusFixtureTests.java
if ($LASTEXITCODE -ne 0) { throw 'Captured fixture compilation failed' }
function Get-NativePartyFixture([string]$Game) {
    $pnFixtureFile = Get-ChildItem -LiteralPath (Join-Path $pnFixtureAudit "$Game/native-party-memory") -Recurse -File -Filter 0-ram.bin | Select-Object -First 1
    if (!$pnFixtureFile) { throw "Native fixture unavailable: $Game" }
    return $pnFixtureFile
}
$pnFixtureRecordArgs = @('build/live-audit-20261006/unbound/native-summary/audit-unbound-summary/0-ram.bin','build/issues/glazed-party-ram/0-ram.bin','build/issues/unbound-en.gba')
foreach ($pnFixtureGame in @('pokemon_emerald_rogue','pokemon_odyssey')) { $pnFixtureRecordArgs += (Get-NativePartyFixture $pnFixtureGame).FullName }
$pnFixtureRecordArgs += @('build/issues/unbound-fr.gba','build/gba-party-comparisons/roms/pokemon_glazed.gba')
$pnFixtureRecordArgs += (Get-NativePartyFixture 'pokemon_elysium_part_b').FullName
$pnFixtureRecordArgs += 'build/gba-party-comparisons/roms/pokemon_elysium_part_b.gba'
$pnFixtureLazarusRam = Get-NativePartyFixture 'pokemon_lazarus'
$pnFixtureRecordArgs += @($pnFixtureLazarusRam.FullName,(Join-Path $pnFixtureLazarusRam.DirectoryName '0-iram.bin'),'build/gba-party-comparisons/roms/pokemon_lazarus.gba')
$pnFixtureRecordArgs += (Get-NativePartyFixture 'mariomon').FullName
$pnFixtureRecordArgs += 'build/gba-party-comparisons/roms/pokemon_odyssey.gba'
$pnFixtureClasspath = "$pnFixtureClasses;Tools/android-platform/android-35/android.jar;build/about/about-page.jar;build/about/stubs"
& (Join-Path $pnFixtureJava 'java.exe') -cp $pnFixtureClasspath GbaPokemonRecordFixtureTests @pnFixtureRecordArgs
if ($LASTEXITCODE -ne 0) { throw 'Captured party fixture failed' }
$pnFixtureOdyssey = Get-NativePartyFixture 'pokemon_odyssey'
& (Join-Path $pnFixtureJava 'java.exe') -cp $pnFixtureClasspath OdysseyRamActionsFixtureTests 'build/gba-party-comparisons/roms/pokemon_odyssey.gba' $pnFixtureOdyssey.FullName (Join-Path $pnFixtureOdyssey.DirectoryName '0-iram.bin')
if ($LASTEXITCODE -ne 0) { throw 'Odyssey action fixture failed' }
$pnFixtureBagArgs = @()
foreach ($pnFixtureGame in @('pokemon_odyssey','pokemon_elysium_part_b','pokemon_heart_and_soul','pokemon_soulgold','pokemon_hlw','pokemon_lazarus','pokemon_wishes_of_tomorrow','mariomon')) {
    $pnFixtureBagArgs += (Get-NativePartyFixture $pnFixtureGame).FullName
    $pnFixtureBagArgs += "build/gba-party-comparisons/roms/$pnFixtureGame.gba"
}
$pnFixtureRogueBag = Get-ChildItem -LiteralPath (Join-Path $pnFixtureAudit 'pokemon_emerald_rogue/native-bag-confirmed-memory') -Recurse -File -Filter 0-ram.bin | Select-Object -First 1
if (!$pnFixtureRogueBag) { throw 'Rogue native Bag fixture unavailable' }
$pnFixtureBagArgs += @($pnFixtureRogueBag.FullName,(Join-Path $pnFixtureRogueBag.DirectoryName '0-iram.bin'),'build/gba-party-comparisons/roms/pokemon_emerald_rogue.gba')
$pnFixtureHearthBag = Get-ChildItem -LiteralPath (Join-Path $pnFixtureAudit 'pokemon_hearth/native-bag-memory') -Recurse -File -Filter 0-ram.bin | Select-Object -First 1
if (!$pnFixtureHearthBag) { throw 'Hearth native Bag fixture unavailable' }
$pnFixtureBagArgs += @($pnFixtureHearthBag.FullName,'build/gba-party-comparisons/roms/pokemon_hearth.gba')
$pnFixtureDreamBag = Get-ChildItem -LiteralPath (Join-Path $pnFixtureAudit 'pokemon_dreamstone_mysteries/native-bag-memory') -Recurse -File -Filter 0-ram.bin | Select-Object -First 1
if (!$pnFixtureDreamBag) { throw 'Dreamstone native Bag fixture unavailable' }
$pnFixtureBagArgs += @($pnFixtureDreamBag.FullName,'build/gba-party-comparisons/roms/pokemon_dreamstone_mysteries.gba')
$pnFixtureEliteBag = Get-ChildItem -LiteralPath (Join-Path $pnFixtureAudit 'pokemon_elite_redux/native-bag-memory') -Recurse -File -Filter 0-ram.bin | Select-Object -First 1
if (!$pnFixtureEliteBag) { throw 'Elite Redux native Bag fixture unavailable' }
$pnFixtureBagArgs += @($pnFixtureEliteBag.FullName,(Join-Path $pnFixtureEliteBag.DirectoryName '0-iram.bin'),'build/gba-party-comparisons/roms/pokemon_elite_redux.gba')
$pnFixtureSeaglassBag = Get-ChildItem -LiteralPath (Join-Path $pnFixtureAudit 'pokemon_emerald_seaglass/native-bag-memory') -Recurse -File -Filter 0-ram.bin | Select-Object -First 1
if (!$pnFixtureSeaglassBag) { throw 'Seaglass native Bag fixture unavailable' }
$pnFixtureBagArgs += @($pnFixtureSeaglassBag.FullName,'build/gba-party-comparisons/roms/pokemon_emerald_seaglass.gba')
$pnFixtureCrownBag = Get-ChildItem -LiteralPath (Join-Path $pnFixtureAudit 'pokemon_crown/native-bag-memory') -Recurse -File -Filter 0-ram.bin | Select-Object -First 1
if (!$pnFixtureCrownBag) { throw 'Crown native Bag fixture unavailable' }
$pnFixtureBagArgs += @($pnFixtureCrownBag.FullName,'build/gba-party-comparisons/roms/pokemon_crown.gba')
& (Join-Path $pnFixtureJava 'java.exe') -cp $pnFixtureClasspath GbaBagCapturedFixtureTests @pnFixtureBagArgs
if ($LASTEXITCODE -ne 0) { throw 'Captured bag fixture failed' }
$pnFixtureCloverBag = Get-ChildItem -LiteralPath (Join-Path $pnFixtureAudit 'pokemon_clover/native-bag-confirmed-memory') -Recurse -File -Filter 0-ram.bin | Select-Object -First 1
if (!$pnFixtureCloverBag) { throw 'Clover native Bag snapshot fixture unavailable' }
& (Join-Path $pnFixtureJava 'java.exe') -cp $pnFixtureClasspath GbaCloverSnapshotFixtureTests $pnFixtureCloverBag.FullName 'build/gba-party-comparisons/roms/pokemon_clover.gba'
if ($LASTEXITCODE -ne 0) { throw 'Captured Clover snapshot fixture failed' }
& (Join-Path $pnFixtureJava 'java.exe') -cp $pnFixtureClasspath com.chimeragaming.pixelnavigator.ui.CrystalExperienceFixtureTests
if ($LASTEXITCODE -ne 0) { throw 'Crystal experience fixture failed' }
& (Join-Path $pnFixtureJava 'java.exe') -cp $pnFixtureClasspath com.chimeragaming.pixelnavigator.ui.PokemonNativeMenuStatusFixtureTests
if ($LASTEXITCODE -ne 0) { throw 'Native menu status fixture failed' }
& (Join-Path $pnFixtureJava 'java.exe') -cp $pnFixtureClasspath GbaSeaglassPartyFixtureTests $pnFixtureSeaglassBag.FullName 'build/gba-party-comparisons/roms/pokemon_emerald_seaglass.gba'
if ($LASTEXITCODE -ne 0) { throw 'Seaglass native Party fixture failed' }
