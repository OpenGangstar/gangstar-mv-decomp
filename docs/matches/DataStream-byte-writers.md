# DataStream byte and boolean writers

Status: both complete 14-byte linked bodies independently verified against
retail, with original object call relocations validated; coordinator review
and integration pending. The selected extents total 28 bytes, excluding padding.

## Reference and selected extents

src/game/persistence/DataStreamWriteByte.cpp adapts WCH revision
69988911f45f44aa0abe5305ed57be7161e1d984, src/game/persistence/DataStream.cpp,
DataStream.h and Stream.h. The MIT notice remains in
src/game/rendering/WCH-LICENSE.txt. Both true same-symbol WCH counterparts are
matched game functions in main build/cross-game/wch-to-mv-status.json. WCH's
WriteByte is 18 bytes and WriteBoolean is 14 bytes; Miami independently has
14 bytes for each. Cross-game correspondence is a source lead, not byte proof.

| Symbol | Retail Thumb | Size | Complete retail SHA-256 |
|---|---|---:|---|
| _ZN10DataStream9WriteByteEi | 0x3698b5 | 14 | a12b051ccb5df5e83d951b13a1a650887e0897ee5c726aeea5b410b9f003111f |
| _ZN10DataStream12WriteBooleanEb | 0x3698c5 | 14 | 1c89242d50637a05a523b0cf97e1ef2654083d4af143cc1a08e8ec14262e0d43 |

## Actual analysis before source

Actual Ghidra MCP at 127.0.0.1:8084 retrieved complete metadata, all six
instructions and all 14 memory bytes for each target, decompilation, incoming
references, callers/callees and outgoing references from every instruction.
build/datastream-write-byte-mcp.json retains the complete results. Related
Stream::Write(char), DataStream constructor and buffer-write forwarding body
were independently retrieved, with the DataStream vtable, in
build/datastream-write-byte-related.json. ELF symbols and exact bytes/hashes
are in build/datastream-write-byte-elf.json. Ghidra addresses are retail
addresses plus 0x10000. No Ghidra changes were made.

Both selected functions save r4/lr, shift the argument left by 24 bits, load
the underlying Stream pointer at this+8, arithmetic-shift the argument right
by 24 bits, directly call Stream::Write(char), and return through pop PC.
WriteByte's callsite is retail 0x3698bc; WriteBoolean's is 0x3698cc. The
complete bodies are 0x3698b4..0x3698c1 and 0x3698c4..0x3698d1. Their final
return instructions are included. Neither body contains a literal, string,
global/GOT read, conditional branch, jump table or indirect call.

The only identified direct caller of WriteByte is SaveGame::BlockWeapon::Write.
WriteBoolean has no identified direct caller. This is not proof that an export
has no other or indirect consumers. Both have ordinary this/argument ABI in
r0/r1 and no hidden return buffer. Return declarations follow WCH's void bodies;
the observed wrappers do not use the helper's result.

## Pinned helper and partial layout

The true helper is _ZN6Stream5WriteEc, Thumb 0x36a085, 24 bytes, SHA-256
11f9d283db7e043e6ac4ebd43f0e7ad21af504274d9441a709e14b8bf7c4196d.
Its complete bytes are:

```
00b583b06a46073211700368111c01221b69984703b000bd
```

It stores the supplied low byte at local sp+7, then dispatches the underlying
buffer-write method through its vtable at byte offset 16, passing that byte's
address and length 1. It saves LR and reserves 12 more stack bytes. The
indirect call belongs to this pinned dependency, not the selected wrappers.
No helper implementation is compiled alongside the pair, and no helper credit
is added. A typed absolute Thumb declaration will resolve each ordinary call.

The constructor independently stores the underlying stream at this+8, copies
its open byte to this+4, and sets swapBytes at this+12. The partial Stream
interface retains the destructor pair, Close, Read and Write order needed to
describe the observed slot 16; the selected code itself needs only the named
nonvirtual Write(char) declaration. The partial DataStream view follows the
existing reviewed units. It does not establish complete class layout, all
virtual interfaces, allocation size or a runnable combined library; common
header/ODR reconciliation remains separate.

