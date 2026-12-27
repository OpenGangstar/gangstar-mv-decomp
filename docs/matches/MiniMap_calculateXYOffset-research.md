# MiniMap::_calculateXYOffset at `0x2bc0ad`

## Update 2026-12-26: matched

The function (1856 bytes) is byte-exact in `src/game/hud/MiniMap.cpp` (unit `tu-mini-map`), after 5 more attempts (21 in all). The unit keeps its flags, and the helper
`placeOnBorder`, the `FunctionScope` object and `-finline-limit=100` of form 16 are gone. GCC now makes `rotateXYBy(...).clone.0` itself, so the stand-in `rotateQuarterTurn`
is gone too; the clone stays an uncredited `verified` local extra. The sections below are history; the sources and the patch they name were removed and are in Git before this commit.

| Form | Change | Size | Differing lines | Result |
|---|---|---:|---:|---|
| 17 | form 16 with `Vector3 offset;` and then its members, `result = Point(...)` in the zero arm, `if (north \|\| length == 0)` | 1848 | 327 | self and result right, but the frame is 8 bytes smaller |
| 18 | form 17 with `!this` instead of `north` | 1848 | 336 | the same |
| 19 | form 12 with an always false `if (!north) goto center;` in the north arm | 1856 | 35 | all registers and slots right, two blocks misplaced |
| 20 | form 12 with an always false `if (centered) goto center;` in front of `angle == 0` | 1856 | 0 | exact |
| 21 | form 20 without the local `center` point, label renamed to `showCenter` | 1856 | 0 | exact, the form in `src` |

- **Rounds 34 to 36 aimed at the wrong estimate.** `!north` at 71 percent fits the block order and the pointer order, but it gives the values of the `!north` arm so much weight that the allocator keeps
  them in high registers, and retail spills them. Only a simulation of the spill choice showed that; the order of the blocks and two reference counts were not enough.
- What fits is `!north` at 50, `length == 0` at 61, `special` at 39 and `angle == 0` at 50 percent, all without help, plus one test at the join that runs into the zero-length arm with the early return
  estimate (39 percent). It makes the zero-length arm more frequent and everything behind the join less frequent.
- **The second test of `centered` is inferred.** The flag is false on both ways into the join, so the first value range pass removes the test. Nothing in retail's bytes shows it. West Coast Hustle's matched source has a
  repeated zero-length test with the same effect.
- `offset` is declared in front of the `if` and `length` has no initializer because the `goto` may not cross an initialization.
- The local `center` point of form 12 was not needed.

**Five of six attempts used** (see the last section for C4 and C5). The archived C2 source reproduces
the best measured layout. C3 produced the same 5,288-byte object. The
function, helper and dependencies remain uncredited. These are unlinked
object comparisons. The later raw diagnostic covers C2 only. Runtime behavior remains unverified.

