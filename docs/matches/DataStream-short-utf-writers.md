# DataStream short and length-prefixed text writers

Selected research targets are `_ZN10DataStream10WriteShortEi`, Thumb
0x369725, 46 bytes, and `_ZN10DataStream8WriteUTFEPKc`, Thumb 0x369891,
36 bytes. Combined proposed extent is 82 game bytes. Main's current
verification configuration and database contained neither target when
selected; the coordinator reserved this pair before reconstruction.
There is no WriteUnsignedShort symbol in the observed DataStream API.

Pinned Miami library SHA-256 is
ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21.
Complete raw WriteShort SHA-256 is
a38b3679bdf72675e82aaa99a25ce70a22d167d68473cf8aa0919a60c46a101a.
Complete raw WriteUTF SHA-256 is
079a1011806bbcc95d1218d4c8cbe52f498ad26ef69da64b46e9bffd2f58f308.

## Actual context before source

Fresh Ghidra MCP supplied program identity, complete memory spans,
all 23/16 instructions, signatures, decompilation, callers/callees,
incoming references and outgoing references from every instruction.
The complete 46/36-byte memory reads equal the independently read
pinned ELF symbol spans. Ghidra instruction addresses add 0x10000 to
the even retail address. Incoming references and callers were retrieved
without truncation. WriteShort has one recorded direct caller, WriteUTF
at retail 0x3698a2. WriteUTF has no identified direct callers; this does
not establish that the exported function is never used.

WriteShort saves lr and allocates another 12 bytes, placing an unsigned
16-bit local at final sp+6. It reads swapBytes at this+12, truncates or
swaps the low two input bytes, then calls this object's virtual Write at
address-point+16 with the local address and size 2. It ignores the count.
Its entire extent consists of instructions, including the final return
and swap-branch back edge. It has no direct calls, pools, strings, GOT
accesses, global references or proposed external bindings.

WriteUTF saves r4/r5/r6/lr and does not reserve additional local stack.
Its three calls are strlen(text), WriteShort(length), then this object's
virtual Write(text,length) at slot 16. It preserves the wrapper, input
pointer and length across those calls. It does not include a terminator
in the payload and does not perform a character-set conversion. The
method name alone is not proof of Unicode validation or encoding rules.
It writes the low 16 bits of the length prefix through WriteShort but
passes the complete 32-bit length value to the buffer write, preserving
the observed behavior without adding bounds, null checks or error policy.
There are no local branches, strings, literal pools or caller GOT loads.

The forwarding Write implementation, DataStream constructor and complete
Stream/DataStream vtables were retrieved independently. They corroborate
the buffer-write slot and swap flag. Raw target/context captures remain
local in build/datastream-short-utf-mcp.json and
build/datastream-short-utf-plt-mcp.json. No Ghidra writes were performed.

## Independently pinned strlen call

The Thumb caller's BLX at retail 0x369898 targets the aligned ARM PLT
entry at 0x27e490. The complete 12-byte stub was read through MCP and
matches the pinned ELF, SHA-256
251411af8507efe0f72e94fc8ba9064f629c369e161224d022ebd68a1ea0e68b.
The actual three-instruction ARM stub independently decodes to GOT slot
0x673bd0. Exactly one REL .rel.plt R_ARM_JUMP_SLOT22 relocation covers
that slot and names strlen, an undefined GLOBAL FUNC import with default
visibility. The raw initial slot word is 0x27e3c8, the PLT resolver.

Fresh MCP also retrieved the PLT metadata, disassembly, references and
each instruction's outgoing references, plus all four GOT bytes at
rebased address 0x683bd0. Ghidra supplies synthetic import address
0xaf3040 there; that is not a recovered runtime function address and
does not replace the raw ELF relocation identity. The current production
retail_bindings validator independently accepts this stub/hash/slot/import
binding. No whole-GOT reconstruction or import implementation is proposed.

MCP labels strlen size_t(char*). The actual caller transfers a pointer
in r0 and preserves the full word result in r5. The source's unsigned-int
return/const-char input declaration follows pinned WCH NativeStdio.h and
the 32-bit call ABI. Const spelling is not recoverable from the imported
C symbol name alone. No assumption about a VFP or alternate return path
is used, and runtime strlen implementation internals are not reconstructed.

## Reference and candidate units

The source adapts gangstar-wch-decomp commit
69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/persistence/DataStream.cpp, DataStream.h, Stream.h and
src/game/core/NativeStdio.h. License is retained in
src/game/rendering/WCH-LICENSE.txt. Cross-game target 8363/8371 maps
uniquely by symbol to WCH source 12511/12512; the pinned status JSON
marks both matched game code. These are semantic/source leads rather
than target byte proof.