The observed arithmetic shift establishes signed low-byte argument extension.
The candidate uses plain char as in WCH, with -fsigned-char proposed explicitly
for this unit. That is a compiler/ABI choice to verify, not proof of an original
build flag or a change to the mangled `char` type. WriteByte truncation outside
the signed-char range follows the selected GCC implementation. WriteBoolean's
ordinary source accepts canonical C++ bool values; behavior for invalid bool
representations is not independently claimed. Endian state is not read here.

## Completed compiler and byte verification

The isolated proposed unit is build/datastream-write-byte-unit.json and the
ignored current-main-tool harness is build/datastream-write-byte-verify.py.
The first candidate used the established GCC 4.4.0 -O2 ARMv5TE Thumb PIC flags
plus -fsigned-char and -mtune=xscale and produced both exact linked bodies:

```
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
-fsigned-char -mtune=xscale
```

The harness imports current main tools through PYTHONPATH, patches only its
own in-process ROOT/CONFIG, and calls retail_records, verify(retail=elf) and
prepare_targets. Actual evidence/configuration are saved in
build/datastream-write-byte/evidence.json and config.json. Each complete
14-byte symbol has one R_ARM_THM_CALL REL relocation at offset 8, to the same
undefined helper. The original call opcode and canonical -4 addend are checked,
then the helper's exact identity, size and hash are checked against retail.
No helper implementation is linked or silently replaced.

```
OK _ZN10DataStream9WriteByteEi: 14 bytes at 0x3698b5 (object relocations validated; linked bytes exact)
OK _ZN10DataStream12WriteBooleanEb: 14 bytes at 0x3698c5 (object relocations validated; linked bytes exact)
```

Both complete raw object bodies are identical:

```
10b5090680680916fff7feff10bd
```

Their SHA-256 is
cacdd1d6c1663454fbb830e2b670d3f4b6758ea1f3402f1296c7c7a8145ed9be.
These raw bytes retain the unresolved call and are not claimed retail-exact.

The complete linked WriteByte body is:

```
10b509068068091600f0e2fb10bd
```

The complete linked WriteBoolean body is:

```
10b509068068091600f0dafb10bd
```

Their linked hashes exactly equal the corresponding complete retail hashes
in the table. Objdiff-cli 3.8.1 compares independently generated retail reference
target/datastream-write-byte.o against the original object at 99.166664% for
each function and the final linked ELF at 100.0% for each function. Actual
reports are build/datastream-write-byte/objdiff-object.json and
objdiff-linked.json. The raw similarity score does not establish byte identity;
the complete linked hash comparison does. Two-byte alignment tails outside each
14-byte symbol receive no credit. All compiler/assembler/linker processes
terminated successfully with exit 0 and the compiler gate was released.
No shared tools, headers, configuration, commits or Ghidra entries changed.

## Coordinator integration

The coordinator independently reran the complete retail record: all seven
selected stream functions match their complete retail extents, adding 192 code
bytes while preserving the previous 83 matches. Confirmed per-function facts
were appended through Ghidra MCP and read back successfully. Existing comments
were preserved; no speculative class definitions or signatures were installed.
The shared ABI research is documented in ../STREAM-DATASTREAM-ABI.md.

The full project report rejects the linked ELF with objdiff 3.8.1:
`Section 1 (.text._ZN10DataStream12WriteBooleanEb) has non-zero address`.
The normal project entry therefore uses the raw object. Against the regenerated
project target, this relocation-aware comparison reports 100.0% for each
function; the earlier standalone object report above remains 99.166664%.
Neither object score establishes raw unresolved-call byte identity.
The worker linked report above and
the independent complete linked-byte equality remain separate evidence; no
project linked-report score is claimed. No verifier or object bytes changed.
