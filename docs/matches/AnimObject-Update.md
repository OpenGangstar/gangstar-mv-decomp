# AnimObject::Update(int)

Status: original object relocations validated and20byte linked body exact;
coordinator integration/review pending. This does not reconstruct UpdateFrame.

## Provenance and Miami difference

src/game/characters/AnimObjectUpdate.cpp adapts the wrapper concept from WCH
69988911f45f44aa0abe5305ed57be7161e1d984, src/game/characters/AnimObject.cpp
and AnimObject.h. MIT notice remains in src/game/rendering/WCH-LICENSE.txt.
WCH ignores elapsed and calls UpdateFrame() with no arguments. Miami's actual
instructions instead convert signed elapsed to float and pass the bits in r1
to _ZN10AnimObject11UpdateFrameEf. The candidate therefore uses ordinary
UpdateFrame(static_cast<float>(elapsed)); it does not copy WCH's noarg body.
The partial storage view follows the current Miami AnimObject.cpp. No shared
headers, tools, configuration or registry was modified.

## Complete actual context

Actual Ghidra MCP port8084 retrieved Update metadata, all eight instructions,
complete20byte memory, callers/callees, incoming refs and outgoing refs from
every instruction before source. build/anim-update-mcp.json also contains
UpdateFrame metadata/disassembly/calls/xrefs/decompiler and full140byte memory,
plus the actual vtable memory. build/anim-update-related.json retrieves missing
tail references and PLT/GOT memory; build/anim-update-elf.json pins symbols,
full dependency bytes/hashes and true dynamic relocation identity. Ghidra
addresses are retail addresses plus0x10000; it also rebases some pointers.

_ZN10AnimObject6UpdateEi is Thumb0x363329,20bytes, SHA-256
a06a3398c62a13447c0b67c1d324fb5d1cd937d1f469fdeb25bf8f33e7c52047.
It saves r4/lr, retains this in r4, moves signed elapsed from r1 to r0, calls
__aeabi_i2f at0x36332e, moves its float bit result to r1, restores this to r0,
calls UpdateFrame(float) at0x363336, and pops r4/pc. There are no literal pools,
strings, field accesses, globals, indirect calls or conditional branches.
The complete memory span is0x363328..0x36333b, including the return instruction.

MCP reports no direct callers and only an export entry reference. The actual
_ZTV10AnimObject has12bytes at retail0x651198: two zero words followed by
Thumb pointer0x363329. R_ARM_RELATIVE relocates that entry at0x6511a0.
MCP separately shows the slot referencing Ghidra Update+1 and constructors/
destructors referencing its address point. The selected method is the observed
Update virtual entry, although this isolated view models storage explicitly.
It does not establish a complete virtual class definition or allocation size.

## Float overload and analysis limits

The real ELF symbol _ZN10AnimObject11UpdateFrameEf is Thumb0x36329d,140bytes,
SHA-256eacf41d4acc26cf350290144ad3fb84c4e407c4e406b94df2479db88a6b5fd78.
Its instructions preserve incoming r1, read sprite+40/animation+16, obtain
animation duration, convert it to float, divide elapsed by the literal50.0f,
multiply by speed+28 and add frame+20. It selects loop/onetime policy using
frameLimit+24 and clamps the resulting frame. This confirms a float elapsed
argument, beyond the symbol's mangled identity. Related calls and five incoming
calls are retained in raw MCP context; this dependency is not reconstructed.

