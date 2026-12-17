# Recovered library provenance

## Contents

- [01] [What was compared](#01-what-was-compared)
- [02] [Complete component matches](#02-complete-component-matches)
- [03] [Partial matches and notices](#03-partial-matches-and-notices)

## [01] What was compared

The recovered Gradle scaffold has an empty dependency block, and several APK
version files contain a Gradle task description instead of a version number.
They cannot supply an original dependency lockfile.

Official Maven Central and Google Maven artifacts were downloaded, hashed,
converted with the documented D8 toolchain at minimum API 26, and decoded with
Apktool 3.0.3. Each class was compared with the recovered assembly after
removing only blank lines, full-line comments, source-file directives and
debug-line directives. All instructions, registers, field values, annotations,
method descriptors and other directives remain significant.

The exact artifact URLs, hashes and comparison counts are recorded in
[provenance.json](provenance.json).

## [02] Complete component matches

| Upstream artifact | Matching classes |
| --- | --- |
| `org.jetbrains:annotations:13.0` | 32 of 32 |
| `com.google.guava:listenablefuture:1.0` | 1 of 1 |
| `androidx.lifecycle:lifecycle-livedata-core:2.6.2` | 7 of 7 |
| `androidx.lifecycle:lifecycle-livedata:2.6.2` | 13 of 13 |
| `androidx.lifecycle:lifecycle-process:2.6.2` | 10 of 10 |

The annotations class set also matches all 32 upstream names. Version 15.0
adds an absent class, and 24.1.0 has a much larger class set. These checks
identify a concrete matching source artifact rather than assigning a version
from a guess. The single ListenableFuture interface does not establish that
the full Guava library is present.

A complete component match does not prove the original artifact coordinate:
different releases can contain identical compiled classes. It supplies useful
implementation correspondence while preserving that limitation.

## [03] Partial matches and notices

Other lifecycle 2.6.2 and arch-core 2.2.0 candidates match many classes, with
remaining instruction, register or compiler differences. They are not recorded
as exact recovered versions. See the unmatched-class lists in the JSON
evidence. Do not replace these dependencies solely because a candidate looks
similar.

The inspected Kotlin 2.0.21, coroutines 1.6.4, annotations and
ListenableFuture runtime JARs contain no additional NOTICE entry. The Kotlin
repository's `license/NOTICE.txt` explicitly covers the compiler distribution;
that compiler is not a bundled application dependency. This does not establish
the absence of every possible notice in a complete upstream distribution.

Keep the existing Apache license copies and attribution. Exact original build
metadata and unmatched components remain technical provenance limits. Keep
unknown metadata explicit where the available evidence is incomplete.
