# AnimObject::SetAnim overloads

Status: both overloads independently verified by the coordinator with validated
object relocations and exact linked retail bytes. SetAnim(int) contributes
40 bytes and SetAnim(int,int) contributes14. Trailing compiler section
padding is outside the selected symbol and earns zero credit.

## Reference and source

Sources are src/game/characters/AnimObjectSetAnim.cpp for SetAnim(int) and
src/game/characters/AnimObjectSetAnimLimit.cpp for SetAnim(int,int).
Their readable bodies are adapted from gangstar-wch-decomp
69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/characters/AnimObject.cpp. Reference declarations are in its
AnimObject.h. MIT notice remains in src/game/rendering/WCH-LICENSE.txt.

WCH's catalogue marks SetAnim(int) at Thumb0x3493d9,40bytes and
SetAnim(int,int) at Thumb0x349401,18bytes matched. Miami's corresponding
sizes are40 and14bytes, so reuse requires independent compiler/link proof.
The full observed Miami bodies agree with the reference control flow.

Each source copies the current Miami AnimObject.cpp partial storage view,
adding method declarations needed by these candidates. No dependency body
is defined alongside an external binding. The overloads deliberately use
separate translation units: the first declares ChangeAnim/Restart external;
the second declares SetAnim(int) external. This fits the current verifier's
undefined-callee requirement without changing preemption rules or asking
the linker to replace a compiled definition.

Both new units have identical partial class definitions. Their definitions
still differ from other existing isolated units' declaration lists, which
would raise an ODR issue if combined as a complete C++ program. They are
independent verification units, not a validated allocation/virtual API.
Runnable integration needs one reviewed shared class header. No inherited
layout or virtual slots are invented here.

## Actual Miami MCP evidence

Pinned input SHA-256:
ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21.
Actual MCP on port8084 retrieved boundaries, instructions, memory,
decompiler guidance, complete incoming references/callers/callees and
every instruction's outgoing references before source changes. Local raw
output is build/animobject-setanim-mcp-context.json. Ghidra addresses add
0x10000 to retail addresses.

| Symbol | Retail Thumb | Bytes | Complete SHA-256 |
|---|---|---:|---|
| _ZN10AnimObject7SetAnimEi | 0x3630ed | 40 | 22a620f73e9b54a634c51e4b44971afb488a109eacdd561d5d8d79840c9c6a29 |
| _ZN10AnimObject7SetAnimEii | 0x363115 | 14 | 877cd139b00e079cca0b2e64b018551ed5a55d0e290e84baea8b9591bd500106 |
| _ZN10AnimObject7RestartEv | 0x3630e5 | 6 | 9f2059381aad8cd4023e418cf6dc10f255adb636d6e00921c6d0fda3e7443f3d |
| _ZN10AnimObject10ChangeAnimEi | 0x3630e1 | 4 | f8c6e29e3acfe603450f5c6ed8b77f724f0b225a01d209f10a3360b2f7cfb852 |

SetAnim(int) compares the signed id in r1 with animation at this+16.
When they differ, or when the same id is negative, it calls ChangeAnim(id)
at retail0x3630f8 and Restart() at0x3630fe, then writes0x00ffffff to
this+24. The equal/nonnegative path returns without calls or stores.
It saves r4/lr on an eight-byte stack and retains this in r4. Its literal
pool includes0x00ffffff at0x363110 and an alignment NOP at0x36310e; all
40bytes must be covered by final verification. Other outgoing references
are only local conditional/unconditional branches and that literal read.

The WCH expression is `id != animation || id + 1 <= 0`; the final candidate
uses an equality-first early return: `if (id == animation) { if (id >= 0)
return; }`, followed by the ordinary ChangeAnim/Restart calls and limit
store. This preserves the observed branch order and signed comparison.
The retail signed branch is equivalent to `id != animation || id < 0`
for defined executions of the original expression. `id+1` can overflow
at INT_MAX, so this expression's source-level overflow behavior is not
proved by the disassembly. The candidate avoids that overflow and follows
the observed signed comparison for all int inputs. GCC optimization and
flags must still be established by actual output.

