# AnimObject::Draw research candidate

Status: independently validated object relocations and exact84byte linked
retail body with GCC4.4.0; coordinator integration/review pending.

## Provenance

The readable body and call declarations are adapted from WCH revision
69988911f45f44aa0abe5305ed57be7161e1d984, src/game/characters/AnimObject.cpp,
AnimObject.h and src/game/core/ASprite.h. The MIT notice is retained in
src/game/rendering/WCH-LICENSE.txt. The storage view follows the current
Miami src/game/characters/AnimObject.cpp. Candidate source is isolated in
src/game/characters/AnimObjectDraw.cpp; no shared header/configuration is changed.
WCH config/functions.tsv marks Draw at Thumb0x34950d,84bytes, matched;
docs/matches/animobject-lifecycle.md records its exact result. Its aggregate
config/matches/sdk-startup-animobject.json uses GCC4.2.1, -O2 -fpic,
-mtune=xscale, -mthumb-interwork and softfp. These provide a reference,
not proof that Miami needs the same compiler/settings: Miami verification
uses the configured GCC4.4.0 and independently established unit flags.

## Actual Miami evidence

Actual Ghidra MCP endpoint port8084 supplied the complete function metadata,
all37 instructions, the full84byte memory extent, incoming references,
callers/callees, and outgoing references from every instruction before source.
Raw local evidence is build/anim-draw-mcp.json. Related constructor, Reset,
GetCurrentBoundingRect, Update and ASprite methods were independently retrieved
in build/anim-draw-related.json. ELF evidence is build/anim-draw-elf.json.
Ghidra addresses are retail even addresses plus0x10000. No Ghidra changes made.

Target _ZN10AnimObject4DrawEv is Thumb0x363201,84bytes, SHA-256
e497b14a6df7f7473bd74257d5a53257d4486a4d8dc3416c3192c974ee9c544e.
Its complete retail span is0x363200..0x363253. It contains no literal pool,
strings, global data reads, indirect calls or jump tables. Instructions cover
all84bytes. Nine callsites come from ScriptManager::draw/drawCinematicBars,
GSFailure::draw2d, AnimatedButton::draw2d, Message::draw2d, Radio::draw2d,
WantedMeter::draw2d and two calls within WeaponSelector::draw2d.

Draw saves r4-r7/lr, preserves r8 on the stack and reserves two outgoing
argument words. It reads sprite at this+40 and skips everything when null.
It reads signed animation at this+16 and skips when negative. Otherwise it
converts frame at+20 to int, obtains an animation frame, then converts x at+4
and y at+8 to int in that order. It reloads sprite and animation after the
calls, then paints with r0=sprite,r1=animation,r2=animationFrame,r3=px,
stack[0]=py and stack[4]=0. This supports ordinary external method calls
and compiler-generated soft-float casts, without function-pointer casts.

## Layout and ABI limits

Miami Reset clears words+4,+8,+12,+20,+24; sets+16=-1,+28=1.0f and byte+32=0.
The constructor writes sprite+40=0, installs a vtable address point and writes
frameStep+36=0.5f. These support the reference field widths and offsets.
The retail _ZTV10AnimObject is12bytes at0x651198, with two zero words and
the Thumb Update entry0x363329 at+8. That last word has R_ARM_RELATIVE at
0x6511a0. Draw is a direct nonvirtual method. The MCP server provides no
datatype/structure introspection tool; no complete recovered struct is claimed.
The explicit vtable word preserves the existing partial storage view and
does not claim a complete virtual API, destructor behavior or allocation size.

ASprite::GetAFrame(int,int) reads data at this+4, animation records of12bytes
with signed short frame count/first frame, and nine-byte animation frame
records containing an unsigned16bit duration. It returns an int frame index.
PaintAFrame is const-qualified in the real mangled symbol; it forwards the
selected frame and transformed flags to PaintFrame. Its six ABI arguments
agree with Draw. The ASprite declaration is a call interface only and has
no instantiated storage. These isolated class views differ from other units;
a runnable combined C++ program needs reviewed common headers to resolve ODR.
Soft-float casts follow __aeabi_f2iz; NaN/out-of-range C++ cast behavior is
not established beyond the observed helper call.

## Exact dependency identity

| Dependency | Retail address | Evidence |
|---|---|---|
| _ZN7ASprite9GetAFrameEii | Thumb0x36392d |114bytes; SHA-25668bb719d3672cef7849ae56fdb08bd8064cd75d07680eed7aafce92624531d13 |
| _ZNK7ASprite11PaintAFrameEiiiii | Thumb0x364825 |76bytes; SHA-25683f2e4d6c07bb777db17fc459ded806469624a4b14750bcad768770bf585130b |
| __aeabi_f2iz | ARM PLT0x27e994 |12byte PLT and true dynamic import below |

