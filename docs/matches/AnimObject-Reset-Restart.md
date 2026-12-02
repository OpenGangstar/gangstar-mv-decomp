# AnimObject::Reset and Restart

Worker verification: Reset32bytes and Restart6bytes match the pinned Miami
retail image in both unmodified GCC4.4.0 object and linked output. Objdiff
CLI3.8.1 reports100.0% for each. Coordinator integration/reproduction remains
separate; no tracked configuration or progress files were changed here.

Source: src/game/characters/AnimObjectReset.cpp. Readable bodies and field
names are adapted from gangstar-wch-decomp
69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/characters/AnimObject.cpp and AnimObject.h. MIT notice remains in
src/game/rendering/WCH-LICENSE.txt. WCH catalogue marks Reset at
Thumb0x34934d,40bytes and Restart at Thumb0x3493cd,12bytes matched.
Miami's smaller sizes were independently verified; reference status alone
does not establish a Miami match or original proprietary source provenance.

## Actual MCP context

Before source changes, Ghidra MCP on port8084 retrieved both targets and
both constructor contexts, including metadata, instructions, decompilation,
complete symbol memory, calls, incoming references and every instruction's
outgoing references. Local raw output:
build/animobject-reset-mcp-context.json. The pinned binary SHA-256 is
ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21.
Ghidra addresses add0x10000 to the following retail addresses.

Reset is Thumb symbol0x363021, body0x363020..0x36303f. It stores:

| Offset | Proposed field | Stored value and observed width |
|---:|---|---|
| 4/8/12 | x/y/z | zero words, proposed float0.0 |
| 16 | animation | signed word-1 |
| 20 | frame | zero word, proposed float0.0 |
| 24 | frameLimit | zero word |
| 28 | speed | word0x3f800000, float1.0 |
| 32 | unknown32 | zero byte |

It has no calls, branches, stack use, literals, strings, global accesses,
jump tables or indirect dependencies. The two incoming calls are the
constructor variants at retail0x363040 and0x36306c. Reset leaves offset0,
the frameStep word36 and sprite word40 untouched.

Restart is Thumb symbol0x3630e5, complete6byte body
`00 23 43 61 70 47`: zero word20 and BX LR. It has no callees or other
dependencies. Its two incoming calls are SetAnim(int) at retail0x3630fe
and MissionObjective::setMessage at0x2bb50e. Caller lists fit one returned
page, with no remaining pagination. This is static reference evidence;
dynamic call coverage is unproved.

Both44byte constructor symbols at0x363041 and0x36306d were read in full,
including their trailing alignment/literals outside Ghidra's34byte body
model. They establish the vtable word0, zero sprite40, call Reset and store
float0.5 at frameStep36. Current Miami AnimObject.cpp field setters and
prior SetAnim research support the same partial storage view. Word accesses
require four-byte object alignment; Thumb instructions require two-byte
code alignment. These targets do not depend on vtable contents.

## Declaration limits

The candidate copies the existing Miami partial storage declaration and
adds Reset/Restart method declarations. It models an explicit vtable word
instead of inventing virtual slots. Reference float/int/bool names are
consistent with the observed stores and constructor constants; zero stores
alone cannot prove all original field types. No allocation, whole class,
inheritance or runnable virtual interface is claimed.

Separate existing verification units have different method declaration
lists, so combining their partial classes as a complete C++ program would
raise an ODR issue. Future runnable integration needs one reviewed shared
declaration. The present functions are independently compiled verification
units. Their non-template mangled names do not encode return types; void
follows reference declarations and observed unused results, while original
return declarations remain uncertain. Neither function changes r0 merely
to establish a result.

## Reproduction and results

Ignored scoped harness: build/verify_animobject_reset.py. It imports the
current main project's tools modules, redirects source ROOT and all output
to this worktree and configures only the two assigned symbols. Proposed
unit configuration is build/animobject-reset-proof/proposed-unit.json;
records are in that directory's records.json. No shared tool/header/config
was changed. Both targets are relocation-free; no external binding option
is needed.

The first candidate transferred the ordinary WCH bodies unchanged:
Reset assigns coordinates0, animation-1, frame0, frameLimit0, speed1,
unknown32=false; Restart assigns frame0. GCC scheduling produced the exact
retail store order. Flags:

```text
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
```

```text
OK _ZN10AnimObject5ResetEv: 32 bytes at 0x363021 (compiled and linked)
OK _ZN10AnimObject7RestartEv: 6 bytes at 0x3630e5 (compiled and linked)
```

Initial execution emitted a transient Cygwin child-fork heap diagnostic
but recovered and exited0 with exact comparison. The worker removed its
own object/ELF outputs and rebuilt them from scratch to exclude stale
artifact reuse. That run also emitted a recovered child-fork diagnostic,
exited0 and reproduced both exact results. These are host-environment
diagnostics, not source mismatches. Only one source/flags candidate was
needed; no instructions or output bytes were patched.

Artifacts under build/animobject-reset-proof/base:

| Artifact | SHA-256 |
|---|---|
| animobject-reset.o, whole file | 65c7ed7c95323cb2b2ae9130f00ea31d42a02d10b9234d2e25f2a97fe3489c9c |
| animobject-reset.elf, whole file | 2c680359585f5f0289c5c831b1f64bf3698a900c175eebe322ff9e9146a251cf |
| Reset32bytes, object=linked=retail | 8a372c52f073733715ab6b9e3afea421bdbcb9d75cdd1b5b2def5b199d4f574c |
| Restart6bytes, object=linked=retail | 9f2059381aad8cd4023e418cf6dc10f255adb636d6e00921c6d0fda3e7443f3d |

Objdiff report: build/animobject-reset-proof/objdiff-report.json. Both
functions report100.0%, consistent with exact unmodified object and linked
hash comparisons. This contributes at most two function bodies/38bytes,
without complete-class, vtable, constructor or data credit. No Ghidra
database writes were performed. Compiler gate was released immediately
after verification; no further compiler launches followed.

## Coordinator reproduction

The coordinator independently retrieved target context through MCP and
rebuilt all configured units against the pinned retail image. The full
record verifies66 game functions,832bytes, preserving prior matches.
Objdiff3.8.1 reports100percent for each configured comparison; call-bearing
units compare their linked images with retail slices and do not claim
unresolved-object byte equality. All56 repository tests passed with ARM
fixtures required, including true BLX destination and rejected wrong-mode,
PLT identity, opcode, import and overlapping-relocation cases.
Confirmed observations were synchronized back through Ghidra MCP, with
partial-layout and original-source-type uncertainty preserved. Helpers,
PLT bindings, GOT slots, data and full-unit completion earn no new credit.

The cross-game fingerprint report retains an ambiguous conflict: the Miami
six-byte Restart body equals WCH Revive::finishCashLostAnims byte-for-byte,
while the named WCH Restart counterpart is12bytes. Actual transferred source
is the named AnimObject::Restart body. The database records that provenance
explicitly and retains both comparison candidates without asserting identity.
