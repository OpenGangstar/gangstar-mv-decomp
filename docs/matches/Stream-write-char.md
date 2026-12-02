# Stream single-character write

The implementation follows gangstar-wch-decomp commit
69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/persistence/Stream.cpp and Stream.h. The cross-game database
classifies the WCH counterpart as exact with bytes_and_symbol evidence.
The source license remains in src/game/rendering/WCH-LICENSE.txt.

Ghidra MCP at port 8084 inspected the pinned Miami SHA-256
ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21.
MCP retrieved the exact function bytes, instructions, boundaries,
signature, decompiler guidance, call graph and all incoming/outgoing
instruction references. The retail Thumb symbol is 0x36a085; Ghidra's
0x10000 image-base adjustment puts the 24-byte body at 0x37a084 through
0x37a09b.

The body pushes lr and allocates twelve stack bytes, storing the char
at sp+7. It passes the temporary's address and count 1 through a virtual
call loaded from vtable byte offset 16, then restores the stack and
returns. The call is indirect, so no fixed callee identity is established.
MCP identifies two direct callers, DataStream::WriteByte and
DataStream::WriteBoolean, and one computed outgoing call.
There are no strings, globals, literal pools, jump tables or object field
accesses beyond the vtable pointer. Instruction alignment is two bytes.
The stack adjustment including the saved lr totals sixteen bytes.

MCP also inspected the related Stream::Read() at Ghidra 0x37a068, which
uses a virtual read slot at byte offset 12 and returns its stack byte.
The existing 44-byte Stream vtable was read at Ghidra 0x661610. The WCH
interface provides the destructor pair, Close, Read and Write slot order.
This is sufficient for the observed Write slot, without reconstructing
the entire virtual table or Stream object storage.

StreamWrite.cpp is an isolated dispatch view separate from the earlier
opaque storage view in Stream.h. Those partial declarations are not a
complete, unified class definition for whole-library linking. The new
class uses pure virtual declarations to express the observed call and
does not instantiate an object or emit a replacement retail vtable.
The overload forwards the char address and count using ordinary C++.
Return types of the virtual write and the forwarding overload follow
the reference and remain provisional for Miami.

The first compile with the existing GCC 4.4.0 ARMv5TE Thumb flags had
the correct 24-byte size and stack shape, but loaded the virtual target
before setting count 1. Retail sets count first. Disabling second-pass
instruction scheduling changed another instruction order and did not
match. Disabling strict aliasing retained the original mismatch.
Adding -mtune=xscale, which also appears in WCH's stream verification
configuration, reproduced the target exactly. The resulting unit flags
are recorded in android-arm.json. This is a per-unit compiler result,
without recovering all original compiler settings.

The standard verifier checks the selected object and linked image
against the pinned retail symbol:

```text
OK _ZN6Stream5WriteEc: 24 bytes at 0x36a085 (compiled and linked)
```

Objdiff CLI 3.8.1 reports 100.0 percent for the function. No compiler
output patching or inline assembly was used. The isolated function
adds 24 verified game bytes and no data or full-unit completion credit.
Raw MCP results remain local in build/stream-write-char-mcp.json.
No Ghidra database changes were performed by this worker.

## Coordinator reproduction

The coordinator independently rebuilt all configured units against the pinned
retail library. All 55 game functions retained exact object and linked bytes,
including the nine pre-existing HUD flag functions under XScale tuning.
Objdiff 3.8.1 reports 100 percent for every configured function. Confirmed
observations were synchronized through Ghidra MCP, with the uncertainties
above retained. Game coverage is 444 bytes; data and full-unit credit remain zero.
