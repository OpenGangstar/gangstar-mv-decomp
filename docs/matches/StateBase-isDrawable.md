# StateBase::isDrawable

Adapted from gangstar-wch-decomp commit
69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/core/StateBase.h. WCH's catalogue marks the four-byte function
at 0x2dacbd matched. The cross-game report classifies the Miami span
as exact with byte and normalized-symbol agreement.

Ghidra MCP inspected the pinned Miami image on port 8084 and confirmed
its SHA-256. The retail Thumb symbol value is 0x28e731, four instruction
bytes at 0x28e730. Ghidra's image base adds 0x10000, yielding body range
0x29e730 through 0x29e733. Disassembly and memory reads show return of
constant 1. No memory, global, string, stack, structure-offset or jump-table
references occur. Instruction alignment is two bytes. MCP reports no
direct callers/callees and only the external-entry incoming reference.
Neither instruction has outgoing references.

Ghidra's default signature is undefined isDrawable(void), labelled
__stdcall. This does not confirm the original return type or C++ member ABI.
The bool member declaration follows WCH provisionally. The weak retail
binding is preserved and the implementation accesses no object layout.

MCP also retrieved the related StateBase method list, the 60-byte vtable
at Ghidra 0x652758 (retail 0x642758), and its references. The final table
entry points to this method. Complete inheritance, virtual slot semantics,
class size, and original unwind metadata remain unverified. The isolated
partial declaration does not model virtual dispatch.

Using the existing isolated GCC 4.4.0 ARMv5TE Thumb flags, tools record
reported:

```text
OK _ZN9StateBase10isDrawableEv: 4 bytes at 0x28e731 (compiled and linked)
```

Objdiff CLI 3.8.1 reports fuzzy_match_percent 100.0 and matched_code 4.
The reference license is already retained in
src/game/rendering/WCH-LICENSE.txt. Original assembly remains tracked.
This isolated body earns four game bytes after coordinator verification.

Proposed Ghidra annotation: pinned retail body 0x28e730, Thumb, four bytes,
returns constant 1 without memory/object access. GCC 4.4.0 object and linked
body match. Reference bool member return and complete virtual layout remain
provisional. No Ghidra database changes were made by this worker.
