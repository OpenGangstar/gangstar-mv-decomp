# AnimObject::Load: external Thumb call proving target

Status: compiler-produced object relocations validated and complete linked
bytes verified against the pinned retail function. The unresolved object
is not claimed as raw-byte matched.

Source: src/game/characters/AnimObjectLoad.cpp. Reference implementation
is gangstar-wch-decomp revision69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/characters/AnimObject.cpp and AnimObject.h. Its ordinary
`void AnimObject::Load() { Unload(); }` body is also supported by Miami's
complete instructions. MIT notice remains in
src/game/rendering/WCH-LICENSE.txt. No proprietary source provenance is
asserted.

WCH's catalogue marks its Thumb0x349341 Load symbol matched, with size12
bytes, and config/matches/sdk-startup-animobject.json includes it. Miami's
eight-byte implementation therefore needs fresh compiler/link proof;
this is semantic source reuse rather than a claimed exact-byte transfer.

## Actual Miami evidence

Pinned input SHA-256:
ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21.
Ghidra MCP at port8084 retrieved function boundaries, disassembly,
decompilation, memory, complete callers/callees, incoming references and
outgoing references at every instruction for Load, Unload and both
constructors before writing source. Raw local evidence:
build/animobject-load-mcp-context.json. Ghidra addresses are retail+0x10000.

`_ZN10AnimObject4LoadEv` is Thumb0x363019, eight bytes:

```text
retail363018 / Ghidra373018: 10 b5       push {r4,lr}
retail36301a / Ghidra37301a: ff f7 f9 ff bl Unload at retail363010
retail36301e / Ghidra37301e: 10 bd       pop {r4,pc}
```

Complete eight-byte SHA-256:
f9261f44e5b017bd90e9a13f89d6094219e3467a437009c854e3c910cda7479f.
The only outgoing code reference is the direct unconditional call at+2
to `_ZN10AnimObject6UnloadEv`, Thumb symbol0x363011. There are no literal
pools, data/global/string references, jump tables, conditional paths or
indirect calls. The stack save is eight bytes. r0 carries the original this
pointer unchanged into Unload. Ghidra reports no direct callers of Load;
the sole incoming reference is its exported entry point. This is static
reference evidence, not proof of absence of dynamic callers.

The full six-byte Unload body was separately read, including its return:

```text
retail363010 / Ghidra373010: 00 23 movs r3,#0
retail363012 / Ghidra373012: 83 62 str r3,[r0,#40]
retail363014 / Ghidra373014: 70 47 bx lr
```

Its complete SHA-256 is
4838ad01aae399d5341eaa9746a79908c386f075bddc1666d6b8efae1b5e90a9.
It clears the sprite pointer word at this+40 without changing r0, making
this an observable register value on return; that fact does not establish
an original C++ return type. Other observed callers are destructor variants
at retail0x363098 and0x3630b8. Unload has no callees. Only Load is proposed
for new credit; Unload is an already verified external dependency.

Both 44-byte constructor symbols at Thumb0x363041/0x36306d were read in
full, including padding/literals omitted from Ghidra's34-byte body model.
They zero this+40, establish the primary vptr at0, call Reset at0x363020,
and store float0.5 at this+36. These observations agree with the existing
Miami AnimObject.cpp partial view. This target itself reads no fields and
needs no new layout inference.

## Partial-class and return limitations

The isolated source copies the existing Miami partial storage declaration
field for field, including its existing method declarations, adding only
Load's declaration and out-of-line body. It declares Unload externally and
does not define it in this translation unit. This intentionally leaves an
ordinary compiler call relocation for the coordinator's binding verifier;
there is no absolute address cast, inline assembly, byte array or manual
instruction patch.

The partial class uses an explicit vtable word instead of reconstructing
unknown virtual declarations. It must not be treated as a complete engine
header, used for allocation or treated as a validated virtual hierarchy.
The added declaration means the separate partial definitions are not
token-identical across units, so combining them into one C++ program would
raise an ODR issue. These are independent verification translation units.
A future runnable integration requires one reviewed shared declaration;
this proving target does not resolve that work by inventing layout.

The non-template Itanium symbol names encode neither Load's nor Unload's
return type. The instruction bodies do not consume or explicitly establish
a new result. Ghidra's void reconstruction and WCH's void declarations
support the chosen readable source, but original return declarations
remain uncertain. Both functions preserve the incoming this value in r0;
one must not infer a pointer-return declaration solely from that behavior.

## Worker handoff requirements (historical)

The proposed opt-in verifier should allow only the observed Thumb call
relocation at Load+2, bound to the exact external Thumb symbol0x363011;
require no other relocations or undefined dependencies; verify the
remaining object bytes and relocation metadata; and link Load at0x363018
to reproduce all eight retail bytes including the branch encoding. The
expected compiler relocation kind is R_ARM_THM_CALL, subject to actual
GCC4.4.0 object inspection. This is not a claimed observation from an
unrun compiler. Reject unintended BLX/ARM-state bindings or inserted veneers.

The coordinator owns schema/tool changes and compiler scheduling. This
worker ran zero compiler iterations and changed no build configurations.
Match credit remains zero until actual object and exact linked-byte
verification pass, with recorded compiler flags, hashes and objdiff proof.

## Coordinator verification

The first GCC 4.4.0 candidate produced an eight-byte Thumb function with
one REL R_ARM_THM_CALL at offset2. Its unresolved call bytes are
ff f7 fe ff, the canonical -4 addend. The default relocation-free verifier
correctly rejects this object. The new animobject-load unit pins Unload's
Thumb address, six-byte extent and complete retail SHA-256; record checks
that dependency independently against the pinned image.

The linker binding consists only of an absolute typed Thumb symbol and
contains no allocated bytes. The verifier rejects dependency preemption,
undeclared or unsupported relocations, malformed BL instructions and
noncanonical addends. GNU ld resolves the real compiler object at the
retail address without rewriting its output. The complete linked body is
10 b5 ff f7 f9 ff 10 bd, matching all eight expected bytes.

```text
OK _ZN10AnimObject4LoadEv: 8 bytes at 0x363019 (object relocations validated; linked bytes exact)
```

Objdiff 3.8.1 compares the linked .elf with the retail reference slice and
reports100 percent. The machine-readable database explicitly records
object_verified=false, object_relocations_validated=true and
linked_verified=true; it does not claim unresolved-object byte equality.
Unload receives no additional code/data/function credit. Confirmed direct-call
behavior was synchronized back to Ghidra through MCP.

The final full retail record verified all62 configured game functions,582bytes.
Synthetic regression fixtures independently check resolved call destination,
wrong placements/hashes, compiled-definition collisions and rejected
relocations. ARM/PLT calls, GOT and relocated data remain unsupported.
