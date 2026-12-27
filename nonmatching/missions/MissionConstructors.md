# Mission constructor pair

The Miami retail library has two separate 128-byte Thumb extents for `Mission::Mission()`. C1 constructs the complete object and C2 is the base-object entry. Both extents include 120 instruction bytes and two four-byte literals. They call `AnimObject::AnimObject()` C1 at `0x363041` with the embedded object at receiver +36. Both StoryManager constructors allocate 176 bytes before calling Mission C1.

| Symbol | Thumb value | Half-open extent | Retail SHA-256 |
| --- | --- | --- | --- |
| `_ZN7MissionC1Ev` | `0x2e5849` | `[0x2e5848, 0x2e58c8)` | `f0d28b7bb842c6e53dab0885d8e41bc79cdc3dcc2a97b0c7611c4ea964654e22` |
| `_ZN7MissionC2Ev` | `0x2e58c9` | `[0x2e58c8, 0x2e5948)` | `c972c6d649e5447c6f45b13b3859677218b64795f5abdd2ca293e3941402aec5` |

The complete extents and their dependencies were verified against the Miami retail ELF SHA-256 `ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21` and 395 fresh read-only Ghidra MCP responses with image bias `0x10000`. The retail vtable is `_ZTV7Mission` at `0x647408`, reached through GOT slot `0x675e90`. The vptr points to the address point at `0x647410`. The committed [C1 listing](https://github.com/OpenGangstar/gangstar-mv-decomp/blob/4ff0b299093f50a9660f5a4fa871eb729f763b35/asm/missions/002e5849__ZN7MissionC1Ev_47bac5b9fd0a.s) and [C2 listing](https://github.com/OpenGangstar/gangstar-mv-decomp/blob/4ff0b299093f50a9660f5a4fa871eb729f763b35/asm/missions/002e58c9__ZN7MissionC2Ev_9c243539aaea.s) preserve the instruction sequence and literal words.

The WCH source reference is `src/game/missions/Mission.cpp`, `Mission.h`, and `src/game/characters/AnimObject.h` at `69988911f45f44aa0abe5305ed57be7161e1d984`. `Mission.cpp` has Git blob `8e6d5848052d2f665bc728bd8a9c4829fbfa9446`. Its existing linked match reproduces the shared WCH C1/C2 retail span at Thumb value `0x3360c1`. Its member initializer list and condition clearing inform both Miami sources. Miami has one embedded animation object, eight conditions and eight mission masks at +144 through +172. The declarations are partial and the representation at +140 remains unresolved. [WCH MIT notice](../../src/game/rendering/WCH-LICENSE.txt)

## Compiler results

Both sources were compiled with Android NDK r4b GCC 4.4.0 using the configured `animobject-constructors` flags. The source variants each emit both ABI entry points.

```text
-O2 -fpic -fno-rtti -fno-exceptions -fno-unwind-tables
-fno-asynchronous-unwind-tables -mthumb -march=armv5te -mtune=xscale
-ffunction-sections -fdata-sections
```

Each original compiler object has two 128-byte Thumb sections, with local Thumb and data mappings at +0 and +120. Both constructors in both objects have `R_ARM_THM_CALL` (10) at +44 for `_ZN10AnimObjectC1Ev` with implicit addend −4, `R_ARM_GOTPC` (25) at +120 with implicit addend 108, and `R_ARM_GOT_BREL` (26) at +124 for `_ZTV7Mission` with implicit addend zero. The byte counts exclude exactly those 12 bytes per constructor.

| Source | Original source SHA-256 | Original object SHA-256 | Equal bytes outside relocations per constructor |
| --- | --- | --- | --- |
| [Variant 1](MissionConstructorsVariant1.cpp) | `4a06a21a27659a5215a3066b46ee5b3dc135b251692abf78675b0c2e0e353c83` | `c895699569a8b6fd35a27c4809e1b09288351082d375c8c006ffd3cc2b9ff5a8` | 103 of 116 |
| [Variant 2](MissionConstructorsVariant2.cpp) | `7c94c987b767f48e974107aaea00eef5ba0dec131217a68ce00203f68b6eb2d6` | `6e8c87e31803cc37054ac1f1695bed135ed1593a20741e5a0128d3b7c179109d` | 112 of 116 |

Variant 1 emits the final mask store `str r5, [r3]` at instruction offset `+0x62`. Retail emits it at `+0x72`, after eight stores to condition pointers. Moving that halfword shifts those eight otherwise identical instructions. The 13 differing byte offsets in each constructor are `+0x62`, `+0x63`, `+0x64`, `+0x66`, `+0x67`, `+0x68`, `+0x6a`, `+0x6c`, `+0x6e`, `+0x6f`, `+0x70`, `+0x72`, and `+0x73`. GCC returned 0 and produced the object while reporting a Cygwin forked-child heap allocation failure and retry in a 604-byte stderr stream. The raw stream and wrapper exception were retained. The original object was audited after verified tool process quiescence.

Variant 2 clears masks 0 through 6, clears the condition pointers, and clears mask 7. GCC returned 0 with empty stdout and stderr. The store at `+0x72` now follows all eight condition-pointer stores, as in retail. GCC forms a new byte-offset operand for receiver +172. Retail retains the incremented address of the final mask word.

| Instruction offset | Retail halfword, little-endian bytes | Variant 2 halfword, little-endian bytes |
| --- | --- | --- |
| `+0x5a` | `adds r3, #4` · `04 33` | `movs r3, #172` · `ac 23` |
| `+0x72` | `str r5, [r3]` · `1d 60` | `str r5, [r4, r3]` · `e5 50` |

The four differing bytes are at `+0x5a`, `+0x5b`, `+0x72`, and `+0x73` in each ABI entry point. The archived sources are byte-for-byte copies of the compiler inputs. A further source experiment would need evidence for both the pointer increment and the delayed store. The two bounded variants remain nonmatching. No normal link or Objdiff comparison was run, and both variants earn zero progress credit.
