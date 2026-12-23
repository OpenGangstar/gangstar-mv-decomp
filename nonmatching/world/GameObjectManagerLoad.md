# GameObjectManager::Load(char*) at `0x29f109`

This preserved source reconstruction earns zero match credit. Miami's Thumb
symbol `_ZN17GameObjectManager4LoadEPc` covers 324 bytes, including a
28-byte literal pool at offset 296. Its SHA-256 is
`0f4fdb9ca359d85924fe819ab8cb1e48cfcbce33efb7228990d76ec68698db9d`.
The pinned Miami retail ELF is
`ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21`.
The function, full bytes, and dependencies were examined in read-only
Ghidra at image base `0x10000` and checked against that ELF.

## Source provenance

The adaptation uses `src/game/world/GameObjectManager.cpp` lines 469–493
from gangstar-wch-decomp revision `69988911f45f44aa0abe5305ed57be7161e1d984`,
file blob `23a67980a6a2891b61d084ec7d0c060f089c1ad1`. The checked WCH
linked function matched the 284 retail bytes at Thumb `0x315d41`, SHA-256
`0dba044fd140c1b9312fd591b14966b7ca2ca023fbc16910ef61a2062e63452c`.
The reconstruction uses the WCH record traversal and stream lifetime.
Miami reads little-endian records, adds the count to `gNumGameObjects`,
skips record IDs 12 and 13, calls `LevelObject::getFrameActions()`
to select the list, and calls `ConnectTeleportNodes()` after the loop.
IDs 12 and 13 correspond to the records handled by Miami's separate
spawn-point loader. The local declarations describe observed ABI prefixes
and stack footprints. The complete class layouts and original flag names
remain unknown. [WCH MIT notice](../../src/game/rendering/WCH-LICENSE.txt)

## Object comparison

The retained source has SHA-256
`a32fa285aab8cd18aa7a947a7f035dc874055ffa5098c92c9c5f0cb186ea509c`.
The initial compile completed cleanly. A second source version gave each
flag test a separate branch and emitted the same original 2,176-byte object,
SHA-256 `83fca5dee7778957384fb8bc63092941523283df42006755ee2b6919653457fb`.
Its invocation stopped after recovered Cygwin fork diagnostics and a
zero-byte stackdump. A later clean pass-dump run on that second source also
emitted the identical object.

The object has a 320-byte selected extent with a literal pool at offset
292. All 21 relocation identities retain their kinds, symbols, and order
including 17 calls, GOT base, guard, object count, and Stream vtable. The
first six call sites match. The remaining eleven sites are six bytes
earlier, and the four pool sites are four bytes earlier. The retail code
uses one `ldrh` at `LevelObject + 4`, with separate `tst` instructions for
bits 0 and 1. The object uses one test with mask 3 and three fewer
halfwords in this control flow. A two-byte alignment NOP leaves a
four-byte extent difference. The retail constructor and `LevelObject::Load`
both use `strh` for the field.

The second source's actual `066t.cselim` dump shows tests of masks 1 and 2
over the same halfword. `067t.ifcombine` records their merge into a mask 3
test, which survives the optimized tree and RTL expansion. The generated
Thumb code also uses different registers for the Stream vtable GOT access
and a different order and register assignment for the canary reload.
RTL expansion shows the base Stream vtable store before the resource
destructor and the guard check afterward. The captured dumps end at
expansion, so the exact later pass responsible for instruction placement
and register assignment is unresolved. These dumps describe the
reconstruction's GCC run. The original retail source spelling and
per-unit optimization settings remain unknown.
[GCC 4.4.0 conditional-combination pass](https://raw.githubusercontent.com/gcc-mirror/gcc/b7fc996728085c0591ea7c5d0e1c84a8f6a29bd8/gcc/tree-ssa-ifcombine.c)

## Reproduce the original object

From the repository root, set `$gccRoot` to the Windows Android NDK r4b
`arm-eabi-4.4.0` directory containing `bin`, `libexec`, and `arm-eabi`.
Run the compiler with the same 13 code-generation flags used for the
initial object. The command assumes the repository's `build` directory
exists.

```powershell
& "$gccRoot/bin/arm-eabi-gcc.exe" `
  "-B$gccRoot/libexec/gcc/arm-eabi/4.4.0/" "-B$gccRoot/arm-eabi/bin/" `
  -O2 -march=armv5te -mthumb -fpic -ffunction-sections -fdata-sections `
  -fno-rtti -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables `
  -mtune=xscale -fno-strict-aliasing -fstack-protector -x c++ -c `
  nonmatching/world/GameObjectManagerLoad.cpp -o build/game-object-manager-load-research.o
```

Further source work needs independent evidence for the flag representation
or a comparison that explains why the retail compiler retained two tests.
The observed halfword access alone cannot establish separate C++ bitfields.

## Inside the TU source (r4-misc)

`GameObjectManagerLoadTu.cpp` is the closest form, compiled in
`tu-game-object-manager`: 324/324 B, every instruction and branch agrees, and
only r5 and r6 are swapped (retail keeps the record size and the object in r5
and the index in r6). This form keeps the two flag tests apart: the first test
is written as `(flags & mask) == mask`, which `ifcombine` does not merge with a
plain `flags & 2`.

Attempts in the TU (4, six in all, limit reached): `hasFlag(1) || hasFlag(2)`
and its negation put the getFrameActions block out of line; `hasFlag(1) ||
(flags & 2)` gives the retail block order; declaring the size and the object
before the loop does not change the registers.
