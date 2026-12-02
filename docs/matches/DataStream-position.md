# DataStream position forwarding

Targets are DataStream::Seek(int,int), `_ZN10DataStream4SeekEii`, Thumb
0x369601, and DataStream::Tell() const, `_ZNK10DataStream4TellEv`, Thumb
0x36960d. Each symbol is 12 bytes. The pinned Miami library SHA-256 is
ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21.
Cross-game database targets 8354/8355 uniquely correspond by symbol to
WCH source indices 12490/12491. Both WCH statuses are matched game code
from DataStream.cpp; the Miami targets were pending when selected.

Before reconstruction, actual Ghidra MCP returned program identity,
function signatures, complete disassembly and memory, incoming
references, call graphs, pseudocode and every instruction's outgoing
references. Each complete 12-byte memory span equals the independently
read pinned ELF symbol. Both functions contain six Thumb instructions
and no literal pool. MCP addresses are 0x379600 and 0x37960c because
the image is loaded at 0x10000. Related constructor storage and the
44-byte DataStream vtable were also inspected. Raw results remain local
in build/datastream-position-mcp.json and
build/datastream-vtable-mcp.json.

Each function saves r4 and lr, replaces this in r0 with the wrapped
stream pointer from this+8, loads that stream's vtable, dispatches one
virtual method and returns. Seek uses byte offset 20 and preserves
offset/origin in r1/r2. Tell uses byte offset 24 and preserves the
callee's return in r0. The related constructor stores its wrapped
Stream pointer at +8, with the inherited open flag at +4 and endian
swap flag at +12. The DataStream vtable at retail 0x651580 / MCP
0x661580 confirms its address-point offsets 20/24 for Seek/Tell.
MCP data pointers are rebased by 0x10000 and are not mistaken for
retail addresses. There are no global references, literals, strings,
local branches, jump tables or direct external calls in these bodies.

MCP records three direct Seek calls and five direct Tell calls, from
GameObjectManager::LoadSpawnPoints and GameObjectManager::Load. Seek's
pseudocode incorrectly omits explicit this and Tell's inferred void
return omits the forwarded r0. The source follows the actual argument
registers and the WCH void Seek/int Tell declarations. Ordinary C++
virtual dispatch expresses the observed call slots without absolute
function-pointer calls or a fabricated function table.

Source is adapted from gangstar-wch-decomp commit
69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/persistence/DataStream.cpp, DataStream.h and Stream.h. The
license is retained in src/game/rendering/WCH-LICENSE.txt. The isolated
source is src/game/persistence/DataStreamPosition.cpp. Its partial
Stream/DataStream declarations express the observed slots and storage;
other operations, full class layout and consistency with existing
partial class views require reconciliation before a complete combined
C++ library or ODR claim. The source emits no vtable. This unit has no
external bindings and neither body contains a link relocation.

## Verification

Candidate 1 produced the exact selected object bodies but declared Seek
as the first out-of-line DataStream virtual method, unintentionally
emitting the class vtable and destructor dependencies. Linking correctly
failed on unresolved runtime symbols. Candidate 2 restores the earlier
Read/Write override declarations present in the WCH header. This places
the class key-function ownership outside the isolated unit and prevents
that unintended metadata emission. No dummy definitions, unresolved-link
exceptions or compiler-output patches are used. The source bodies and
compiler flags did not change between those candidates.

GCC 4.4.0 uses the established flags without a tuning override:

```text
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
```

The scoped harness imports the current coordinator modules, verifies
only this unit, and writes build/dataposition. Actual successful terminal
output is:

```text
OK _ZN10DataStream4SeekEii: 12 bytes at 0x369601 (compiled and linked)
OK _ZNK10DataStream4TellEv: 12 bytes at 0x36960d (compiled and linked)
```

The complete 12-byte bodies are exact both in the compiler object and
linked image. A separately linked reference object also equals all 24
original retail bytes. Recorded verifier evidence is local at
build/datastream-position-records.json; the isolated unit proposal is
build/datastream-position-units.json. The successful compiler run
encountered one transient Cygwin vfork heap failure, retried internally,
and then completed verification. The full terminal log remains local
at build/dataposition-candidate2.log.

Objdiff 3.8.1 reports object fuzzy match 100%, matched code 24/24 bytes
and functions 2/2 in build/dataposition/object-objdiff.json. The additional
linked-image objdiff attempt rejects the two-section reference ELF with
"Section 0 (.text._ZN10DataStream4SeekEii) has non-zero address".
No linked-image objdiff score is claimed. The verifier and independent
reference checks nevertheless establish complete linked-byte equality.
The compiler/linker outputs were not rewritten to avoid the report
parser limitation.

This establishes two isolated game function bodies, without claiming a
complete class, original translation-unit ownership, full vtable match
or runnable library. Confirmed annotation proposals are explicit
DataStream* this, signed int offset/origin and void return for Seek;
const DataStream* this and signed int return for Tell. The forwarded
return is also consumed by GameObjectManager::LoadSpawnPoints: retail
0x29f07e compares r0 and 0x29f0a0 adds r0 after Tell calls. Partial
storage and virtual slots are documented above. No shared headers,
configuration, tools, Ghidra entries or prior evidence were modified.

The coordinator subsequently integrated this unit and independently checked
the complete configured set against pinned retail. Confirmed underlying
stream, virtual slot and forwarded-result observations were synchronized
as Ghidra entry comments through MCP and read back successfully. Existing
comments were preserved; no speculative complete class was installed.