Source candidates are src/game/persistence/DataStreamWriteShort.cpp
and DataStreamWriteUTF.cpp. Their partial class declarations are identical.
An ordinary virtual destructor is declared without a body, observed
preceding Read/Write declarations fix the actual slot ordering, and
natural fields express open +4, wrapped pointer +8 and swap +12.
Neither candidate supplies a vtable or destructor implementation. Complete
class/interface and combined-program ODR reconciliation remain separate.

The two sources compile separately so WriteUTF retains an ordinary
undefined call to the pinned WriteShort symbol. Its dependency fingerprints
are the selected 46-byte Thumb helper and the independently checked
12-byte ARM strlen PLT entry. The short-write unit has no external binding.
No helper body is copied, substituted or separately credited through the
UTF unit. The local proposed configuration is
build/datastream-short-utf-units.json, using the established Thumb flags
plus -mtune=xscale as the first scheduling hypothesis.

## Completed verification

Four meaningful short-writer candidates were tested after the explicit
coordinator gate. WriteUTF was first compiled after the fourth short
candidate passed, and matched on that first compilation:

| Candidate | Short-write expression | Result |
| --- | --- | --- |
| 1 | Original WCH masks and shifts | 46 bytes; narrowing/register order differs |
| 2 | Narrow input to a local unsigned short before the conditional | 42 bytes; common narrowing hoisted ahead of the branch |
| 3 | Narrow only inside the true branch with ordinary int promotions | 48 bytes; extra shift and arithmetic shift differ |
| 4 | Branch-local 16-bit truncation plus explicit unsigned-int shift operands | Complete 46 bytes exact |

The final readable short expression truncates the input to 16 bits before
swapping, uses unsigned shifts and OR, and stores an unsigned-short local.
The false branch still truncates the original int when storing that local.
These operations retain the low-two-byte behavior for all int inputs;
no inline instructions, volatile barriers or output patches are involved.

Both units use the established GCC 4.4.0 flags:

```text
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
-mtune=xscale
```

The scoped harness imports current coordinator modules, selects only these
two units and writes build/datashortutf. Successful terminal output:

```text
OK _ZN10DataStream10WriteShortEi: 46 bytes at 0x369725 (compiled and linked)
OK _ZN10DataStream8WriteUTFEPKc: 36 bytes at 0x369891 (object relocations validated; linked bytes exact)
```

WriteShort's complete compiler-object and linked symbols match the retail
hash above; it has no relocations. WriteUTF's object has two canonical
unresolved REL Thumb calls, to strlen and WriteShort. The unchanged strict
validator checks both call opcodes/addends and pinned dependency identities
before GNU ld resolves the Thumb/ARM interworking and direct Thumb call.
Its complete linked symbol matches the retail hash above. The indirect
buffer-write call remains ordinary virtual dispatch.

Separately linked reference objects were checked against all original
82 retail bytes before objdiff. Recorded proposal evidence is
build/datastream-short-utf-records.json, and successful terminal output is
build/datashortutf-candidate4.log. A transient Cygwin fork warning on an
earlier attempt recovered internally; candidate 4 completed without that
warning and passed the strict verifier. The gate was released after all
compiler/assembler/linker processes reached terminal completion.

Objdiff 3.8.1 raw-object scores are WriteShort 100% and WriteUTF 96.25%.
The UTF object retains unresolved calls and is not retail-byte exact.
The separate original linked-image comparisons are 100% for both complete
functions, totaling 82/82 bytes and 2/2 functions. Reports are
build/datashortutf/object-objdiff.json and linked-objdiff.json. No parser
workaround or zero-based diagnostic copy was required for these separate
single-function units. A two-byte section-alignment tail outside the
46-byte short symbol earns no credit.

The result establishes 82 individually selected game-code bytes only.
Dependency bodies, runtime import implementation, inferred complete class
types, padding, data and complete units earn no additional credit. Runtime
error policy and arbitrary host/compiler behavior are not established.
Shared headers, tools, configuration, Ghidra entries and prior submissions
remain unchanged.

## Coordinator integration

The coordinator refreshed live MCP context and independently reran the complete
pinned-retail record and rebuild. NPC, WriteShort and WriteUTF reproduce all
322 selected bytes while preserving the previous 102 game matches. Coverage
is 105 of 8,045 functions and 2,658 of 918,742 code bytes. Data, dependencies,
padding and complete units earn zero additional credit. All three functions
pass the full project objdiff report at 100%; NPC and UTF use their original
linked images and WriteShort uses the raw object. Confirmed comments were
appended through MCP and read back without replacing existing comments or
installing speculative shared types/signatures. Independent reciprocal
reviews validated source, complete selected bytes, canonical calls, strlen
ARM PLT/import evidence, dependency pins, provenance and ABI limitations.
