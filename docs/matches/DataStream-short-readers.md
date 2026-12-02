# DataStream short readers

The selected persistence pair is DataStream::ReadUnsignedShort(),
`_ZN10DataStream17ReadUnsignedShortEv`, Thumb 0x369625, 50 bytes, and
DataStream::ReadShort(), `_ZN10DataStream9ReadShortEv`, Thumb 0x369659,
12 bytes. The pinned Miami library SHA-256 is
ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21.
The cross-game comparison maps target indices 8357/8358 to WCH source
indices 12493/12494 by unique symbol correspondence. The pinned WCH
status JSON reports both matched. This correspondence was used as a
source lead rather than as evidence of Miami byte identity.

Actual Ghidra MCP supplied program identity, complete memory spans,
signatures, complete disassembly, decompilation, incoming references,
call graphs and outgoing references for every instruction before source
reconstruction. Ghidra addresses are the even retail instruction
addresses plus 0x10000: 0x379624 and 0x379658. Both complete memory spans
equal their pinned ELF symbol bytes. Related DataStream::Read(void*,int)
and the constructor DataStream(Stream&,endian) were also inspected.
Raw MCP results remain local in build/datastream-short-mcp.json.

ReadUnsignedShort initializes a two-byte local to zero, dispatches Read
through this vtable at byte offset 12 with that local and length 2,
then reads the swap flag at this+12. False returns the unsigned value;
true swaps its two bytes and zero-extends the result. The read result
is ignored. Zero initialization is retained even if Read writes fewer
than two bytes. The function saves r4,r5,lr and allocates another 12
stack bytes (24 bytes total), with the local addressed at final sp+6.
It contains one indirect BLX and no direct calls, literals, globals,
strings, jump tables or data relocations. Its only recorded direct
caller is ReadShort, at retail 0x36965a.

ReadShort calls ReadUnsignedShort directly and sign-extends the low
16 bits. It saves r4 and lr, without another local stack allocation.
Its only recorded direct caller is ReadUTF at retail 0x3696e6. Ghidra's
inferred ushort/int return types are not source declarations: the
unsigned routine's source int follows WCH and observed zero extension;
the signed routine's short follows WCH and observed sign extension.

The related constructor stores its Stream pointer at this+8, copies
the source stream's open flag to this+4, and stores order==BigEndian
at this+12. The independently read 44-byte DataStream vtable at retail
0x651580 / Ghidra 0x661580 confirms destructor pair, Close, then Read
at address-point+12. Its Read entry resolves to the separately inspected
DataStream::Read at retail 0x3695e9. The MCP vtable memory contains
rebased code pointers; these are distinguished from retail addresses.
The source uses the reference's ordinary inheritance and bool fields
to express the observed storage, and a partial virtual interface to
express the observed call slot. No vtable is emitted by these units.
Other Stream operations and complete class layout remain unrecovered;
these views require reconciliation with existing partial Stream views
before any complete combined C++ library or ODR claim.

## Source and dependencies

The source bodies and partial declarations are adapted from
gangstar-wch-decomp commit 69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/persistence/DataStream.cpp, DataStream.h and Stream.h.
The retained license is src/game/rendering/WCH-LICENSE.txt. The source
files are src/game/persistence/DataStreamUnsignedShort.cpp and
src/game/persistence/DataStreamShort.cpp. Their partial declarations
are identical, and the bodies are compiled separately to preserve the
direct call without requiring unsupported internal relocation handling.

ReadUnsignedShort needs no external symbol bindings: its ordinary
virtual dispatch generates no link relocation. ReadShort's only pinned
dependency is the selected ReadUnsignedShort symbol at 0x369625, size
50. That binding is independently fingerprinted against the pinned ELF.
The worker's proposal remains in build/datastream-short-units.json; the
coordinator integrated both reviewed units into config/android-arm.json.
No compiler tools were changed. Source contains no
absolute-address calls, compiler-runtime substitutes or assembly.

## Verification

Three meaningful candidates were tested with GCC 4.4.0 after the
coordinator released the compiler gate. Candidate 1 used the WCH mask
expression and default established flags; it generated 56 bytes with
a literal mask, versus retail 50 bytes. Candidate 2 used a final
unsigned-short cast and -mtune=xscale, producing 50 bytes but an
arithmetic right shift and different operand order. Candidate 3 uses
explicit unsigned-int shift operands and a final unsigned-short cast.
This is ordinary unsigned byte swapping with the observed logical right
shift and halfword truncation. The signed wrapper required no source or
flag iteration.

Both units use:

```text
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
```

ReadUnsignedShort additionally uses -mtune=xscale to reproduce argument
move scheduling. ReadShort uses the default tune. The scoped harness
imports the current coordinator verification tools, selects only the two
units, and writes build/datashort. It neither changes shared tools nor
relaxes any validator. Successful terminal output, exit status 0:

```text
OK _ZN10DataStream17ReadUnsignedShortEv: 50 bytes at 0x369625 (compiled and linked)
OK _ZN10DataStream9ReadShortEv: 12 bytes at 0x369659 (object relocations validated; linked bytes exact)
```

The complete unsigned function is byte-exact in its object and linked
image, including the stack layout and every branch. Its SHA-256 is
4fefbb86f2c521725969f98e0709e26a1e725db88c67fc1a131e939680f0ea1e.
The signed wrapper's complete linked image is byte-exact, SHA-256
dfeb1272eeb186121989d1295574315bc2b26338e83ae4074a48e6dfec0059c1.
Its relocatable BL instruction retains the canonical unresolved call
addend, which is validated before linking to the pinned unsigned helper.
It is therefore a linked-code match, rather than raw relocatable-byte
identity. Independently linked reference objects were compared against
both original retail spans before producing linked objdiff results.

Objdiff 3.8.1 reports 100% fuzzy match and 62/62 matched code bytes,
2/2 functions for both object and linked reports. The signed wrapper's
object result is objdiff's relocation-aware comparison and does not
mean its unresolved BL displacement equals the retail displacement.
Local reports are build/datashort/object-objdiff.json and
build/datashort/linked-objdiff.json; recorded verifier evidence is
build/datastream-short-records.json. Early candidates encountered
transient Cygwin vfork heap failures with successful internal retries;
the final exact run completed without that runtime failure. Candidate
logs remain under build/datashort-candidate*.log.

The result establishes two isolated function bodies, totaling 62 game
bytes, under the pinned dependencies and flags. It does not establish
complete class definitions, original translation-unit ownership,
runtime I/O behavior or a runnable library. Existing assembly listings
remain intact. Confirmed annotation proposals are ReadUnsignedShort
returning zero-extended int, ReadShort returning signed short, Read
dispatch at vtable byte offset 12, and swapBytes at this+12. No Ghidra
database entries, shared configuration, headers or tools were modified.

The coordinator subsequently integrated both units, verified the entire
configured set against the pinned retail image, and synchronized confirmed
dispatch, field and result-extension observations as Ghidra disassembly
comments through MCP. Readback confirmed both annotations. Existing comments
were preserved, and no speculative complete class or return-type name was
installed as a prototype.
