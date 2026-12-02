# FSelect and PlayPolicy_Onetime

Worker result: FSelect22bytes passes strict ARM-PLT binding validation and
exact linked-byte comparison. PlayPolicy_Onetime4bytes matches both the
unmodified object and linked image. One ordinary readable source candidate
with the existing base flags succeeded, without host fork diagnostics.
Coordinator integration/reproduction remains separate; no shared tool,
header, configuration or progress file was edited.

Sources: src/game/core/FSelect.cpp and
src/game/audio/PlayPolicyOnetime.cpp. Bodies are adapted from
gangstar-wch-decomp69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/characters/AnimObject.cpp. MIT notice is retained in
src/game/rendering/WCH-LICENSE.txt. WCH catalogue marks FSelect at
Thumb0x349315,32bytes and PlayPolicy_Onetime at Thumb0x349335,4bytes
matched; Miami was independently checked. Core/audio source locations
follow Miami's current symbol attribution despite both functions' original
AnimObject.cpp source marker. Whole-file/class credit is not claimed.

## Actual MCP evidence and register behavior

Before source edits, actual MCP requests on port8084 retrieved both targets'
boundaries, instructions, full memory, decompilation, callers/callees,
incoming references and every instruction's outgoing references. Related
context also retrieved the12byte __aeabi_fcmpge ARM PLT entry and the
complete140byte AnimObject::UpdateFrame(float) caller. Local evidence is
build/animobject-fselect-mcp-context.json and
build/animobject-fselect-related-mcp.json. Ghidra addresses add0x10000 to
retail addresses. Pinned image SHA-256:
ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21.

FSelect's Thumb symbol is0x362ff5, body0x362ff4..0x363009. Actual instruction
flow, independently of Ghidra floating-register pseudocode:

1. Save r4/r5/r6/lr (16bytes). Copy the incoming second argument r1 to r4
   and third argument r2 to r5. Incoming first argument remains in r0.
2. Set r1 to zero bits and BLX the ARM PLT at0x27e97c, __aeabi_fcmpge.
3. Test the integer helper result in r0. Nonzero preserves the original
   second argument in r4; zero replaces r4 with the third argument in r5.
4. Copy the selected32bit payload to r0 and restore registers/return.

This establishes the base soft-float interface: first/second/third floats
arrive in r0/r1/r2 and the selected float result returns in r0. Payloads
are moved bit-for-bit, not converted or arithmetically combined. The only
callee is __aeabi_fcmpge; no direct callers were found by MCP. Its sole
incoming reference is its exported entry, which does not prove absence
of dynamic callers. It has no field accesses, literal pool, strings,
global data reads, indirect calls or jump tables.

The ARM PLT has bytes `03 c6 8f e2 f5 ca 8c e2 f0 f3 bc e5`, size12,
SHA-25691b84075d5678095093b9396aa3d29a1db9133604032568f37762150bdd259b3.
Its decoded GOT slot is0x673d74. The main validator independently proves
that slot's dynamic import identity is __aeabi_fcmpge and binds only this
reviewed ARM entry. The PLT is a dispatch stub, not the helper's arithmetic
implementation; no linked runtime implementation was reconstructed here.