Ghidra falsely treats its final __aeabi_fsub call as noreturn, truncating the
reported body to132bytes through Ghidra0x37331f. The complete ELF/MCP memory
contains an additional `60 61` store r0,[r4,#20] at0x373320, `eb e7` branch
back to0x3732fc at0x373322 and `00 00 48 42` float50.0f at0x373324. The
literal's incoming read from0x3732b6 is confirmed by MCP. Missing code refs
from the unanalysed tail are empty; they are not treated as proof of no flow.
No Ghidra writes were made. Proposed annotation: correct helper noreturn,
recover the tail instructions and mark the final four bytes as literal data.
The decompiler's apparent float return type is unreliable and not required
by this void wrapper, which discards any return value. Full original source
return declarations and a common class header remain unproved. As with other
isolated units, differing partial class definitions need ODR resolution for
a runnable combined C++ program.

## True external import identity

__aeabi_i2f is undefined GLOBAL FUNC in .dynsym at index18587. The .rel.plt
R_ARM_JUMP_SLOT(type22) references that index at GOT0x673ed0. Its ARM PLT
entry at0x27ed90 is12bytes `03c68fe2f5ca8ce238f1bce5`, SHA-256
bc56a0bd5c90e58d50559c102482456a7cd2964f7df38c815523a31ecdf64929.
ARM decoding computes ip=PC+8+0x300000+0xf5000 then loads PC at[ip+0x138]:
0x27ed90+8+0x300000+0xf5000+0x138=0x673ed0. This ties the caller to the true
import. Ghidra's externally resolved GOT placeholder is not an identity proof.

The proposed unit is recorded in ignored build/anim-update/config.json:
animobject-update, selected symbol0x363329, ordinary Thumb binding for
UpdateFrame at0x36329d with the complete140byte hash, ARM PLT binding for
__aeabi_i2f with its12byte hash and plt_got0x673ed0. Binding objects contain
typed absolute symbols and no allocated bytes or dependency implementation.

## Compiler and comparison result

One candidate compiled with GCC4.4.0 and:

```
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
```

The scoped ignored build/anim-update-verify.py imports live main tools through
PYTHONPATH and patches only its in-process ROOT/CONFIG. retail_records validates
both dependencies against the actual ELF before verify checks original object
relocations and full linked bytes; prepare_targets generates the independent
retail reference. The original object contains two canonical R_ARM_THM_CALL
REL calls at offsets6 and14; GNU ld resolves them to ARM BLX and Thumb BL.
Recovered Cygwin fork warnings did not prevent terminal success, exit0.

```
OK _ZN10AnimObject6UpdateEi: 20 bytes at 0x363329 (object relocations validated; linked bytes exact)
object SHA-256 d375c5d5c34ea665344381ba5c0e4fe85e9bec3d7cd4c883a6bd55219407f035
object bytes 10b5041c081cfff7feff011c201cfff7feff10bd
linked SHA-256 a06a3398c62a13447c0b67c1d324fb5d1cd937d1f469fdeb25bf8f33e7c52047
linked bytes 10b5041c081c1bf730ed011c201cfff7b1ff10bd
```

Objdiff-cli3.8.1 compares the reference target/animobject-update.o against
base/animobject-update.o at91.875% and base/animobject-update.elf at100.0%.
The raw object's unresolved canonical call bytes differ by design; exactness
is established by the complete linked20byte comparison. Actual reports are
build/anim-update/objdiff-object.json and objdiff-linked.json. Evidence hashes
are in build/anim-update/evidence.json. Compiler gate released to coordinator.
No assembly replacement, output patch, absolute function-pointer cast or
embedded helper implementation was used.

## Coordinator reproduction

The coordinator independently retrieved complete target context through MCP
and verified all71 configured game functions,1090bytes, against the pinned
retail image. The complete new symbol extents match after normal compilation
and linking. Objdiff3.8.1 reports100percent for each configured comparison;
call-bearing units compare linked images, without claiming unresolved raw
object equality. The relocation-free Onetime body matches both stages.

All56 repository tests passed with ARM fixtures required. Dependencies receive
no duplicate game credit; game data and complete-unit credit remain zero.
Confirmed observations were synchronized through Ghidra MCP. The accepted
integer-register helper prototype view does not repair its separate false
nonreturn flag; docs/GHIDRA-SOFT-FLOAT.md records exact before/after results
and the remaining body/flow limitation. Original return declarations,
complete class/virtual layout and runtime helper internals remain provisional.
