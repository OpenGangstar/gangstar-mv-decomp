# Character collision filters, first compiler attempt

This checkpoint preserves [the first source](CharacterCollisions.cpp) and
[the measured object comparison](evidence.json). It uses one of six source
attempts. Both game functions remain pending. No normal link or Objdiff
comparison was performed for this checkpoint, so no Objdiff score or matching
credit is available.

| Method | Miami Thumb entry | Miami bytes | Object bytes | Fixed bytes equal |
| --- | --- | ---: | ---: | ---: |
| `Character::resetCollisions()` | `0x310ac5` | 92 | 96 | 18 of 80 compared, 4 extra |
| `Character::removeCollisions()` | `0x310b8d` | 72 | 72 | 60 of 60 |

## Reproduce the object

From the repository root, use the [configured NDK r4b toolchain](../../../docs/BUILDING.md#toolchain)
with GCC 4.4.0 on PATH. Keep the source basename unchanged. The original
Windows build produced a 1,564-byte ARM relocatable object with SHA-256
`7945700d54af8d927734f259c4fc2add9b9c1226ca6be98d1243b226e0e0e901`.

```sh
mkdir -p build
arm-eabi-gcc -O2 -march=armv5te -mthumb -fPIC \
  -ffunction-sections -fdata-sections -fno-exceptions \
  -fno-unwind-tables -fno-asynchronous-unwind-tables \
  -mtune=xscale -fno-strict-aliasing -c \
  nonmatching/characters/character-collisions-c1/CharacterCollisions.cpp \
  -o build/CharacterCollisions.o
```

Compare each function section against its complete Miami symbol extent,
clearing the Thumb bit to locate the first byte. Include alignment and
literal pools. The recorded retail SHA-256 for `libGangster2.so` is
`ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21`.

## Cross-game evidence

The source adapts West Coast Hustle
[Character.cpp](https://github.com/OpenGangstar/gangstar-wch-decomp/blob/69988911f45f44aa0abe5305ed57be7161e1d984/src/game/characters/Character.cpp#L1130-L1170)
at commit `69988911f45f44aa0abe5305ed57be7161e1d984`. The
[MIT notice](../../../src/game/rendering/WCH-LICENSE.txt) applies.
The existing WCH linked reset and remove functions match the WCH retail
spans at Thumb entries `0x2f3091` (68 bytes) and `0x2f2b69` (76 bytes).
The local WCH object and linked image were inspected without a fresh rebuild.

Live Ghidra MCP reads at image bias `0x10000` agreed with all four full
retail spans. Miami reset has 78 instruction bytes, two alignment bytes
and three words. Remove has 64 instruction bytes and two words. The
captured Miami call sites include 15 calls to reset and 11 to remove.
Ghidra left the reset call at retail `0x31a230` without a caller name.
The ELF places that instruction inside `Character::Update(int)`.

Both games walk the shape list at body offset 100 through the next pointer
at shape offset 8. Reset copies the three halfwords to offsets 34, 36 and
38 before calling `b2World::Refilter`. Remove skips shapes whose mask at
offset 36 is zero. It clears offsets 38, 34 and 36 in that order for the
others. The body pointer moves from WCH `+0xb4` to Miami `+0x550`, and
the saved filter moves from `+0x32` to `+0x4f4`. The partial declarations
preserve observed access widths. Signedness, field names and void return
types are inferred from WCH. Full class layouts remain unresolved.

## What differed

All six object relocations were checked for type, symbol, offset and
implicit addend. Each row below describes a four-byte operand. Offsets
are decimal bytes from the start of the corresponding function.

| Method | Object offset | Retail offset | REL role | Target | Addend |
| --- | ---: | ---: | --- | --- | ---: |
| reset | 66 | 62 | THM_CALL | `b2World::Refilter` | -4 |
| reset | 84 | 80 | BASE_PREL | `_GLOBAL_OFFSET_TABLE_` | 62 |
| reset | 92 | 88 | GOT_BREL | `PhysicAttributes::s_world` | 0 |
| remove | 52 | 52 | THM_CALL | `b2World::Refilter` | -4 |
| remove | 64 | 64 | BASE_PREL | `_GLOBAL_OFFSET_TABLE_` | 50 |
| remove | 68 | 68 | GOT_BREL | `PhysicAttributes::s_world` | 0 |

Reset differs at 81 of the first 92 raw byte positions and has four
additional bytes. For the fixed comparison, split each side at its own
verified operands and compare corresponding spans from their starts.
That leaves 84 object bytes and 80 retail bytes. Of the 80 paired bytes,
18 agree and 62 differ. Four object bytes remain unpaired. The first span
accounts for 56 differences and all four extra bytes. Six more differences
follow the call. The filter offset literal agrees.

The compiler retains `this` in r5 and uses indexed halfword loads with
offsets in r8, r10 and r7. Retail computes three addresses in r6, r7
and r8 before the loop. The extra saved register and different load
schedule move the call and pool four bytes later. The pending second
experiment takes typed pointers to the three saved members before
traversal and dereferences them inside each iteration so the values can
change across calls. Keep the compiler flags unchanged.

Remove differs at nine raw positions, all inside its three relocation
operands. The next verification step is an ordinary link of the retained
object with only the remove section selected and reset explicitly discarded.
Check the call to Thumb `0x56c9b5`, the full GOT and PLT, and the
`R_ARM_RELATIVE` slot at `0x674e34` pointing to the existing four-byte
NOBITS storage at `0xaa19e0`. Compare all 72 linked bytes at `0x310b8c`
and retain actual Objdiff results separately. This checkpoint does not
promote that candidate or award credit for helpers or storage.
