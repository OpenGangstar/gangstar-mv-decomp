# LevelObject::Load, first compiler attempt

**Unmatched.** The compiler emitted 620 bytes for a 624-byte Miami function.
The first substantial control-flow difference is in the five-prefix loop.
This checkpoint records one source attempt out of six. No normal link or
Objdiff comparison was run, and no code, data, function or unit credit was
awarded.

## Reproduce the comparison

Use the Windows Android NDK r4b ARM EABI GCC 4.4.0 toolchain described in
[BUILDING.md](../../../docs/BUILDING.md). Copy [LevelObjectLoad.cpp](LevelObjectLoad.cpp)
unchanged into an empty scratch directory. Keep its basename and LF line
endings. With the compiler on PATH, run this command from that directory.

```sh
arm-eabi-gcc -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -fsigned-char -c LevelObjectLoad.cpp -o LevelObjectLoad.o
```

The driver exited zero with empty stdout and stderr. The 3,696-byte ARM
relocatable object had SHA-256
`a654e318a0132c0fdb5bfebd17065c89254a3141a219588e90b97f8d7251ade2`.
[The evidence file](evidence.json) records the source and retail hashes,
mangled names, section identities, relocation targets and differing offsets.
Keep the object and retail images local.

Compare symbol 18 in the object's static symbol table against Miami symbol
60953. Clear the Thumb bit from each entry before reading its bytes. The
object starts at offset zero in section 4. The Miami symbol starts at
`0x2a1ec8` and ends just before `0x2a2138`. Use the complete symbol sizes,
including alignment and literal pools. The [retail assembly](https://github.com/OpenGangstar/gangstar-mv-decomp/blob/4ff0b299093f50a9660f5a4fa871eb729f763b35/asm/world/002a1ec9__ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15_a837b782aecb.s)
remains the instruction reference.

| Measurement | C1 object | Miami retail |
| --- | ---: | ---: |
| Thumb entry | 1 | 0x2a1ec9 |
| Instruction bytes | 592 | 594 |
| Alignment before literals | 0 | 2 |
| Literal pool offset | 592 | 596 |
| Literal bytes | 28 | 28 |
| Symbol bytes | 620 | 624 |

Compare corresponding offsets without shifting either side. Of the 620
overlapping bytes, 172 differ. Classify each position using the object's
35 four-byte relocation fields in section 4. Those fields contain 110 of
the differences. The remaining **62 differences are in fixed bytes**.
Offsets 620 through 623 are absent from C1. These are positional counts,
so a shifted block can account for several differences.

## Relocations and loop layout

The object contains 40 REL entries. The 29 Thumb calls in the function
correspond in order to 22 retail Thumb calls and seven ARM PLT calls.
The six other function relocations cover the GOT base, four GOT slots and
the local prefix table. The GOT base addend is 530 in C1. Retail placement
would require 534 at the later pool offset. The remaining five relocations
are absolute string pointers in the separate 20-byte table in section 7.
The 44-byte string section agrees with retail at `0x5b9428`. The retail
table at `0x63d2e8` has five relative loader relocations. These checks
identify the roles only. The unresolved call and literal fields still
require a normal original-address link.

Before offset 534, the fixed differences affect ten PC-relative literal
loads and a conditional branch at offset 478. The loads reflect a pool
four bytes earlier in C1. The branch target is two bytes earlier. Retail
jumps over a shared increment block at offset 536 to enter the loop. C1
falls into the loop body and increments near the end at offset 564.
The `strstr` call moves from retail offset 552 to C1 offset 542, and the
final light-factory call moves from 574 to 572.

**C2 remains untried.** Keep the flags, prefix list and surrounding code
unchanged. Continue immediately when `strstr` returns null, then test
`scene == match` before checking the preceding slash. Check whether GCC
moves the increment before the loop body and reproduces the comparison
operand order at retail offset 560. Recheck the full extent and every
relocation. Stop earlier if three materially different forms produce
identical unmatched output or no supported experiment remains.

## Provenance and uncertainty

The starting point was [WCH LevelObject.cpp at line 332](https://github.com/OpenGangstar/gangstar-wch-decomp/blob/69988911f45f44aa0abe5305ed57be7161e1d984/src/game/world/LevelObject.cpp#L332)
and its header. See the [WCH MIT notice](../../../src/game/world/WCH-LICENSE.txt).
The adapted Irrlicht vector declaration retains its notice in the source.
Ghidra MCP inspection covered the Miami and WCH functions with a
`0x10000` image bias. The WCH Thumb entry `0x316fed` spans 596 bytes.
The prefix loop comes from the Miami evidence. The factory argument is
superseded by the lookup on the scene name. The class declarations are
partial. Member names, signedness, factory inheritance, runtime subclass
identity, unused virtual prototypes and return types remain inferred.