SetAnim(int,int) saves r4/r5/r6/lr (16bytes), preserves this in r4 and
limit in r5, calls SetAnim(int) at retail0x36311a, then stores the saved
limit at this+24 and returns. That store is unconditional even if the
inner call takes its no-op path. It has no literals, global accesses,
strings, indirect calls or jump tables. Its sole callee is SetAnim(int).

ChangeAnim's complete4bytes `01 61 70 47` store r1 at this+16 and return.
Restart's complete6bytes `00 23 43 61 70 47` store zero at this+20 and
return, including the final BX LR. These align with the existing Miami
partial view's animation16, float frame20 and frameLimit24. Both target
functions require four-byte object word alignment and two-byte code
alignment. Field types/names beyond reference declarations and observed
accesses remain provisional. Integer argument types are encoded in the
symbols; original return types are not. The chosen void declarations
follow the reference and observed unused return values, not a proof of
original return types.

MCP reports33 incoming call sites for SetAnim(int),9 for SetAnim(int,int),
2 for Restart and1 for ChangeAnim, with no remaining pagination. Callers
include UI/HUD constructors and updates, script routines, and the overload
itself. The complete lists are retained in raw evidence. No dynamic
caller coverage is claimed. Prior Load research retrieved both44-byte
constructor symbols at0x363041/0x36306d; current Miami field-setter evidence
also supports this storage view. These targets need no further field
inference or global/vtable dependencies.

## Required verification

Use the coordinator's strict opt-in external_functions schema and actual
GCC4.4.0 objects. For the first unit bind only ChangeAnim to0x3630e1/4bytes
and Restart to0x3630e5/6bytes using the full hashes above. Expected call
relocations are R_ARM_THM_CALL at function+12 and+18. For the second unit
bind only SetAnim(int) to0x3630ed/40bytes; expected call relocation is at+6.
These relocation expectations come from the retail call positions;
actual compiler metadata was subsequently inspected as recorded below.

Require undefined callees, complete function sections, supported REL Thumb
BL metadata and no unrelated relocation. Then link at0x3630ec and0x363114
respectively, independently compare all40/14bytes including pool/padding,
and verify no unintended veneer or ARM-state branch appears. Do not count
dependencies again. Max six evidence-driven candidate iterations apply;
unsupported internal defined-callee behavior is not a reason to weaken
the validator. Preserve a documented near match if the bounded attempt
cannot pass.

## Worker verification results

The coordinator released the compiler gate after the synthetic-fixture
worker. The worker then imported the current main tools/build.py and
tools/thumb_calls.py through an ignored harness,
build/verify_setanim_root.py, redirecting ROOT and every output into this
worktree. The stale worktree verifier was not used or changed. Pinned
retail dependency hashes were reread by the current strict validator.

GCC4.4.0 flags for the successful single-int unit:

```text
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
-fno-toplevel-reorder -fno-strict-aliasing -mthumb-interwork -mtune=xscale
-mfloat-abi=softfp -finline-limit=70 -fno-short-enums
```

The last seven flags follow the WCH matching unit's established settings;
this successful bounded experiment proves their combined output for this
candidate, without establishing that each flag is necessary.

```text
OK _ZN10AnimObject7SetAnimEi: 40 bytes at 0x3630ed
   (object relocations validated; linked bytes exact)
```

The complete40byte input section contains only the selected function.
Actual object REL relocations are R_ARM_THM_CALL(type10) at+12/+18 to
the undefined global ChangeAnim/Restart symbols. Both calls contain the
canonical encoded addend-4 (`ff f7 fe ff`). The linker resolves the
reviewed absolute Thumb bindings; final comparison includes every code,
padding and literal-pool byte, with no unresolved selected text relocation.

Artifacts under build/setanim-proof/base:

| Artifact | SHA-256 |
|---|---|
| animobject-setanim.o (whole file) | daae47c1f4fa8bb6e2b6c2777fe6f93b27eda0c639fa70fb035dd6f2c443d74b |
| object function bytes | 68a5b4f18b71c8479b247cd7af2fa8720dbe513459e874ec800fdedef4fd71d0 |
| animobject-setanim.elf (whole file) | b23de3ed931ca60913365e117bf85a511df28bb89d2c99c2ea580077d4976daf |
| linked function bytes | 22a620f73e9b54a634c51e4b44971afb488a109eacdd561d5d8d79840c9c6a29 |

Objdiff CLI3.8.1 reports100.0% for both single-int object and linked
comparisons in build/setanim-proof/objdiff-report.json. The exact linked
hash, not the relocation-normalizing percentage, proves retail equality.

Bounded candidate history:

1. Combined condition with explicit id<0, base flags:36bytes; GCC moved the
   negative-id test before the animation load, changing retail control flow.
2. Original WCH id+1<=0, base flags: same36byte output. The attempt emitted
   Cygwin fork/heap errors, so its diagnostic output is not independent clean
   compiler proof and was not accepted as a successful verification.
3. WCH expression plus -fno-guess-branch-probability:40bytes but linked first
   difference at+2; negative-id branch remains first. Also emitted transient
   Cygwin fork errors and was rejected.
4. Equality-first early return plus WCH-style flags above: clean terminal
   success, canonical object calls, exact linked40bytes. Stop after success.

## Initial worker section-padding limitation

The two-int candidate's original source was tested with base flags,
with -falign-functions=2, and with the WCH-style flag additions. Its
14byte symbol has the expected body and one canonical undefined Thumb
call at+6, but its allocated input section is16bytes: GCC appends the
two-byte `c0 46` Thumb NOP outside the symbol. Each run is rejected by
the strict complete-section rule. This differs from a literal pool or
padding already included in a symbol. No validator rule was weakened,
no object bytes were patched, and no linked exact-match claim is made.
Its object-only objdiff percentage is100.0%, which supplies no credit.
Current whole object SHA-256 is
63dc76244e0d8abcaece16122e6264067200c75602888c119b9ac98579741c4f;
14byte symbol SHA-256 is
63fbd5e34c865c7e000657160ebe9b270cbf27c8bce08b718d7d8b282436aa32.

The unsupported two-int candidate is retained as readable source and
documented near-match evidence. Next work requires a separately reviewed
solution for compiler section padding while preserving strict binding
validation. No more compiler launches followed gate release.

## Coordinator reproduction and resolved padding limitation

The coordinator reviewed the full MCP context and independently rebuilt both
ordinary C++ sources against the pinned retail image. A separately reviewed
verifier adjustment accepts a positive-sized Thumb symbol starting at section
offset0 within its allocated section. It rejects any conflicting sized
function/object definition in that section and every effective relocation
outside the selected symbol. Identical-extent aliases are permitted.
The linker retains its normal section-overlap checks.

This preserves the complete14-byte function proof without trimming compiler
output or claiming its trailing2-byte NOP as matched. A synthetic ordinary
C caller independently exercises the same compiler-padding case and checks
the resolved Thumb destination, wrong addresses, wrong hashes and rejected
relocations. The original complete-section restriction was an unnecessary
limitation of the initial implementation, not a retail mismatch.

```text
OK _ZN10AnimObject7SetAnimEi: 40 bytes at 0x3630ed (object relocations validated; linked bytes exact)
OK _ZN10AnimObject7SetAnimEii: 14 bytes at 0x363115 (object relocations validated; linked bytes exact)
```

Objdiff3.8.1 compares each linked image with its complete retail slice and
reports100 percent. Raw unresolved object calls are not claimed byte-exact.
ChangeAnim, Restart and SetAnim(int) dependencies receive no duplicate credit.
The final retail record checks all62 game functions,582bytes. Confirmed
behavior was synchronized back into Ghidra through MCP with type/hierarchy
uncertainties preserved. No data or complete-unit credit is added.