Miami symbol 60948 is
`_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb`.
Its Thumb body spans `[0x2bc0ac, 0x2bc7ec)` in `.text`. The
[original assembly](https://github.com/OpenGangstar/gangstar-mv-decomp/blob/4ff0b299093f50a9660f5a4fa871eb729f763b35/asm/hud/002bc0ad__ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4re_40f7bd3110b8.s)
remains the catalogue reference. Both games' full Ghidra memory reads
agreed with their retail ELF spans. Miami's decompiler stopped after
198 bytes at a floating-point subtraction. The remainder was decoded
from the complete symbol using ELF mapping symbols. In particular,
the listing's `blxmi` annotation at `0x2bc684` is unreliable after a
literal pool. The mapped ARMv5TE Thumb bytes encode an immediate BLX.

The algorithm comes from WCH `src/game/hud/MiniMap.cpp` lines 207-341 at
`69988911f45f44aa0abe5305ed57be7161e1d984`. Its linked Thumb relative
at `0x329901` matches all 2,012 WCH bytes. The [WCH MIT notice](../../src/game/hud/WCH-LICENSE.txt)
applies to this adaptation. The source retains the altered Irrlicht notice.
The partial declarations model only the accesses and calling conventions
needed here. The observed Miami caller passes result storage, self, position
and clip in r0-r3 and two booleans on the stack. Followed-object dispatch
uses vptr +92. Miami shifts signed dimensions for the zero-distance center
and returns the rejected marker pair (-1, -1) without adding frame origin.

## Measurements

| Attempt | Selected bytes | Raw differing offsets in common span | Result |
| --- | ---: | ---: | --- |
| C1 | 1,852 | 1,325 | Four bytes short. Both literal pools start four bytes early. |
| C2 | 1,856 | 1,011 | Separate the height half-extent square before accumulating it, as in WCH lines 250-251. The final radius addition operand order and pool offsets agree. |
| C3 | 1,856 | 1,011 | Replace only the helper's scalar rotation temporaries with one Vector3 carrying Z followed by whole-object assignment. GCC emitted the identical C2 object. |

C2 had one internal Cygwin fork retry after Win32 error 487. The driver
succeeded in that same invocation. This consumed one source attempt.
C2 and C3 each have 134 direct Thumb call relocations and two virtual
calls. Of 1,188 positions outside immediate call fields in **both**
images, 432 differ. The raw count includes unresolved REL fields. Neither
count predicts a linked score.

| Relative range, end excluded | Raw differences | Differences outside both sets of call fields |
| --- | ---: | ---: |
| `0x000-0x28c` | 176 | 24 |
| `0x28c-0x5ac` | 712 | 378 |
| `0x5ac-0x5d4` | 10 | 10 |
| `0x5d4-0x728` | 113 | 20 |
| `0x728-0x740` | 0 | 0 |

The first difference at +0x14 swaps the registers holding self and the
result pointer. C2 places two angle equality checks before the nonzero
displacement block, moving the local rotation call from retail +0x384
to +0x3b2. The first pool has the same words in a different order.
The final pool agrees byte for byte. C2 compares radius greater than
distance with `__aeabi_fcmpgt` at +0x454. Retail compares distance less
than radius with `__aeabi_fcmplt` at +0x428.

The separate 104-byte local rotation specialization at Thumb `0x2bc045`
has eight call relocations and the expected cosine at +100. All three
objects omit retail's intermediate Y store at +0x22. The last six calls
are two bytes early, followed by alignment padding at +0x62. There are
73 raw differences, including 31 of 60 jointly fixed positions. The
local label describes a two-pointer specialization. Its caller ignores
the return register. The generic WCH declaration supplies no body.

## Raw Objdiff diagnostic

Objdiff 3.8.1 compared the zero-address stock reference (left, ARM EABI4)
with the retained unlinked C2 object (right, ARM EABI5). Each selected
symbol scored **81.02314%**. The stock section also scored 81.02314%.
The compiler section had no reported aggregate. The 104-byte local
rotation helper had no counterpart or score. C3 was byte-identical to C2
and was not separately scored. This diagnostic consumed no source attempt.

Each side covers 762 Thumb instructions and 16 literal words in 812
aligned rows including 34 gaps. Stock BLX destinations require the native
start and aligned Thumb PC. Compiler calls use the original REL records.
Of 132 paired immediate calls, 131 have the same callee. Matching callee
names alone can hide different operands.

At zero-based row 467, both sides truncate the square root to an integer
and convert it back to float. Stock places distance in r0 and the converted
radius in r1 for `__aeabi_fcmplt` at +0x428. C2 leaves the radius in r0 and
places distance in r1 for `__aeabi_fcmpgt` at +0x454. Both reject a false
comparison. Both WCH and C2 already spell the test as `distance < radius`.

All ten float equality tests survive. The two unpaired checks on each
side reflect placement. The following rows identify each angle operand
from its actual literal load. The zero-length, zero-angle, negative half-pi
and negative quarter-pi tests align at rows 145, 275, 635 and 648.

| Angle | Stock row and offset | C2 row and offset |
| --- | --- | --- |
| pi/4 | 547 at +0x4c8 | 298 at +0x2b4 |
| pi/2 | 569 at +0x4f8 | 304 at +0x2c2 |
| 3pi/4 | 574 at +0x504 | 569 at +0x518 |
| pi | 598 at +0x536 | 574 at +0x524 |
| -pi | 603 at +0x542 | 598 at +0x530 |
| -3pi/4 | 608 at +0x54e | 603 at +0x53c |

Rows 277-278 show where the zero-angle branch first splits. Stock uses
a nearby conditional branch and a longer jump to the quarter-pi check.
C2 reaches that check with a single short branch. Its earlier quarter-
and half-pi checks place their literals ahead of pi and the degree factor.

**Parked after three of six attempts.** The inverse spelling
`radius > distance` is a low-confidence hypothesis. The current spelling
already matches WCH. The observed calls have equivalent operand order
after accounting for their reversed predicates. Both reject unordered
inputs. GCC may canonicalize the two forms identically. No C4 is planned.

## Reproduction

From the repository root, set `$gcc` to the Android NDK r4b
`arm-eabi-4.4.0/bin/arm-eabi-gcc.exe` and `$retail` to the local Miami
`libGangster2.so`. Use the matching toolchain environment and a fresh
ignored directory. The copied basename preserves the object file symbol.

```powershell
$work = New-Item -ItemType Directory -Path ("build/minimap-offset-" + [guid]::NewGuid().ToString("N"))
$source = Join-Path $work.FullName "MiniMapOffset.cpp"
$object = Join-Path $work.FullName "MiniMapOffset.o"
Copy-Item -LiteralPath "nonmatching/hud/MiniMap_calculateXYOffset_0x2bc0ad.cpp" -Destination $source
& $gcc -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -c $source -o $object
if ($LASTEXITCODE -ne 0) { throw "Compilation failed" }
Get-FileHash -Algorithm SHA256 -LiteralPath $source,$object
```

| Input or result | SHA-256 |
| --- | --- |
| C2 source | `034db16babb183549ae4b548e6ff9a1debab12c62594161c4ff7fa7820aac253` |
| C2 and C3 objects | `43f874ed81a7f4a54a92322b73b430b7ed2c70408843282eed451563aa5d543d` |
| C2 selected bytes | `021018bb4dfc372ccbf31e11490e59649c9af1d2d81e92f36d4b365c5336b038` |
| Retail selected bytes | `3cd8c20f12ffc516804f3dd0bf3fc7598ba511e99044bc7fd4e5822b244ce9fc` |

This optional Python check prints every differing byte offset from the
selected start and the subset outside both sets of immediate call fields.
It applies only to the recorded C2 object and the verified retail ELF.

```powershell
@'
from pathlib import Path
from struct import unpack_from
import sys
from tools.project import ElfFile, digest, load_retail, relocations, select, symbol_bytes

obj = ElfFile.load(sys.argv[1])
assert digest(obj.data) == "43f874ed81a7f4a54a92322b73b430b7ed2c70408843282eed451563aa5d543d"
retail = load_retail(Path(sys.argv[2]))
name = "_ZNK7MiniMap18_calculateXYOffsetERKN6glitch4core8vector3dIfEERKNS1_4rectIiEEbb"
sym = select(obj, name, 1, kind="code")
a = symbol_bytes(obj, sym)
b = symbol_bytes(retail, select(retail, name, 0x2bc0ad, kind="code"))
assert len(a) == len(b) == 1856
sites = [r for r in relocations(obj) if r.target_section == sym.st_shndx]
assert len(sites) == 134 and all(r.type_id == 10 and r.addend is None for r in sites)
calls = {r.location for r in sites}
native = set()
for start, end in [(0, 0x5ac), (0x5d4, 0x728)]:
    i = start
    while i < end:
        if unpack_from("<H", b, i)[0] >> 11 == 30:
            assert i + 4 <= end and unpack_from("<H", b, i + 2)[0] >> 11 in (29, 31)
            native.add(i)
            i += 4
        else:
            i += 2
assert len(native) == len(calls) == 134
fields = {i + j for i in calls | native for j in range(4)}
raw = [i for i in range(len(a)) if a[i] != b[i]]
fixed = [i for i in raw if i not in fields]
assert (len(raw), len(a) - len(fields), len(fixed)) == (1011, 1188, 432)
print(raw)
print(fixed)
'@ | python -B - $object $retail
```

## Attempts C4 and C5

Source: `MiniMap_calculateXYOffset_attempt5.cpp` (C5). Both replace the asm-labelled helper with the
real inline member `rotateXYBy(90.0, ...)` that `Character.cpp` uses, use the clamp template, and store
the truncated radius in a `const float`. Aligned instructions, of 762 in retail:

| Attempt | Selected bytes | Aligned | Change |
| --- | ---: | ---: | --- |
| C2, measured the same way | 1,856 | 645 | |
| C4 | 1,880 | 589 | `-finline-limit=72`: GCC inlines the rotation instead of cloning it. |
| C5 | 1,876 | 643 | `rotateXYBy` is `noinline`: a call with all arguments, because GCC does not clone a `noinline` function. |

The radius variable fixes the comparison: `distance < radius` with two variables gives retail's
`__aeabi_fcmplt`. With a converted expression on the right, GCC swaps the operands.

What is left:

- The quarter- and half-pi checks still come before the nonzero displacement block. In the C2
  basic-block dump, the block that tests for quarter-pi has frequency 3080 of 10000. It therefore
  starts a trace in round 2 (limit 2000), ahead of the displacement block (1949). Retail's order needs
  it below 1949. No source form that lowers it was found.
- The registers of self and result, and four stack slots, are exchanged.
- The rotation has to become GCC's own clone. That needs an inline limit below the size of
  `rotateXYBy` and no `noinline`.

## Where the frequencies come from (worker r13-regs, nothing new compiled, still 5 of 6)

From the profile dump of C2:

- The `north` test is 50/50, because both arms start with a block that contains a call and the two call
  heuristics (71% and 29%) cancel out.
- `length == 0` gets 61%: the call heuristic (71%) against the early return heuristic (39%). This leaves the
  displacement block 1949 of 10000.
- The angle chain starts at 5000 + 1160 = 6160, so the quarter-pi test runs at 3080.

One estimate would give retail's order: if the call heuristic applied only to the `north` arm, `!north` would get 71%.
The displacement block would then run at about 2,770 and the quarter-pi test at about 2,300. For that, the
first block of the `north` arm may not contain a call with side effects, but it has the two `getLength` calls. No
ordinary source form for this was found. It also would not settle the exchanged registers of self and result
or the rotation clone, so the last attempt is unused.

## Live range shrinking (worker r18-world, no new attempt)

A dump of the C2 source shows that pass `128t.lrs` skips every region of this function. The largest basic
block has 34 statements and the pass needs 39. In this form the pass therefore has no part in
the remaining differences. Five of six attempts remain used.

## Round 21 (r21-d20)

The C2 source was compiled again without a change. The sixth attempt was not used, because no form accounts for all differences.

- `distance < radius` comes out as `radius > distance`, because GCC puts a plain variable last in a comparison. Retail keeps the distance first, so
  there it is not a plain variable: it is a member (for example `point.Y`) or an expression. Retail does compute the distance before the radius. This replaces the
  earlier explanation that the two spellings cannot be told apart.
- Retail loads the pixels per unit, stores the zero result and only then keeps the scale; the spill slots of the two values are exchanged.
- In retail every equality test after `angle == 0` stands behind the zero case, at +0x4c4 and later. Here the tests for pi/4 and pi/2 follow the
  zero test directly. The cause is not known.

Attempts: 5 of 6, unchanged.

Free recheck 2026-12-25 (not counted): MiniMap_calculateXYOffset_0x2bc0ad.cpp in today's tu-mini-map: 1856/1856, 564 differing bytes.

Round 29 (r29-w6): nothing compiled. The one attempt left would have to settle the block frequencies, the exchanged registers of self and result and
the rotation clone together, and no form that does was found. Still 5 of 6.

## Round 30 (r30-w3): two forms inside the real unit, now 7 attempts

`MiniMap_calculateXYOffset-merge.patch` holds form 7 as a change to `src/game/hud/MiniMap.cpp`. It is the best starting point, although C2 has fewer differing bytes.

| Form | Change | Size | Differing outside relocations |
| --- | --- | ---: | ---: |
| 6 | Function placed before `draw2d`, both call the real `rotateXYBy(90.0, ...)`, `Vector3 offset;` and then its members | 1,860 | 1,126 |
| 7 | The same with `dx` and `dy` first and `const Vector3 offset(dx, dy, 0)` | 1,856 | 621 |

- **The rotation clone is solved.** With both callers in the file GCC makes `rotateXYBy(...).clone.0` itself, with the unit's plain flags. The stand-in
  `rotateQuarterTurn` can go, and `draw2d` keeps its 1340 bytes without a difference outside relocations.
- Form 6 confirms how to hide a call from the call heuristic: an inlined constructor ends the block (constructors return `this` on ARM and leave a label), so a call
  behind it does not count. `!north` got 71 percent. This moves the displacement block ahead of the `north` arm, which retail does not have, so `north` stays at 50 percent.
- What is left in form 7 is the place of the tests for pi/4 and pi/2, plus the exchanged registers of self and result and the slots.

### The frequency that retail needs

Block 33 joins both arms with 6160 of 10000 and tests `angle == 0`. Its false edge now gets 3080, which starts the pi/4 test in round 2 of the block reordering. The
displacement block has 1949 and comes in round 3. If the false edge had less than 32 percent, both would start in round 3. The displacement block would
then come first, because its edge weighs 1949 against 1786 (at 29 percent), and that is retail's order. The call heuristic gives 29 percent, if the block with the pi/4 test
began with a call that is inlined only after the profile. No such call is known, for example in the comparison or the constant. Other values for `north` and
`length == 0` were calculated and do not give the order.

## Round 31 (2026-12-25, r31-w3): form 8, 8 attempts in total, parked

Form 8 is form 7 with everything after `angle == 0` in an inline member `placeOnBorder(result, angle, width, height)`, to get a call at the start
of the false edge (29 percent). The bytes are the same as for form 7 (1,856, 621 differing): the member is called once, so inlining it does not
make the program larger, and GCC inlines it before the estimates. The chain still starts at 6160 and the pi/4 test at 3080. Only a
helper with a second caller would stay a call until then, and retail has no second copy of this code. The saved form stays form 7.

## Round 32 (2026-12-25, r32-w4): nothing compiled, 8 attempts in total

A test that GCC removes after the profile pass lowers the blocks behind it (this matched `SpawnPoint::spawn()`), so it could lower the pi/4 test. It
would have to remove more than a third of the 3080. The natural candidate, `if (!north && special)` behind the two arms, was calculated only: it
leaves about 2,770. No other redundant test is suggested by the listing. The exchanged registers of self and result are also still open.


## Round 33 (r33-w6): forms 9 and 10, 10 attempts in total, parked

Form 7 (the merge patch) was rebuilt unchanged with dumps: 1,856 bytes, 621 differing. Its call targets agree with retail except for the known
comparison: ours has one `__aeabi_fcmpgt` too many where retail calls `__aeabi_fcmplt`.

Both new forms tried to lower the false edge of `angle == 0` below 32 percent, which is the condition from round 30.

| Form | Change | Size | Differing outside relocations |
| --- | --- | ---: | ---: |
| 9 | every equality test of the angle chain through an inline template `isEqual(T value, const T& expected)` | 1,856 | 621 |
| 10 | `const int ahead = angle == 0; if (ahead > 0)` | 1,856 | 621 |

- Form 9: the helper is taken by the early inliner in spite of the reference parameter. No call is left at the estimate and the tests keep 50 percent.
- Form 10: the int is folded back into the float comparison before the estimate (the test still reads `angle == 0.0`, at 50 percent).
  The `x > 0` estimate therefore needs a value that comes from a real call, not from a float comparison.

Forms 7 to 10 give the same differing bytes, so this route is closed with small helpers. The attempts were stopped after two for this reason.
What is left is unchanged: the place of the tests for pi/4 and pi/2, the comparison above, and the registers and slots.

## Round 34 (r34-w1, 2026-12-25): form 11, 11 attempts in total, parked

Form 7 was rebuilt unchanged with dumps (1,856 bytes). The block order, the registers and the one different call target (`__aeabi_fcmpgt` for `__aeabi_fcmplt`) are as noted above.

| Form | Change | Size | Result |
| --- | --- | ---: | --- |
| 11 | the radius from an inline function `getClipRadius(clip)`, compared directly: `if (ratio * length < getClipRadius(clip))` | 1,856 | same differences as form 7 (1,071 raw differing bytes for both) |

The dumps give the cause of the swapped comparison. It reads `distance < radius` in every tree dump. At the expansion to RTL the radius has a single use in the same block, so
GCC puts its expression `(float)(int)sqrtf(...)` directly into the comparison, and then exchanges the operands because a variable goes behind an expression. This replaces the
explanation of round 21: it does not matter whether the distance is a member or an expression. In retail the radius must still be a variable at that point. That needs a second use of the radius
or a block boundary between its assignment and the comparison. The listing shows no second use.

Tools checked for the tests of pi/4 and pi/2: call target check, tree dumps, and the frequencies of the join (still 6160, 3080 and 1949). An inline helper with one caller is inlined before
the estimates and changes nothing, as in forms 8 to 11.

Next step: a form in which the block ends between the radius and the comparison. Such a boundary could also change the estimates.

## Round 35 (r35-w4, 2026-12-25): form 12, 12 attempts in total, parked

Form 7 was rebuilt with dumps (1,856 bytes, 621 differing, 159 lines in the aligned listing). `MiniMap_calculateXYOffset-merge.patch` now holds form 12.

| Form | Change against form 7 | Size | Differing outside relocations | Lines |
| --- | --- | ---: | ---: | ---: |
| 12 | `Map::getInstance()->getPixelsPerUnit()` through an inline accessor; `const Point center(width / 2, height / 2);` between the radius and the comparison | 1,856 | 618 | 150 |

- **The accessor is confirmed.** The start of the function and the stack slots of pixels per unit, length and scale are now as in retail (sp+56, 60, 64). The three values have the same frequency, so their slots go by the order in
  which GCC created the variables, and the variable of an inlined accessor comes last.
- **The comparison `distance < radius` was never different.** Form 7 and form 12 both call `__aeabi_fcmplt(distance, radius)` there, with the same registers as retail. The check of the call targets counts one
  `__aeabi_fcmpgt` too few in retail, because objdump reads the call at 0x2bc684, just behind the literal pool, as `blxmi`. Rounds 21, 33 and 34 looked for a cause that does not exist. The constructor of `center` does
  end the block as round 34 wanted, and changes nothing. It is not needed and can be removed.
- **One cause is left.** The edge from `angle == 0` to the test for pi/4 is too frequent. The simulator gives retail's order with the join at 6160 when `angle == 0` gets 71% (chain at 1786), and for a join between 3500 and 4700 with 61%.
  With 50% it gives it for no frequency of the join. The slot of `width` says the same: retail puts it behind `originX`, so its frequency is below 1926, and it is 1970 with the 50% estimate.
  The registers of self and result probably follow.

Tools checked: the comparison is one of floats, so GCC has no operator estimate for it; an early return in the zero case would give 39%, the wrong way; the inline helpers were tried in forms 8 to 11 (taken early);
a redundant or joined test does not lower this edge without a second test in the listing; a switch or a loop does not occur.

Next: something that GCC still sees as a call at the start of the test for pi/4, and that leaves no code.

## Round 36 (r36-w6, 2026-12-25): forms 13 to 16, 16 attempts in total, parked at 86 bytes

`MiniMap_calculateXYOffset-merge.patch` now holds form 16. It has retail's block order, and every instruction agrees except for the names of two registers and three stack slots.
It needs `-finline-limit=100` for the unit. With that limit every other function of the unit compiles to the same code as without it, but nothing else in the unit asks for it.

| Form | Change against form 12 | Size | Differing outside relocations | Lines |
| --- | --- | ---: | ---: | ---: |
| 13 | the tests after `angle == 0` in a static function `placeOnBorder(result, angle, width, height, inset)`, called once | 1,856 | 618 | same object as form 12 |
| 14 | form 13 with `-finline-limit=100` | 1,868 | 502 | 379 |
| 15 | form 14 with `const FunctionScope scope = FunctionScope();` in the helper | 1,868 | 502 | same object as form 14 |
| 16 | the helper returns `bool` (true for the seven exact directions) and holds `FunctionScope scope;` | 1,856 | 86 | 86 |

- **The 29 percent edge is solved.** The helper has more than 50 instructions (`max-inline-insns-auto` is half of the inline limit), so the early inliner leaves it alone ("limit reached" in the
  `einline2` dump). It is still a call when the branches are estimated, and `angle == 0` gets 71 percent.
- **The tests inside the helper must stay at 50 percent.** In forms 14 and 15 each arm runs straight into the return, which gives the early return estimate (39 percent) and a wrong order. The scope object alone does not
  help when all arms return the same value. With different constants and the scope object the estimate disappears. The `bool` result is inferred: its caller does not use it. It shows what the estimates must be,
  not that the original had such a result.

What is left: result is in r5 and self in r6 (retail the other way round), and the slots of `width`, `originY`, `originX` are sp+28, 32, 36 (retail 36, 28, 32). Both follow from weighted reference counts, which were
reproduced from the dumps (the allocator colours the more frequent of the two pointers first, and gives the more frequent value the lower slot):

| Value | Form 16 | Retail needs |
| --- | ---: | --- |
| result / self | 8030 / 7821 | self above result |
| width / originX and originY | 2306 / 1925 | width below the origins |

The instructions agree, so only the block frequencies can change these numbers. The simulator was run over the estimates of `!north`, `length == 0`, `special` and `angle == 0`, with block order and both conditions required:

- `!north` must be about 71 percent. That is what form 6 had (`Vector3 offset;` and then its members: the inlined constructor hides the calls behind it).
- `length == 0` must then be at least 72 percent (61 now). Without its early return estimate it would get 71.02, which leaves the displacement block at 2058. It has to be at most 2000.
- `angle == 0` can be 71 (74 to 85 percent for `length == 0`, with `special` at 39), 61 (72 to 79) or even 50 (72 to 76, only with `special` at 50 or more). In the last case the helper is not needed.
- With `!north` at 50 percent no combination works.

West Coast Hustle's matched function repeats the zero-length test later in the function to make the zero-length arm more frequent, which points the same way.

Next: a natural form that gives `length == 0` between 72 and 85 percent, together with `Vector3 offset;`. A repeated test directly behind it does not do it, because the removed block merges with the displacement block
and keeps the higher frequency. Two attempts of this round were not used.