The [Arm runtime ABI comparison table](https://github.com/ARM-software/abi-aa/blob/main/rtabi32/rtabi32.rst#standard-abi-helper-functions)
defines __aeabi_fcmpge(float,float) as an ordered greater-or-equal predicate
returning1/0, using base calling conventions. Thus, assuming the resolved
runtime follows its named ABI, value>=0 selects the second argument;
negative or unordered/NaN value selects the third. Both signed zeros select
the second, as does positive infinity; negative infinity selects the third.
Selection preserves payload NaN/sign bits. This is conditional ABI semantic
interpretation plus exact static code evidence, not a runtime NaN test or
proof of exception/NaN-payload handling by the dynamically loaded helper.
Signaling-NaN exception behavior and runtime overrides remain unverified.
In particular replacing the predicate with !(value<0) would incorrectly
select the second argument for unordered comparisons.

PlayPolicy_Onetime's Thumb symbol is0x36300d. Its complete bytes are
`10 1c 70 47`: r0=r2, BX LR. It returns the third32bit float payload
unchanged; the first two arguments are unused. It has no stack/calls,
arithmetic, data references, literals, strings or conditional paths.
Its one observed caller is AnimObject::UpdateFrame at retail0x3632d8:
r0 is zero, r1 is duration converted to float, and r2 holds the computed
next frame; the returned r0 is then stored at frame offset20. This is
direct argument/result evidence, avoiding guessed soft-float pseudocode.
The source parameter name end is inherited from WCH and does not imply
that every Miami caller passes an animation endpoint as its third argument.

The target names encode three float arguments; ordinary return types are
not encoded. Float return is supported by WCH declarations and the observed
float use of r0 in UpdateFrame, while original declaration spelling remains
unproved. Neither function needs a partial class layout or shared header.

## Build and exact comparison

Ignored harness build/verify_animobject_fselect.py imports current main
tools modules, redirects ROOT/output to this worktree, verifies pinned
retail imports and configures only these two assigned units. Proposed
configuration: build/animobject-fselect-proof/proposed-units.json. Flags:

```text
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
```

```text
OK _Z7FSelectfff: 22 bytes at 0x362ff5
   (object relocations validated; linked bytes exact)
OK _Z18PlayPolicy_Onetimefff: 4 bytes at 0x36300d (compiled and linked)
```

FSelect's sole object relocation is REL R_ARM_THM_CALL(type10) at+8 to
undefined __aeabi_fcmpge, canonical addend-4 bytes `ff f7 fe ff`. Ordinary
GNU linking resolves it to the correctly typed ARM PLT and emits the exact
retail BLX bytes `1b f7 be ec`. No dependency implementation or veneer was
substituted, and no object instructions were patched. The exact22byte
linked body is
`70b50c1c0021151c1bf7beec002800d12c1c201c70bd`.
PlayPolicy's object has no relocations and is already identical to retail.

Artifacts under build/animobject-fselect-proof/base:

| Artifact | SHA-256 |
|---|---|
| fselect.o whole file | de579b98e77ec84dd64cd54a0f141a1e21cf8f927cd5a26ab7e38bcb2aa08c16 |
| FSelect raw object body | 8c15ea54a5d79033a22223809e42771c5254b3a83fbda97f51af46de4905747b |
| fselect.elf whole file | 9146297b1416a53a56cbb71f44bf0673e7c913d45646bd83e3f71c373a6e6b09 |
| FSelect linked=retail body | f06cc472eff3968dd8cf8047a4339211b1810f168b50b51fee833e5ac9477769 |
| play-policy-onetime.o whole file | 81033d0a3584711ff69ef40b95545538b5f7b2f6be86110d1c4a3b40886626a9 |
| play-policy-onetime.elf whole file | 13b20fb8b94bffb502ea3dc577d71692539099e0d87471536e435a7e2ea6fe5f |
| PlayPolicy object=linked=retail body | 6747de38058f554b980a7b8eea15f8af35c426591c3061e236cb257e32c409cb |

Raw versus linked Objdiff CLI3.8.1 results are retained in
build/animobject-fselect-proof/objdiff-report.json: FSelect raw object94.0%,
linked100.0%; PlayPolicy raw object100.0%, linked100.0%. A raw object's unresolved
call bytes must not be presented as exact retail equality: strict relocation
validation and complete linked-byte equality supply that proof. The two
PlayPolicy comparisons have identical bytes. Only these26body bytes may
receive new credit, without runtime-library, PLT or complete-unit credit.
No Ghidra database writes, shared edits or extra research targets were
performed. Compiler gate was released to worker1 and coordinator immediately
after the first clean successful verification.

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
