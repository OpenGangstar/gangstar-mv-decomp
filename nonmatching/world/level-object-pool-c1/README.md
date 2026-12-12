# LevelObject scene-node pooling, first compiler attempt

**Unmatched.** GCC reproduced all 164 fixed bytes across the two Miami
functions. The other 24 bytes occupy six unresolved relocation fields.
The object also defines a 16-byte LevelObject vtable where retail has a
216-byte table. Those strong definitions block normal linking. No linked
comparison or Objdiff run took place. This checkpoint earns zero code,
data, function or unit credit.

| Miami Thumb entry | Member | Symbol bytes | Ghidra body | Raw bytes equal | Fixed bytes equal |
| --- | --- | ---: | ---: | ---: | ---: |
| 0x2a1ad9 | grabSceneNode(int, void***) | 120 | 110 | 108 | 104 of 104 |
| 0x29f6d9 | Update(int) | 68 | 60 | 63 | 60 of 60 |
| Total | | 188 | 170 | 171 | 164 of 164 |

## Reproduce the object comparison

Use Android NDK r4b ARM EABI GCC 4.4.0 for Windows. From an empty scratch
directory, copy [LevelObjectPool.cpp](LevelObjectPool.cpp) without changing
the basename or line endings. With the toolchain on PATH, run the following
command. It preserves the measured flag order and replaces machine-specific
paths with local names.

```sh
arm-eabi-gcc -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -c LevelObjectPool.cpp -o LevelObjectPool.o
```

The driver exited zero with empty stdout and stderr. The original 2,304-byte
ELF32 ARM relocatable object has SHA-256
`46858eedb2dbda0cddf6742b1e76609a4b6c852ae260564d0f4c4bff9c99acfd`.
[Evidence](evidence.json) records the source hash, both retail pins, section
hashes, mapping symbols, raw differing byte offsets and every relocation
target and implicit addend. Keep the object and both retail images local.

For each function, compare the complete four-byte-aligned input section
against the pinned Miami symbol span after clearing the Thumb bit.
Both object symbols have value 1. The Miami spans are
`[0x2a1ad8, 0x2a1b50)` and `[0x29f6d8, 0x29f71c)`.
Use the symbol sizes even where Ghidra ends the recovered flow earlier.
The first span includes two bytes of alignment before its literal pool.
The second pool follows the last instruction directly.

| Member | R_ARM_THM_CALL offsets | R_ARM_BASE_PREL offset, addend | R_ARM_GOT_BREL offset |
| --- | --- | --- | --- |
| grabSceneNode | +46 getInstance, +60 grab | +112, 96 | +116 |
| Update | none | +60, 50 | +64 |

Both calls have addend -4 and target SceneNodeManager methods. Both
GOT-relative loads have zero addends and target the same unsigned pool ID
table. The actual PC values 0x2a1ae8 and 0x29f6e2 resolve the retail GOT
at 0x673b88. Slot 0x6759fc points to the table at 0x6773f8. Check all
six four-byte fields against the recorded roles before comparing fixed
bytes. No other differences are accounted for by this procedure.

## Cross-game evidence and ABI limits

The source adapts [WCH LevelObject.cpp lines 237–259](https://github.com/OpenGangstar/gangstar-wch-decomp/blob/69988911f45f44aa0abe5305ed57be7161e1d984/src/game/world/LevelObject.cpp#L237-L259)
and its header. See the [WCH MIT notice](../../../src/game/world/WCH-LICENSE.txt).
The altered Irrlicht vector excerpt retains its notice in the source.

Ghidra MCP reported an image bias of 0x10000 in both games. Full memory
reads matched all four retail spans, and recovered instruction bytes matched
each corresponding prefix. WCH grabSceneNode at Thumb 0x316c29 spans
152 bytes with 140 bytes of flow. WCH Update at Thumb 0x316cc1 spans
72 bytes with 64 bytes of flow. The retained WCH linked spans agreed with
WCH retail. This comparison did not rebuild WCH or establish which source
revision produced the retained objects.

Miami uses the glitch namespace and omits three WCH material calls.
The scene-node calls use slots +164, +184 and +72 for position, absolute
update and visibility. Update reads a halfword at +4 where WCH reads a
word. The unsigned type byte at +36 indexes the pool table. The scene
pointer is at +16. The LevelObject address point 0x642d80 has grab and
drop at +0 and +4. Ghidra labels Update as __stdcall in both programs.
The member symbol, r0 field accesses and caller evidence support a receiver
in r0 with the int argument unused. These isolated declarations leave
the complete class layout, unused signatures, return types and runtime
receiver classes uncertain.

## Why verification stopped

Defining the first out-of-line virtual member made this partial class
emit strong `_ZTV11LevelObject`, `_ZTI11LevelObject` and
`_ZTS11LevelObject` definitions. Five more R_ARM_ABS32 relocations
belong to the vtable and type information. Substituting this truncated
table for the retail definition or ignoring those relocations would
invalidate the proof.

One of six source attempts has been used for each method. The pending
second attempt separates the verification units while keeping both bodies
and all flags unchanged. The grab definition would reserve the primary
vptr explicitly. The Update view would retain both virtual calls without
defining the key virtual member. These views are for separate comparisons
only. They do not establish compatible runtime class definitions. Require
identical complete selected object bytes, mappings and relocation roles,
with no additional definitions, before attempting original-address links.
Stop after three materially different forms yield identical unmatched
output or when no supported hypothesis remains.
