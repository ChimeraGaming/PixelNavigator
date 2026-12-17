# Maintained Java helpers

The Java package root is `com/chimeragaming/pixelnavigator/`:

- `games/` contains game-specific readers, maps, rendering and tracking.
- `ui/` contains interface helpers, launch/configuration flows and shared companion
  support. Some game-specific menu code remains here because recovered callers
  refer to its existing package names.
- `assets/` contains application asset support.

`Scripts/Compile-Helpers.ps1` compiles these files against Android API 35 and the
maintained signatures in `Scripts/compile-stubs/`, converts them to dex, and
replaces the corresponding classes in the build's staged smali tree. Edit Java
for these maintained classes. Follow [Building](../../Documentation/GettingStarted/Building.md)
to compile them as part of an isolated unsigned build.

Other application classes are maintained in `Android/smali_classes*/` in the
recovered apktool layout. Those folders also contain separately licensed library
code. See [architecture](../../Documentation/Development/Architecture.md) and
[third-party notices](../../NOTICE.md) before changing assembly packages.

Keep existing class/package names when using reflective callers. A normal Java
compile alone does not detect a string-based smali reference to a renamed class.