The three conversion BLX callsites are retail0x363218,0x36322a,0x363232.
The GetAFrame BL is at0x363222 and PaintAFrame BL at0x363248.
The ELF .dynsym __aeabi_f2iz entry11399 is undefined GLOBAL FUNC;
.rel.plt has R_ARM_JUMP_SLOT(type22), symbol index11399, GOT0x673d7c.
The PLT bytes at0x27e994 are03c68fe2f5ca8ce2e0f3bce5. Their ARM instructions
compute ip=(PC+8)+0x300000+0xf5000, then load PC at[ip+0x3e0] with writeback:
0x27e994+8+0x300000+0xf5000+0x3e0=0x673d7c. That GOT file word is0x27e3c8,
the initial PLT resolver address. Identity is therefore pinned by the true
ELF import/relocation, not Ghidra's external placeholder.

## Verification requirements

Use GCC4.4.0 ARMv5TE Thumb PIC with function/data sections, initially following
the Miami AnimObject unit flags and WCH Draw settings. Ordinary source should
produce five R_ARM_THM_CALL relocations: three to __aeabi_f2iz and one each to
the two ASprite methods. The linker must resolve the import binding to the
even ARM PLT address and generate the observed BLX instructions; the methods
require odd Thumb bindings. Typed absolute binding objects must contain no
allocated code, and no dependency definitions may be silently replaced.

Main tooling is being extended for ARM PLT bindings. A complete result needs
the import PLT bytes/hash, GOT address and JUMP_SLOT symbol identity pinned,
validated original object relocations/opcodes/addends, exact84byte linked body
at0x363201, independent objdiff and coordinator review. Do not claim an exact
raw object-byte match: unresolved call bytes necessarily differ before link.
No assembly replacement, output byte patch or retail dependency body is used.

## Completed isolated verification

Two bounded candidates were compiled. Baseline -O2 emitted84bytes but moved
sprite/animation reloads ahead of coordinate conversions; first difference
was+0x26. Adding -mtune=xscale selected the observed scheduling and produced
the complete exact body without source changes. Final flags:

```
-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale
```

The ignored local harness build/anim-draw-verify.py imports live main tools
via PYTHONPATH, patches only in-process ROOT/CONFIG, and calls retail_records,
verify(retail=elf) and prepare_targets. The scoped unit configuration is
build/anim-draw/config.json and evidence is build/anim-draw/evidence.json.
The original object has exactly five R_ARM_THM_CALL REL relocations at
offsets0x18,0x22,0x2a,0x32,0x48, all canonical f7ff/fffe Thumb BL addends.
Their identities and destination modes are validated before linking. Generated
typed absolute bindings contain no allocated bytes. No helper body is compiled.

```
OK _ZN10AnimObject4DrawEv: 84 bytes at 0x363201 (object relocations validated; linked bytes exact)
object SHA-256 745fb55f3d132eb40ade7afee4a1252ec6719d808d0be0cbcd01450e5b828398
linked SHA-256 e497b14a6df7f7473bd74257d5a53257d4486a4d8dc3416c3192c974ee9c544e
```

Complete unlinked compiler symbol bytes:

```
f0b5474680b4856a82b0041c002d1dd00669002e1adb4069fff7feff311c021c281cfff7feff071c6068fff7feff8046a068fff7feffa66a2569002300900193301c291c3a1c4346fff7feff02b004bc9046f0bd
```

Complete exact linked compiler symbol bytes:

```
f0b5474680b4856a82b0041c002d1dd00669002e1adb40691bf7bceb311c021c281c00f083fb071c60681bf7b4eb8046a0681bf7b0eba66a2569002300900193301c291c3a1c434601f0ecfa02b004bc9046f0bd
```

Objdiff-cli3.8.1 one-shot comparisons use the independently extracted retail
reference build/anim-draw/target/animobject-draw.o. The unlinked compiler
object reports94.86487% for Draw because its calls still have relocations;
the final linked ELF reports100.0%. Reports are
build/anim-draw/objdiff-object.json and objdiff-linked.json. This percentage
is diagnostic; the full linked hash/84byte comparison establishes exactness.
All compiler processes terminated successfully and the compiler gate was
released. No shared configuration/header/tool or repository registry changed.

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
