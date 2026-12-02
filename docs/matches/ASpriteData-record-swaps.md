# ASpriteData record endian conversion research

These centrally assigned game functions are classified under rendering:

| Method | Thumb symbol | Complete retail bytes | SHA-256 |
| --- | --- | ---: | --- |
| FModule::Swap | `0x36545d` | 136 | `be9b5dd71e7705553f2e7f4c4354a126dc9e469e7600d99c2e276801af772066` |
| Anim::Swap | `0x365759` | 180 | `62c253200f1cfb2499a01c0026a54444a7032fdf910630bf8dfc300b43d0362c` |
| AFrame::Swap | `0x3654e5` | 178 | `5ea2c5be1341e44ffa7a8a557287ace876b2a37d3b8ce62c736fe573ba921d24` |

All three global Thumb definitions match complete compiler-produced object
and linked symbol bytes, adding 494 independently compared game-code bytes
subject to coordinator integration. There are no selected code relocations,
external dependencies, data credit or complete source-unit credit. This does
not establish the original complete class declarations or compiler settings.

## Reference and fresh Miami evidence

The source adapts the existing verified WCH helper and methods from
`src/game/rendering/ASpriteData.cpp` and declarations from
`src/game/core/ASpriteData.h`, at clean pinned commit
`69988911f45f44aa0abe5305ed57be7161e1d984`. Its matched profile is
`config/matches/asprite-data.json`, documented by
`docs/matches/asprite-data-endian.md`. WCH's three bodies have different lengths
(150, 200 and 196 bytes respectively); matching WCH establishes a source lead,
not Miami byte identity. The WCH MIT copyright and notice are retained in the
new source and adjacent existing `WCH-LICENSE.txt`.

The actual Ghidra MCP capture is under
`build/asprite-record-swaps/mcp.json`, with its reproducible read-only driver
`capture_mcp.py`. The selected bodies cover 68, 90 and 89 decoded instructions.
Each instruction has fresh outgoing references. Complete 136/180/178-byte
memory reads were independently compared with the pinned retail ELF. Full
function identities, caller/callee lists, references and decompilations are
retained. All three methods have no callees and their sole observed caller is
`ASpriteData::Swap` (`0x3659a9`). Its complete 1,066-byte body, all 524 decoded
instructions/references, and complete related `ASprite::GetFModule` and
`ASprite::GetAnimDuration` contexts were independently captured as well.

Ghidra marks each byte-reversal branch unreachable and decompiles the methods
as returning immediately. The retail disassembly retains those branches and
XOR loops. The submitted source preserves their observed algorithm; the empty
decompilations do not authorize empty body replacements. No Ghidra annotation,
prototype, flow flag or code bytes were changed.

## Field visits and record stride

Each field conversion creates a local integer initialized to one, reads its
first byte, and enters a two-pointer XOR byte-reversal loop only when that byte
is zero. The first XOR assignment uses the ordinary commutative order
`*first = *first ^ *last`. Independently matched Miami Image/Frame research
established that operand-order lead before this compiler experiment; the WCH
source used the other operand order. No compiler output is rewritten.

FModule visits three two-byte fields at offsets 0, 2 and 4. The main routine
uses an eight-byte record stride, independently supported by GetFModule's
index scaling. The bytes at 6/7 are untouched. Their semantic names and signed
coordinate interpretation remain WCH leads; the source uses neutral names.

Anim visits two two-byte fields at 0/2 and four-byte fields at 4/8. Its main
stride is 12. GetAnimDuration independently reads the first two halfwords as
signed count/first-frame indices and traverses animation-frame records in
nine-byte steps, reading an unsigned duration halfword at offset 2. Semantics
of Anim's words at 4/8 remain provisional here.

AFrame visits four two-byte fields at 0/2/4/6. Miami's main routine increments
its animation-frame pointer by **nine bytes**, also independently confirmed
by GetAnimDuration. WCH's Swap routine uses ten bytes, although its Debug view
uses nine. The isolated AFrame source declares only the eight-byte swapped
prefix and makes no complete record-size claim. It performs no record pointer
increments. Any integrated traversal must preserve Miami's observed stride;
the trailing byte is outside these methods' field visits. Shared declarations
remain coordinator-owned.

## Compiler and independent byte verification

`src/game/rendering/ASpriteDataRecordSwaps.cpp` supplies the three ordinary
methods and shared inline helper; `build/asprite-record-swaps/proposed-unit.json`
contains the initial isolated unit proposal. The successful first candidate
is `build/asprite-record-swaps/candidate-1-xor-first/proposed-unit.json`:
GCC4.4 with established Miami Thumb/PIC settings, `-fno-strict-aliasing` and
`-mtune=xscale`. The WCH `-finline-limit=70` flag was omitted following the
independently matched Miami Image/Frame experiments. No volatile accesses, inline
instructions, barriers, register constraints, synthesized dependency bodies,
or compiler output changes are present. Exactly one compiler candidate was
needed. The Cygwin GCC driver printed a transient child heap failure, retried
internally, and returned zero; no wrapper compiler relaunch was needed.

The first candidate's comparison printed:

```text
FModule::Swap RAW 136 True different_bytes 0
Anim::Swap RAW 180 True different_bytes 0
AFrame::Swap RAW 178 True different_bytes 0
FModule::Swap LINKED 136 True
Anim::Swap LINKED 180 True
AFrame::Swap LINKED 178 True
```

The complete selected symbol hashes equal the retail hashes in the table,
both before and after ordinary GNU ld placement at the three retail addresses.
`comparison.json`, `records.json`, the exact `source.cpp`, full objects and
linker script preserve the isolated proof. Both raw-object and linked-file
objdiff reports show all three methods at **100%**, using the actual worktree
project. The first CLI invocation incorrectly combined project and explicit
file selection; correcting only objdiff's project unit selection succeeded
without recompiling. No source hypothesis was retried for that CLI error.

The isolated command was:

```text
python build/asprite-record-swaps/verify_candidate.py candidate-1-xor-first
```

The source proposals, records and optional objdiff project entries remain in
this worktree for central review. No commit, push, registry change or shared
header modification was made by this worker. The compiler gate was explicitly
released after the first candidate's GCC/as/ld processes terminated.


## Coordinator integration

The coordinator independently retrieved complete selected disassembly and
memory through live Ghidra MCP and reviewed the isolated evidence against
the active unit settings. The complete repository retail record verifies
all nine new functions (1,346 bytes) and preserves all 107 previous matches:
116/8,045 game functions and 4,576/918,742 code bytes. There is no game-data
or complete-unit credit. The two preserved main/Module Swap near matches
remain outside active verification units and earn zero credit.

Confirmed selected-function facts were appended through MCP to the original
Ghidra instruction comments without replacing earlier comments, then read
back exactly. The local annotation capture is
build/swap-family-mcp-annotations.json. Source-level partial-layout and ABI
uncertainties remain explicit; no speculative class/type repair was made.
