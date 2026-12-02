# Animation frame selection

The selected target is ASprite::GetAFrame(int animation,int time),
`_ZN7ASprite9GetAFrameEii`, Thumb symbol value 0x36392d, instruction
address 0x36392c, size 114 bytes. The pinned library SHA-256 is
ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21.

Before reconstruction, actual Ghidra MCP supplied program identity,
signature, complete disassembly, decompiler output, incoming references,
call graph, a complete 114-byte memory span and outgoing references for
all 56 instructions. The Ghidra instruction address is 0x37392c because
its image base is 0x10000. The MCP memory span equals the independently
read pinned ELF symbol. The full body has no literal pool. It saves
r3-r7 and lr, a 24-byte frame without further local stack allocation.
Raw MCP results remain local in build/asprite-aframe-mcp.json.

The function reads its sprite-data pointer at this+4. A relative offset
word at data+48 locates 12-byte animation records. Their first two values
are signed 16-bit count and firstFrame at offsets 0 and 2. Byte loads,
shifts, ORs and arithmetic sign extension establish their representation;
the source marks the animation view packed. A second relative offset
word at data+52 locates 9-byte animation-frame records. The duration at
record+2 is unsigned 16-bit, loaded as two bytes with no sign extension.
The packed animation-frame view represents that stride and access.

Related GetAnim(int) const, GetAFrame(int) const, GetAFrameTime(int,int)
const and GetAnimDuration(int) were independently inspected through MCP.
They corroborate data+4, header offsets 48 and 52, record strides 12 and
9, firstFrame+2 and duration+2. The partial header's other member names
follow the WCH reference provisionally; their full meanings are not
established by this body. The explicit vtable storage word is a partial
view locating data+4, with no virtual interface or vtable emitted.
This isolated declaration is not a unified complete ASprite class and
must be reconciled with other partial class views before a combined C++
library build; it makes no whole-library ODR claim.

The only outgoing call is Application::GetInstance(), whose unused
return is retained as an ordinary call because side effects cannot be
discarded. It occurs after computing the animation entry but before
loading count. The function then returns the first zero-based index
whose cumulative unsigned durations strictly exceed signed time.
Equality continues to the next frame. Nonpositive counts return count-1
without loading an animation frame. Exhaustion also returns count-1.
No bounds checks, count normalization, or empty-animation repair is
introduced. There are two direct callers, AnimObject::Draw at retail
0x363222 and AnimObject::GetCurrentBoundingRect at 0x3631da. No global,
string, jump-table or indirect-call references occur in this body.

## Provenance and dependency

The source is adapted from gangstar-wch-decomp commit
69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/rendering/ASprite.cpp lines 387-407 and
src/game/core/ASpriteData.h. License is retained in
src/game/rendering/WCH-LICENSE.txt. WCH GetAFrame is 106 bytes; its
semantic correspondence is a research lead and not byte identity.
The unlikely time<total branch annotation follows that reference.
Packed views express the Miami byte-access evidence explicitly.

Application::GetInstance is a Thumb symbol at retail 0x282409, 20 bytes
including its two literal words. Its complete extent was read through
MCP and fingerprinted from the pinned ELF:
ce8beb9c409e9967378c597eda06a4e83436022ebaa39d73bcd8fb07b1610da7.
The isolated unit proposal build/asprite-aframe-unit.json binds only
this ordinary external function; the dependency is not separately
credited by this experiment. The caller does not use the return value,
so its pointer type follows the reference rather than call-site proof.

## Verification

The best source is preserved at
nonmatching/rendering/ASpriteAFrame.cpp. It uses ordinary packed record
accesses with no output patching, assembly substitutions or fabricated
padding. The isolated unit proposal remains local at
build/asprite-aframe-unit.json; it must not enter the verified-unit
configuration. No match or progress credit is claimed.

Six meaningful candidates were tested with GCC 4.4.0:

| Candidate | Difference | Compiled size | Result |
| --- | --- | ---: | --- |
| 1 | Packed animation-frame array, default flags | 116 | Size mismatch |
| 2 | Byte-base address with packed frame view, -mtune=xscale | 116 | Best preserved near match |
| 3 | WCH-style plain unsigned-short pointer | 104 | Incorrect halfword-load alignment assumption |
| 4 | aligned(1) unsigned-short typedef | 104 | Did not change generated halfword loads; rejected |
| 5 | Explicit two-byte unsigned duration decode | 118 | Size and register/recurrence differences |
| 6 | Candidate 2 with -fno-ivopts | 112 | Per-iteration scaling differs from retail |

Every candidate retained the existing WCH branch-probability annotation,
if (__builtin_expect(time < total, 0)) return i. This generates the
observed first-duration peel. Candidate 2 was reproduced after the bounded
investigation without a new hypothesis. Its flags are:

```text
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
-mtune=xscale
```

The verifier exits with the actual error:

```text
ValueError: _ZN7ASprite9GetAFrameEii: compiled size differs from retail
```

The preserved candidate uses a recurring frame pointer where retail
keeps a byte offset, adds it to the frame base during each iteration,
and increments that offset by 9. Register allocation and scheduling also
differ in the pre-loop loads. The target loads firstFrame into r2 and
keeps the frame base in r6; candidate 2 uses r1 and r3. Candidate 2 has
an additional initialization move on the loop entry. Complete candidate
disassemblies and terminal failures remain in build/aframe-candidate*.s
and build/aframe-candidate*.log. Cygwin vfork heap failures occurred in
several runs; their internal retries eventually produced objects. The
final candidate-2 reproduction had no transient runtime failure and
still failed the same byte-size check. This is a compiler-output mismatch,
not an environment-only blocker.

Objdiff 3.8.1 reports raw relocatable fuzzy similarity 78.5% for candidate
2 and 74.875% for candidate 6, with no verified matched function. The
full retail target size is 114 bytes. The report remains local in
build/aframe/object-objdiff.json. No linked comparison was attempted after
the object failed the required size check, and no linked match is claimed.
The best and alternative objects remain local as
build/aframe-candidate2.o and build/aframe-candidate6.o.

A future bounded hypothesis could investigate the source expression or
compiler optimization that selects an offset induction variable while
retaining bytewise packed loads. No additional speculative flags were
tried after six candidates. Shared headers, tools, configs and Ghidra
database entries were not modified for this assignment.

Confirmed annotation proposals: the target returns signed int, with
parameters ASprite*, int animation, int time in the ordinary ARM
integer-register ABI. Header offsets and packed record widths above are
backed by the complete instructions and related accessors. Remaining
fields, complete class layout and source translation-unit identity are
provisional.
