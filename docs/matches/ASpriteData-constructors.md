# ASpriteData constructor variants

Reference source is gangstar-wch-decomp commit
69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/rendering/ASpriteData.cpp and src/game/core/ASpriteData.h.
The reference license is retained in src/game/rendering/WCH-LICENSE.txt.

The cross-game report classifies both Miami constructor variants as
exact with bytes_and_symbol evidence. Both map to the WCH span at
0x34a3b5, where the reference's constructor aliases share one extent.
Miami has two distinct stored extents:

| Variant | Retail Thumb symbol | Ghidra body start | Bytes |
| --- | --- | --- | ---: |
| C2 base constructor | 0x365431 | 0x375430 | 18 |
| C1 complete constructor | 0x365445 | 0x375444 | 18 |

Ghidra MCP retrieved exact instructions and memory, boundaries,
signatures, decompiler guidance, callers/callees, incoming references
and references from every instruction for both variants. The Ghidra
image-base adjustment is +0x10000 for repository even addresses.
Each body sets one register to zero, stores seven 32-bit words at
offsets 28/32/36/40/44/48/52, then returns without changing r0.
The initial seven count words are untouched.

Neither body calls another function or reads memory. There are no global,
string, literal-pool, jump-table, stack or object-reference dependencies.
Instruction alignment is two bytes; the word stores require four-byte
object alignment. No virtual-pointer store occurs in these bodies and
the reference declares this class without virtual functions.

MCP also retrieved the related ASpriteData::Swap disassembly at
0x3759a8. Its header/offset accesses support the storage interpretation.
The seven count names and seven zero-initialized offset-word names
follow the WCH header provisionally. Constructor bytes alone establish
the writes and unchanged prefix, not all count semantics or full runtime
ownership. The source preserves the uninitialized count prefix and uses
ordinary member initialization for the seven offset words.

GCC 4.4.0 emits distinct C1 and C2 functions with the existing ARMv5TE
Thumb flags, each in its own function section. The first candidate
passed both record and build:

```text
OK _ZN11ASpriteDataC2Ev: 18 bytes at 0x365431 (compiled and linked)
OK _ZN11ASpriteDataC1Ev: 18 bytes at 0x365445 (compiled and linked)
```

Objdiff CLI 3.8.1 reports 100.0 percent for both variants. The two
non-overlapping retail extents add 36 verified game-body bytes.
No data, full-unit or complete layout credit is claimed. Original
assembly remains tracked.

Local evidence is in build/aspritedata-mcp-context.json,
build/aspritedata-mcp-related.json, build/aspritedata-record.log,
build/aspritedata-build.log and build/aspritedata-objdiff.json.

Suggested coordinator MCP comments at 0x375430 and 0x375444:

> Retail constructor variant has its own 18-byte Thumb extent and
> zeroes seven 32-bit words at offsets28..52. Prefix count words remain
> untouched. GCC4.4.0 emitted and verified distinct C1/C2 bodies.
> Field semantics follow WCH provisionally; full runtime ownership
> remains unresolved.

## Coordinator reproduction

The coordinator independently rebuilt all configured units against the pinned
retail library. All 59 game functions retained exact object and linked bytes.
Objdiff 3.8.1 reports 100 percent for every configured function. Confirmed
observations were synchronized through Ghidra MCP with the uncertainties
above retained. Game coverage is 520 bytes; data and full-unit credit remain zero.

The repeated Windows build encountered Cygwin fork allocation failures.
The coordinator retried only compiler/tool invocations reporting the specific
vfork resource failure, without changing source, flags or output. The final
full retail build passed. Linux CI uses the standard build command.
