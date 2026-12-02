# DataStream integer and float writers

Verified functions are `_ZN10DataStream8WriteIntEi`, Thumb 0x369755,
and `_ZN10DataStream10WriteFloatEf`, Thumb 0x369791. Each complete
retail symbol is 60 bytes; the pair contributes 120 verified code bytes.
Before initial source reconstruction, the main database contained neither
function. Selection excluded the completed short, position, integer/float-read
and byte-operation units. Source similarity alone earned no matching credit;
the complete object and linked verification below establishes the result.

Pinned Miami SHA-256 is
ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21.
WriteInt raw SHA-256 is
e82959e795f786999e3160bd019fd5cb81727783080c9c3c3d75c7ec94a8a43b.
WriteFloat raw SHA-256 is
1f49d7aa62f451f7b83a86056bed4182be294889a3908343833be4f0b85dafbc.

## Full context before source

Actual Ghidra MCP retrieved program identity, complete memory and all
30 instructions per target, signatures, decompiler guidance, call graphs,
incoming references and outgoing references from every instruction.
Both full 60-byte memory spans equal the independently read pinned ELF
symbols. The address conversion is retail even instruction address plus
0x10000. All 13 direct WriteInt callers and three WriteFloat callers were
retrieved without pagination truncation. The related forwarding Write
implementation, constructor and full 44-byte DataStream vtable were
retrieved. Raw evidence is local in
build/datastream-write-int-float-mcp.json.

Each function saves lr and allocates 12 additional stack bytes (16 total).
The input word is stored at final sp+4; the swap flag is loaded from
this+12. False retains that word; true permutes its four bytes. The body
then calls this object's virtual Write at address-point+16 with the local
address and length 4. The return count is ignored. Both have internal
conditional/return branches and one indirect BLX. There are no direct
calls, literal pools, strings, globals, GOT accesses or link bindings.

WriteFloat receives the original 32-bit payload in r1 and operates on its
bits without float arithmetic, numeric conversion or VFP instructions.
Fresh MCP for SaveGame::BlockV3D::Write confirms three calls preceded by
ordinary word loads into r1 from the object's +12/+16/+20 fields. The
complete caller is at retail 0x2cb554, 36 bytes; capture is local in
build/datastream-write-float-caller-mcp.json. The float declaration follows
the pinned WCH counterpart and this bit-transport evidence. Ghidra's
phantom float parameter plus undefined in_r1 is not adopted as source.

## Reference and readable candidate

The reference is gangstar-wch-decomp commit
69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/persistence/DataStream.cpp, DataStream.h and Stream.h. The
cross-game comparison maps Miami target indices 8364/8365 uniquely by
symbol to WCH source 12509/12508, both marked matched game code in the
pinned status JSON. This establishes a source lead, not Miami byte identity.
License is retained in src/game/rendering/WCH-LICENSE.txt.

The candidate is src/game/persistence/DataStreamWriteIntFloat.cpp.
WriteInt updates the value word before virtual Write. WriteFloat reads
the original parameter's representation through a const int reference,
conditionally permutes it into a float/int union, assigns the resulting
float representation back to the parameter and passes that parameter's
address. This address-based input view was selected from Miami's actual
early parameter spill and reloads after the reference's separate local
union failed to reproduce them. No initialization, count checks or error
policy is added. The const-int view of float storage is a legacy type-pun
and is not portable under ISO C++ strict-aliasing rules. Signed shift/mask
and union idioms also follow the reference and tested legacy compiler
profile. The result is a pinned-compiler body match, not a claim of a
portable replacement for arbitrary hosts or optimization settings.

The byte-permutation expression groups the outer bytes first, then the
middle-byte terms, following the actual instruction ordering and the
already verified Miami integer/float reader expression. Proposed first
flags include -mtune=xscale and -fno-tree-reassoc, supported by that
closely related match; this pair was then independently compiled below.

Partial storage declarations express open at +4, wrapped pointer at +8
and swap at +12. The ordinary virtual destructor is declared without
a body, rather than using the pure-destructor placeholder from older
isolated views. Earlier Read/Write declarations preserve the real slot
ordering while keeping metadata ownership outside this unit. No vtable,
destructor body, common header or recovered Ghidra type is supplied.
Complete class definition and ODR reconciliation remain a separate task.

The local proposal is build/datastream-write-int-float-units.json. It
contains only these two symbols, ordinary code units and no external
bindings. Existing shared configuration and prior submissions are intact.

## Completed verification

Four meaningful candidates were tested after the explicit coordinator
compiler gate. WriteInt's complete 60-byte object already matched in
candidate 1 and remained unchanged. The float investigation was:

| Candidate | Source difference | Result |
| --- | --- | --- |
| 1 | Separate WCH float/int local union | 54 bytes; payload register-promoted until final store |
| 2 | Integer-pointer update of original float parameter | 60 bytes; live destination pointer uses r4 and a different frame |
| 3 | Union-reference update of original parameter | Same unmatched pointer/frame pattern as candidate 2 |
| 4 | Read original bits, union result, assign parameter, then Write | Complete 60 bytes exact |

The final flags, unchanged throughout this bounded pass, are:

```text
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
-mtune=xscale -fno-tree-reassoc
```

The scoped harness imports the current coordinator verifier, selects only
this unit and writes build/datawrite. Actual successful terminal output:

```text
OK _ZN10DataStream8WriteIntEi: 60 bytes at 0x369755 (compiled and linked)
OK _ZN10DataStream10WriteFloatEf: 60 bytes at 0x369791 (compiled and linked)
```

Both complete raw compiler symbols and linked symbols equal the retail
hashes above. There are no call or data relocations in these bodies. A
separately linked reference object was also checked against all 120
original retail bytes. Record proposal is
build/datastream-write-int-float-records.json; actual final disassembly
and terminal output remain in build/datawrite-candidate4.s and
build/datawrite-candidate4.log. Cygwin vfork warnings recovered internally
on candidates 3/4; the final verifier returned success. No source changes
were made to compensate for those transient runtime failures.

Objdiff 3.8.1 raw-object report is 100% fuzzy match, 120/120 code bytes,
2/2 functions, in build/datawrite/object-objdiff.json. Additional reports
using the full reference or compiled linked ELF fail on a nonzero-address
section: "Section 1 (.text._ZN10DataStream10WriteFloatEf) has non-zero
address". No linked-image objdiff percentage is claimed. This report
parser limitation does not replace or weaken the complete linked-byte
checks above; original compiler/linker images were not rewritten.

The pair establishes 120 individually selected game-code bytes, with
zero data, context or complete-unit credit. Compiler settings, aliasing
limits and partial class views remain explicit. No shared headers,
tools, configuration, Ghidra entries or prior submissions were modified.

## Coordinator integration

The coordinator refreshed live Ghidra MCP context and independently reran the
complete pinned-retail record. All seven selected functions reproduce their
complete extents, adding 392 code bytes and preserving the previous 90 game
matches. Coverage is 97 of 8,045 functions and 1,944 of 918,742 code bytes.
Data and complete-unit credit remain zero. Confirmed comments were appended
through MCP and read back; existing comments were preserved. No speculative
shared types or signatures were installed. Independent review validated the
five reader bodies and dependency pins; the stream writer source retains its
legacy aliasing limitations. SpawnPoint remains an unverified research candidate.
