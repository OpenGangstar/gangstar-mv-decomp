# PhysicAttributes::AddCollisionShapes research

## Update 2026-12-27: matched (r78-w2, attempt 127)

The function is exact in the linked `tu-physic-attributes` unit (1,884 bytes), and all other selected symbols of the unit stay exact. Two attempts were used in this visit (forms 126 and 127), 127 in total.

Form 127 is form 124 with three changes:

| Change | What it decides |
|---|---|
| The vertices are converted in the caller from a `const short*`, with `first.set(a[0] * 4, a[1] * 4, vertexHeight(a))`; only the height goes through a small inline function | The variable of `first.Z` is younger than that of `third.Y`, and those of `first.Y` and `first.X` are older. That is retail's order of the stack slots 24, 28, 36 and 44 |
| No steering local `firstY` | PRE inserts X, Y, Z in the latch of the edge loop, as in retail (0x404 to 0x410) |
| `definition.position` is written from `pointA` again instead of from `position` | Two more SSA names are free in front of PRE, so the PHI of `first.X` gets a low name and that of `first.Y` a high one |

Why form 125 failed with the same variable order: the reference to the packed vertex gave PRE 18 more representatives, and the inlined constructor left a label that split the block of each vertex. A pointer from a `reinterpret_cast` and a `set` member have neither effect. The wrong registers of form 125 came from the names of `first`, not from the early inlining of the vertex code.

**Inferred source.** Each statement was removed or replaced alone in the matched form and the object compared with retail (`build/r78/rem.py`, not committed; no attempts):

| Inferred | Without it: size, different bytes |
|---|---|
| second test `if (!m_body) continue;` in the arm of the body (steering) | 1884, 1141 |
| pointer `record` with the test `record &&` (steering) | 1884, 31 |
| empty `trace` call at the neighbour test of edge 0 | 1884, 1130 |
| empty `trace` call at the neighbour test of edge 1 | 1884, 944 |
| empty `trace` call in the arm of the single record | 1888, 148 |
| `bodyVelocity` | 1884, 2 |
| `cornerShorts` (unsigned sum) | 1884, 916 |
| `vertexHeight` | 1884, 9 |
| `definition.position` written from `pointA` again (`position` is form 126) | 1884, 1131 |
| label `nextBody` (steering) | 1884, 8 |
| label `nextInfo` (steering) | 1888, 643 |
| temporary `x` of the quarter turn | 1884, 8 |
| `infos` read in front of the quarter turn | 1872, 791 |
| `do ... while` over the bodies instead of `for` | 1884, 11 |
| flag `found` instead of a `goto` out of the inner loop | 1892, 935 |
| `default:` instead of `case 0:` | 1872, 1377 |

About 40 combinations of two to eight removals were tried as well; none is exact. The nearest is a plain `for` over the bodies together with no `record` (6 bytes different). `GetPosition()` in place of `GetXForm().position` gives the same bytes, so retail does not show which one it was.
These statements reproduce retail's bytes. They are not evidence of the original wording.

The research history follows. Paths of patches in it refer to the former directory `nonmatching/characters/PhysicAttributes-AddCollisionShapes-002acae9`, which is in the Git history.

**State after round 76 (2026-12-27, 124 attempts in total):** not matched. Form 100 is still the best by bytes (618 different); **form 124 (`-form124.patch`, 650 different) is the best by lines, 821 of 835 equal**, and every one of its 14 lines is explained. Round 76 listed the references of `edge` and `pointA$x` (all real, nothing to move), found that the operand order of the width came from the `if`/`else` of form 102 (form 123, a conditional expression, 33 lines), that the three values of low frequency follow from `info` at 4 (form 124, a folded pointer test in place of the empty call, 7 lines), that out-of-SSA works its coalesce list from the lowest cost up so that retail needs equal edges into the join, and that `firstY` is not retail's source (retail's latch has the PRE order X, Y, Z). Left: `first.Z` in front of `third.Y` in a tie that the pseudo number decides (9 lines), and the latch (5 lines, which shift the bytes). See "Round 76" at the end.

**State before (round 75, 2026-12-27, 122 attempts in total):** not matched. Form 100 is still the best by bytes (618 different, 792 of 835 lines equal). Round 75 added pointer tests that `vrp1` folds without code as places of the enumeration: the mechanism works here (forms 121 and 122: no code, the guarded block keeps 85 percent, all 26 slot sums as calculated). Form 122 (`-form122.patch`, 651 different, 781 lines) has `second.Y`, every slot from sp+32 on and the last two blocks right; it shows one condition no model held before: `edge` must weigh more than `pointA$x` when IRA shares the slots 24 and 28, and no row of real constructs meets it with the rest. See "Round 75" at the end.

**State before (round 71, 2026-12-27, 115 attempts in total; rounds 72 to 74 added forms 116 to 120):** not matched. Form 100 is still the best by bytes (618 different, 792 of 835 lines equal). Round 71 tested second tests of a known condition at a join: they are threaded away without code and the blocks behind keep the share of the profile pass (form 113, arms exactly as calculated), unless the block behind has no other predecessor, in which case it takes the frequency of the way in (form 115). An `int` from an inline function compared with 0 gives the triangle block 40 and puts `second.Y` in r9 without a steering static (form 115, `-form115.patch`, 1,104 different), but `this`, the count and the width stay one unit off. See "Round 71" at the end.

**State before (round 69, 2026-12-27, 111 attempts in total; round 70 added form 112):** not matched. Form 100 is still the best by bytes (618 different, 792 of 835 lines equal); form 106 (`-form106.patch`) is the base for the frequencies. Round 69 set the head of the edge loop free: the 72 percent of the two neighbour tests are GCC's "not equal" estimate and every direct spelling has them; a bool function with two returns gives 50 (form 110: H 253, E 15, T 52, exactly as calculated) and is on the wrong side, because retail's slots bound the arms of the edge loop from above (H at 166 or less with the scan entry at 126.7). Form 111 proved that a block with a `continue` gets no loop exit estimate, which excludes two `continue` in front of the creation (creation 16, T 85). See "Round 69" at the end.

**State before (round 68, 2026-12-26, 109 attempts in total):** not matched. Form 100 is still the best by bytes (618 different, 792 of 835 lines equal); form 106 (`-form106.patch`) is the base for the frequencies. Round 68 built a model of the branch prediction (`build/r68/pred.py`, exact for forms 106 and 109) and enumerated 2,558 spellings of the body scan: no natural scan gives the scan entry of the window (140 to 143.9); the natural values are 121.1, 126.7, 130.0, 132.6, 136.0 and then 164.7 and 177.0. Forms 108 and 109 (int flag in the loop conditions) confirm two rules and are far worse in bytes. The SSA name is located in the release stack, but no natural lever outside the scan moves it. See "Round 68" at the end.

**State before (round 67, 2026-12-26, 107 attempts in total):** not matched. Form 100 is still the base (618 different, 792 of 835 lines equal). Round 67 calculated and compiled the divisions into a late-inlined static function (forms 103 to 105): none gives the edge loop its entry, and the creation must stand in the function of the edge loop in front of a `break`. Form 106 (`-form106.patch`) joins the two last tests with `&&`, which round 61 had excluded wrongly: the record's address, slots 112, 116, 48 and 44 and the last two blocks are retail's without a steering statement; open are the scan entry (142 needed, 126.7 given) and one SSA name. See "Round 67" at the end.

**State before (round 65, 2026-12-26, 102 attempts in total):** not matched. Form 100 is still the base (618 different, 792 of 835 lines equal). Round 65 showed that no callee can be inlined late in a natural spelling, and tested the unit's empty late call instead: form 101 (`-form101.patch`, call behind the length test: `second.Y`, slots 112 and 116 and the last two blocks right, `normal` and the copy of `m_infos` wrong) and form 102 (`-form102.patch`, calls in an `else` arm of the body test and in the rarer arm of the width: slots 112 and 116 and `width` right). The conditions are now seven sums, each confirmed by a compile; `second.Y` needs the triangle block at 40, which no estimate gives together with retail's block order. See "Round 65" at the end.

**State before (round 64, 2026-12-26, 100 attempts in total):** not matched. Best form without a steering static or flag: form 100 (`PhysicAttributesAddCollisionShapes-form100.patch`: 1,884 bytes, 618 different, 792 of 835 lines equal). It has retail's names for the PHIs of `first.X` and `first.Y` (one inferred local, `firstY`, in the arm of `case 1`) and retail's slots 44, 60 and 64 (`infos` read in front of the quarter turn). What is left follows from three block frequencies (triangle block 40 to 43, block at 0x47c 70 to 89, block behind the length test 20 to 29). The main patch still holds form 86 (54 different, two steering statics and a flag). See "Round 64" at the end.

**State before (round 62, 2026-12-26, 96 attempts in total):** not matched. The main patch still holds form 86 (1,884 bytes, 54 different, with two steering statics and the flag `movesAway`). Round 62 went through the function statement by statement against West Coast Hustle and found a better natural base, form 94 (`PhysicAttributesAddCollisionShapes-form94.patch`: 1,884 bytes, 768 different, 762 of 835 lines equal, no static, no flag). What is left in form 94 are the names of the PHIs of `first.X` and `first.Y` and four points that follow from the frequencies. See "Round 62" at the end.

**State before (round 61, 2026-12-26, 92 attempts in total):** not matched. The main patch still holds form 86 (1,884 bytes, 54 different, with two steering statics and the flag `movesAway`). Round 61 found the natural cause of the edge loop's profile: with no statement between the body test and the `for` (the division `triangle / 3` in the arms, as in West Coast Hustle) the loop head has two entry edges and GCC does not know the count. Form 91 (`-form91.patch`: no static, no flag; 1,884 bytes, 1,078 different) has the calculated profile; its names and the triangle block (34 in place of 39) are wrong. The flag `movesAway` cannot be combined with it. See "Round 61" at the end.

**Earlier state (round 60, 2026-12-26, 90 attempts in total):** not matched. The main patch still holds form 86 (1,884 bytes, 54 different, 815 of 835 of the same shape, with two steering statics and the flag `movesAway`). Round 60 compiled the two natural edge loops (the constant bound, form 87; `edge = 2` for the last `break`, form 88): both are far off, with profiles exactly as calculated. Forms 89 and 90 tested the frequency model of rounds 55 to 58 with the names in order: 116 bytes, slots and `second.Y` still wrong, so the model does not hold at the frequencies of form 85. See "Round 60" at the end.

**Earlier state (round 58, 2026-12-26, 86 attempts in total):** not matched. The main patch now holds form 86 (1,884 bytes, 54 different, 815 of 835 of the same shape): form 77 with the local for `direction.X`. It still contains the steering static `s_singleInfoCount`. Left are `second.Y` and the order of the last two blocks. Round 58 also calculated every natural spelling of the body scan with GCC's estimate rules: none reaches the frequencies that the model asks for, so the cause is not in the scan alone. See "Round 58" at the end.

**Earlier state (round 57, 2026-12-26, 85 attempts in total):** not matched. The main patch still holds form 77 (62 bytes different, with a steering static). Round 57 solved 0x47e (form 80) and calculated which block frequencies the rest needs; forms 84 and 85 test them. See "Round 57" at the end, which also gives the next form to try.

**Earlier state (round 55, 2026-12-26, 79 attempts in total):** not matched. The main patch held form 77 (1,884 bytes, 62 different, 810 of 835 of the same shape). It contains a steering static without evidence in the listing (`s_singleInfoCount`); without it the best is form 72 with 185. Left are `second.Y`, 0x47e and the order of the last two blocks. See "Round 55" at the end, which also corrects rounds 53 and 54 on `width` and 0x47e.

**Earlier state (round 54, 2026-12-26, 74 attempts in total):** not matched. The main patch held form 72, which has the fewest different bytes (185, with 806 of 835 instructions of the same shape). `PhysicAttributesAddCollisionShapes-form74.patch` holds form 74, which has retail's block order to the end and
the most instructions of the same shape (812, with 208 bytes different). Left are `second.Y`, `width`, 0x47e and, in form 74, the slot of `this`. See "Round 54" at the end.

**Earlier state (round 53, 2026-12-26, 68 attempts in total):** not matched. The main patch held form 57, which has the fewest different bytes (230). Two more patches are kept for their structure: form 65 (343 different, 795 of 835 of
the same shape, retail's slots from 32 to 124) and form 68 (942 different because one block group is displaced, but 0x2c6 and 0x478 right). See "Round 53" at the end.

**Earlier state (round 52, 2026-12-26, 62 attempts in total):** the patch still holds form 57. Round 52 compiled no new form. It calculated the branch estimates that could give the position block its frequency; see "Round 52" at the end.

**Earlier state (round 51, 2026-12-26, 62 attempts in total):** the patch still holds form 57. Forms 59 to 62 explain the block order, the edge loop registers and slots 92 to 108, but have more different bytes. See "Round 51" at the end.

**Earlier state (round 49, 2026-12-26, 58 attempts in total):** the patch holds form 57, 1,888 bytes against 1,884 with 230 different, 812 instructions of retail's shape out of 835 and retail's block order. The scan registers and the corner and
`first.Z` registers are now right. See "Round 49" at the end.

**Earlier state (round 48, 2026-12-26, 52 attempts in total):** the patch holds form 51, 1,884 bytes as in retail with 389 different, 800 of 835 instructions of retail's shape, frame 308 and
retail's block order. It replaces form 32 (1,135 different). See "Round 48" at the end.

**Earlier state (round 35, 2026-12-25, 16 attempts in total):** the patch holds attempt 14, 1,872 bytes with 1,327
different, and applies to the source of the unit since the match of `FillPointsFromZone` (round 36; same bytes, no new attempt). It has retail's call targets and retail's blocks in retail's order; what differs is register
allocation. See "Round 32" at the end.

Parked on 2026-12-25 after 12 attempts; see the return visit below. Inactive patch against `src/game/world/PhysicAttributes.cpp` for
`_ZN16PhysicAttributes18AddCollisionShapesEit` (0x2acae8, 1,884 bytes). No credit. The control
flow and the wall polygon are adapted from gangstar-wch 69988911f45f44aa0abe5305ed57be7161e1d984,
src/game/characters/PhysicAttributes.cpp (see src/game/world/WCH-LICENSE.txt). The Box2D
definitions follow Box2D 2.0 (zlib licence, Erin Catto) and the views in CoverObject.cpp.

Measured on the object file, not linked: 1,884 bytes against 1,884, 827 listing lines against
835, 374 lines that differ after register numbers are masked and 184 that differ only in
registers. With the patch every other selected function of the unit keeps its retail bytes.

## Facts from the listing

- The shape type at polygon+4 is stored as a word. The unit has no `-fno-short-enums`, so the
  view declares it as an int.
- Retail reloads the CLIFF row of `s_heightmapIndex` before each of the three corners. The source
  therefore reads the table every time, through the same vertex helper as GetHeight; a local
  row pointer is wrong.
- The search loop falls into the corner code even when no corner matches, and the index
  `triangle + corner` is computed again there.
- The four vectors are zeroed at entry, in the order first, second, third, direction.

## Attempts (6, the limit)

Forms 1 to 4 were standalone files, measured by a count of bytes; they are in the history of
`physic-attributes-add-collision-shapes-c4`.

1. First WCH-derived form: 1,696 bytes.
2. The type as a word: 1,696 bytes.
3. The neighbour test in both arms of a switch: 1,712 bytes.
4. Minimum and maximum through helpers that return references: 1,868 bytes.
5. In the unit's class views with the shared vertex helper and no row pointer: 1,896 bytes,
   masked similarity 0.697. The exit of the search loop is still duplicated.
6. The index of the search loop as an unsigned sum, `(corner + 1) % 3` before the
   triangle, a reference to the record in the body scan and to the velocity: 1,884 bytes, 0.775.

## Findings

- With an int index in both places PRE computes `triangle + 3` on the exit edge and duplicates the
  corner code. An unsigned index in the loop makes the two sums different expressions and gives
  the retail join.
- The reference to the record in the body scan gives retail's byte offset (0 to 48) in a register.

## Open

- The frame is 316 bytes against 308: two spill slots too many. Retail keeps the direction's
  address in fp and `this` in a slot; ours does the opposite.
- Retail places the first arm of the switch before the second. Ours enters at the end of the
  edge loop, so the blocks up to the body scan are rotated.

Free recheck 2026-12-25 (not counted): `PhysicAttributesAddCollisionShapes.patch` in today's `tu-physic-attributes`: 1884/1884 bytes, 1381 differing bytes.

## Return visit 2026-12-25 (6 attempts, 12 in total; parked)

`PhysicAttributesAddCollisionShapes.patch` is now form 10 and applies to today's unit. The saved
form 6, rebuilt in today's source before linking, was 1,892 bytes with 1,396 differing bytes.
All sizes below use the same comparison.

7. The scan for a body at the same place as an inline member that returns true or false, the
   velocity copied by value, the record address between the length test and the last product, the
   vertices set through `Set`: 1,868 bytes, 1,387 different. The velocity block has retail's
   operand order.
8. Form 7 with the face index `triangle / 3` computed once before the edge loop: 1,904 bytes,
   1,058 different. The neighbour lookups take retail's shape.
9. Form 8 with a reference to the record in the scan, and `m_infos` read before the direction is
   turned: 1,916 bytes, 1,143 different. The value of `m_infos` from the scan now stays in a slot
   and is used again for the record address, as in retail.
10. **Kept:** form 9 with a pointer instead of the reference in the scan: 1,900 bytes, 1,016
    different, frame 308 as in retail.
11. Form 10 with the last two tests as nested `if` statements in place of `continue`: 1,876
    bytes, 1,162 different, frame 316. The order of the blocks at the end of the function (the
    300 width, the `m_infos` load for an empty list, the two selections) is retail's only in this
    form.
12. Form 11 with the two vectors of the first two tests in named locals: the same bytes as
    form 11.

### Confirmed causes

- `simple_iv` does not accept a value of reference type, so with `const PhysicInfo&` the induction
  variable pass sees only the byte offset and adds the base in every round. With a pointer the
  record address itself becomes the variable that grows by 208, which is what retail has.
- A `continue` after the last product gives the test 50%. Without it the test leaves the loop, and
  the loop exit heuristic gives the body 4.5%. Only the second makes the body colder than the
  `m_infos` load for an empty list, which decides their order at the end.
- The comparisons of the products with zero go through a call and get no opcode prediction, with
  or without named vectors (form 12).

### What is left

The difference is now almost only register allocation. Retail keeps the address of `direction` in
fp and `m_infoCount` in r9 during the scan, and spills `this` and the address of `first`. Form 11
gives r9 to `this` (cost 4,216, priority 200) and fp to the address of `first` (cost 4,160,
priority 189); the address of `direction` is spilled. A form that keeps the block order of form 11
has to raise the edge loop's frequency against the corner code, or change the number of uses of
these addresses. A helper for the two neighbour tests (its result would be tested at 50% instead
of 28%) was considered and not compiled, because nothing in the listing asks for it.

## Round 30, 2026-12-25 (1 attempt used, 13 in total; parked)

The saved form 10 was rebuilt unchanged: 1,900 bytes, 1,016 different. Form 11 was then compiled again
with dumps, which repeated a form already in the list above; it is counted as an attempt and gave the
same 1,876 bytes with 1,162 different. The dumps confirm the cause already recorded: the edge loop has frequency
10,000 only in the body scan, and the corner code uses the address of `direction` too rarely for it
to win fp. Forms 10 and 11 both show 568 marked lines against retail. No new form follows from the dumps.

Round 31, 2026-12-25 (r31-w1): no attempt used (13 in total). The patch (form 10) was adapted to the present unit: 1,900 bytes, 1,017 different.

## Round 32 (r32-w12): two attempts, 14 and 15

The call targets of form 10 were compared with retail (`callees.py`). One differs: retail constructs `Box2DUserInfo`
through `_ZN13Box2DUserInfoC1EP11LevelObjectffffbPvff`, the patch used a version with an `int` as seventh
parameter. The class view now has `void*`, as in Character.cpp and Player.cpp, and the call passes
`reinterpret_cast<void*>(-1)`. The older counts of differing bytes could not show this.

- 14 (**kept**): form 11 (last two tests nested) with the right constructor and `if (count == 0) return;` before the
  vectors: 1,872 bytes, 1,330 different, 577 marked lines, frame 316. Retail sets the four vectors to zero only after the
  test of `count`; the forms without the guard clear `direction` before it. Every block has its counterpart in retail,
  in the same order. The higher count of bytes than form 10 (1,017) comes from the shift by 12 bytes.
- 15: form 14 with both facing tests in one `||` condition: 1,900 bytes, 1,254 different, 597 lines. Rejected: the operands of the
  velocity product are exchanged against retail, and the allocation does not change.

What is left: retail gives `fp` to the address of `direction` and keeps `this` and the address of `first` on the
stack. In form 14 the priorities are 203 for `this` (cost 4,272), 189 for the address of `first` (4,160) and 165 for the
address of `direction` (3,808). The code that sets the corners must become 10 to 20 percent less frequent against the
edge loop. The estimates to look at are the two facing tests (50 percent each) and the 66.7 percent of the edge loop.

## Round 34, 2026-12-25: no attempt used (15 in total); parked

Attempt 14 was merged into the present unit and rebuilt unchanged with dumps: 1,872 bytes, as before.
`GetLinearVelocity` returns by value in the unit now; this changes nothing here. The patch no longer
applies by itself, because the unit has its own `b2FilterData` and wider views of `b2Body`; keep the
versions of the unit and add `CreateShape`.

The allocator dump corrects the last paragraph of round 32. The pseudo with priority 165 (cost 3,808)
is the GOT base, not the address of `direction`. The address of `direction` has a memory cost of 1,296 in the
edge loop and little outside it, against 4,224 for the address of `first` and 4,424 for `this` in the
triangle loop. It is therefore far behind, not 10 to 20 percent. A lower frequency of the corner code
does not change this order: `this` is used in the edge loop as well and would gain in the same way.
In retail `r9` holds corner values in the triangle loop and `m_infoCount` in the body scan, and `fp` holds the
address of `direction` in the whole function. No change of frequencies was found that gives this, so the
two facing tests and the 66.7 percent edge are no longer the thing to look for.

Tools checked: aligned listing, call targets, frequencies of the final dump, allocator dump. The block order
already agrees, so the block order simulator has nothing to say. Next step: find a source form in which `this`
and the address of `first` have fewer uses, or in which the address of `direction` is used by the corner code.

## Round 35 (r35-w7): one attempt, 16 in total; parked

Attempt 14 was merged into the present unit and rebuilt unchanged with dumps: 1,872 bytes, 1,330 different.
On top of attempt 17 of `UpdateManagedBroadPhase` the same source gives 1,327 different; no source change of this function is behind that.

- 16: the three vertices through `GetHeightmapPosition` with the accessor corrected in this round (index read first) instead of `packedVertex`: the same bytes.

Retail sets `fp` to the address of `direction` at 0x66 and uses it only from 0x344 on, in the edge loop and the wall part. The corner code does not use it, so the
second part of the next step of round 34 (uses of the address in the corner code) is refuted by the listing. The first part stays open: `this` and
the address of `first` need fewer uses.

Tools checked: aligned listing, call targets (87 of 87), allocator dump. No form follows from them.

## Round 36, 2026-12-25 (r36-w3): rebuilt, no attempt used (16 in total), parked

The patch still applies on top of `nonmatching/world/PhysicUpdateManagedBroadPhase.patch` (removed in round 49, when that function matched) on the present unit (line offsets only, use `patch -p1`; `git apply` refuses it
alone). It gives 1,872 bytes, 1,327 different, 87 of 87 calls, and no other matched function changes. The allocator dump shows no new cause; the open point of round 35 stands: `this` and
the address of `first` need fewer uses.

## Round 37, 2026-12-26 (r37-w1): rebuilt with dumps, no attempt used (16 in total), parked

The patch applies to the present unit by itself with `git apply` and gives 1,880 bytes, 1,325 different; no other function of the unit changes. The eight bytes more than in round 36 come
from the unit, not from the source of this function. The cause was not traced. The empty event call that matched the clamped `GetHeight` in this round changes only branch estimates. Round 34
found no change of frequencies that gives retail's allocation, so it was not compiled. The open point of round 35 stands: `this` and the address of `first` need fewer uses.

## Round 38, 2026-12-26 (r38-w1): rebuilt with dumps, no attempt used (16 in total), parked

The patch applies to the present unit by itself and gives 1,872 bytes, 1,327 different, 559 marked lines, 87 of 87 calls; no other function of the unit changes. The 1,880 bytes of round 37 were not seen again.
The new finding of this round (the allocator breaks a cycle of moves at a loop entry at the highest pseudo register number, see `UpdateDynamicCollisions`) can explain single moves, but not the
choice of `fp` and `r9` for a whole region, which follows from costs. The open point of round 35 stands: `this` and the address of `first` need fewer uses.

## Round 41, 2026-12-26 (r41-w3): six attempts, 17 to 22 (22 in total); parked

`PhysicAttributesAddCollisionShapes.patch` is now form 20 and applies to the present unit with `git apply`. Form 14, rebuilt
in this round for comparison, has 1,872 bytes with 1,327 different.

| Form | Change | Bytes | Different |
| --- | --- | --- | --- |
| 17 | form 14; direction, points and neighbour test in an inline helper that takes the edge by `const int&`, with edge 1 first and a returned comparison | 1,896 | 1,237 |
| 18 | form 17; both arms with `if (...) return false;` | 1,888 | 1,146 |
| 19 | form 18; nested position comparisons in `HasBodyAt`, `delta` declared before `m_infos` is read and set by member | 1,904 | 1,253 |
| 20 (**kept**) | form 18; the body scan written in the loop, left with `goto nextEdge` | 1,888 | 945 |
| 21 | form 20; nested position comparisons | 1,884 | 1,250 |
| 22 | form 20 without the helper: the switch in the loop, `edge = 2;` in place of the last `break` | 1,872 | 1,285 |

The helper and its name are inferred. The first version of form 20 was refused by the compiler (the jump crossed initializations);
it produced no code and is not counted. `goto nextEdge` is also how the West Coast Hustle source leaves this scan.

### Findings

- This corrects rounds 34 to 37: frequencies do explain the allocation. GCC recognised the edge loop of the earlier forms as a
  loop of two rounds. The order of retail's spill slots (`first` at 32, GOT at 40, `this` at 48, `third` at 52, `second` at 56)
  asks for an edge loop several times hotter against the triangle loop. A counter whose address is taken (forms 17 to 21),
  or whose latch value comes through a PHI (form 22), prevents the recognition.
- In forms 20 and 21 the address of `direction` gets a register. In form 21 `this`, the address of `first` and the GOT are all spilled as in
  retail. The address of `direction` then gets r9 and `m_infoCount` fp; retail has them the other way round, because there
  `m_infoCount` is coloured first. The priorities in form 21 are 100 for `m_infoCount` (cost 1,312) and 118 for the address (cost 1,416).
- Form 21 has the wrong block order: the match of the second comparison has 3 percent, so the scan goes on in line. Retail falls through to
  the edge latch, as form 20 does, where `&&` leaves that comparison at 50 percent after jump threading.
- In form 20 `this` (cost 2,352) and the address of `direction` (2,192) are above `m_infoCount` (1,680), because the edge loop header (661) is
  twice as frequent as the entry to the scan (331). The entry is fixed by the scan itself.

### Next step

Keep the scan of form 20. From the costs of forms 18 to 22, retail needs an edge loop header of about 1.2 times the entry to the
scan: a neighbour test that lets about 80 to 87 percent through, against 50 percent for the tested helper result and 72 percent for the
test in the loop (form 22). It also needs a triangle loop of at most about a tenth of the edge loop header, against about a quarter in form 20, so the two facing
tests must skip less often than 50 percent each. These figures are estimates, not measured forms. An early return combined with the comparison gives 80 percent,
which suggests that the neighbour test returns from an inlined function. The corner code also adds `triangle + corner` in retail
and the reverse in all these forms.

## Round 42, 2026-12-26 (r42-w4): five attempts, 23 to 27 (27 in total); parked

`PhysicAttributesAddCollisionShapes.patch` is now form 27 and applies to the present unit with `git apply`. Form 20, rebuilt first, gave 1,888 bytes
with 945 different, as recorded.

"Same shape" counts the instructions that agree with retail in the aligned listing when register numbers and stack offsets are masked; retail has 835.

| Form | Change | Bytes | Different | Same shape |
| --- | --- | --- | --- | --- |
| 23 | form 22 (switch in the loop, `edge = 2;` for the last `break`), the scan left through a `found` flag | 1,876 | 1,176 | 744 |
| 24 | neighbour tests in the loop, helper for the geometry only, a real `break` after the body is created, `found` flag | 1,876 | 1,370 | 718 |
| 25 | form 24, helper `static` without `inline` | 1,876 | 1,370 | 718 |
| 26 | helper that returns an int compared with 1, `found` flag, real `break` | 1,872 | 1,091 | 692 |
| 27 (**kept**) | form 20 with the `found` flag in place of `goto nextEdge` | 1,884 | 1,135 | 767 |

Form 27 has more differing bytes than form 20 (945) but is kept: it has retail's size, instruction count, frame and block order, and 767
instructions of the same shape against 693. The helper, its name and the flag are inferred. `HasBodyAt` was no longer used and is gone from the patch.
In the present unit the other functions keep their code, and 87 of 87 call targets agree.

### Findings

- The `found` flag gives retail's registers in the edge loop: `m_infoCount` in r9 and the address of `direction` in fp, with `this`, the addresses of
  `first`, `second` and `third`, and the GOT on the stack. With the `goto` the entry to the scan is too frequent, so `m_infoCount` cannot win r9. This
  answers the open point of rounds 34 to 41.
- Forms 24 and 25: the small helper is inlined early, GCC sees the edge loop as a loop of two rounds again and estimates it at 66.7 percent.
- Form 23: with `edge = 2;` the address of the record moves into the block that creates the body. Retail leaves the loop with a real `break`.
- Form 26: the entry to the edge loop has frequency 9. Below 10 PRE does not insert the reloads at the edge latch, and the block order changes.

### What is left

Registers and spill slots of the triangle loop, and the instruction order that follows from them. Retail has the triangle in r7, the corner in r5 and the CLIFF
position base in r8; form 27 has r8, r7 and r6. Three pairs of slots are close to a tie: the edge counter and the address of `first` (97 each), `this` (51)
against `second` and `third` (52), and the normal (12) against the corner indices (13). Retail also adds `triangle + corner` for the first
vertex; form 27 adds them the other way round.

A cost model of the slot order (estimates, not compiled forms) accepts a tested bool helper only when the block after the scan has a frequency near 109, 129 or
higher; form 27 has 121. The spellings of the scan that were modelled (flag in the inner loop condition, in the outer one, or in both) give 74 to 127 and none fits with
the bool helper. The sixth attempt was therefore not used.

Tools checked: aligned listing, call targets, frequencies, allocator dump, a simulation of the allocator's order for the function level (117 of 117 for form 20), a block
order simulation (agrees for forms 23 and 26).

### Next step

Keep form 27. Look for a spelling of the scan or of the two facing tests that changes the edge loop header (242) by one or two percent, and check it with the slot
order before compiling. A simulation of the triangle loop's colouring does not exist yet and would show whether the same change also gives r7, r5 and r8.

## Round 43, 2026-12-26 (r43-w2): five attempts, 28 to 32 (32 in total); parked

`PhysicAttributesAddCollisionShapes.patch` is now form 32 and applies to the present unit with `git apply`. Form 27, rebuilt first, gave the recorded
result. All forms were measured on the object file of the whole unit, not linked.

| Form | Change | Bytes | Different | Same shape |
| --- | --- | --- | --- | --- |
| 28 | form 27, search loop with an int index, first vertex with an unsigned sum `triangle + corner` | 1,884 | 1,135 | 767 (same code as 27) |
| 29 | form 28, first vertex through `cornerPosition`, facing test written per component, `delta` and `position` written out again where used | 1,896 | 1,303 | 727 |
| 30 (diagnostic) | form 28 with `cornerPosition`, the velocity read twice, and 12 invented arithmetic steps, evaluated twice and subtracted | 1,884 | 1,118 | 768 |
| 31 (diagnostic) | form 30 with 13 invented steps | 1,884 | 409 | 800 |
| 32 (**kept**) | form 28 with `cornerPosition` only | 1,884 | 1,135 | 767 |

**Forms 30 and 31 are not candidate source.** They add `probe(vertex) - probe(vertex)` to `count`, where `probe` is a chain of multiplications and
additions made up for the experiment. It is always zero and leaves no instruction. Its only purpose was to release a chosen number of SSA names, to test
the explanation below. Nothing in retail suggests such code, so form 31 is not saved as a patch although it has the fewest differing bytes.
The number of steps was chosen by calculation and then corrected once (12, then 13).

### Findings

- Operand order (solved in form 32). The reassociation passes put `corner` first in every integer sum. A later fold puts the operand with the lower SSA version
  first, and only when it replaces an operand. The conversion of `corner` gets a higher version than that of `triangle` when it is made inside
  a function that is inlined late. The helper `cornerPosition` does this; the helper and its name are inferred. The second and third vertex must stay
  int sums with the remainder first.
- Registers of the triangle loop (cause supported by forms 30 and 31). In retail `pointA.x` shares a pseudo with `first.X`, and `pointA.y` with `second.Y`.
  In forms 27, 28 and 32 `pointA.x` shares one with `second.X`, so `first.X` takes r5 and pushes the corner and the triangle one register up. Both
  copies have the same frequency (97), and the order of the SSA versions decides. The versions depend on how many released names
  PRE can use again. With form 31 the PHI of `first.X` gets a low version again and `first.Y` a new one: the triangle is then in r7 and
  the base in r8 as in retail, and `pointA.x` is coalesced as in retail. Form 30, one step shorter, does not reach it.
- The number of names is therefore a real constraint on the source: retail's source must release about 28 more names than form 32 before the late SRA
  pass (measured with the statements of form 31, which also reads the velocity twice). Which statements release them is not known.
- Form 29: a facing test with an explicit vector per component is wrong. It computes the differences before the products, retail computes each
  product directly after its difference, as `dotProduct(lastPosition - first)` does.

### What is left in form 31, with the names corrected

- The corner is in r6 and the Z of the vertices in r5; retail has them the other way round. One edge component is spilled where retail keeps it in sl.
- Near-tied slots: `first.X` at 28 and the edge counter at 24 (retail 24 and 28), `this` at 56 (retail 48), and the three
  components of the normal at 100 (retail 92).
- The instruction order in the edge loop and in the wall polygon that follows from these.

### Next step

Look for ordinary source that is evaluated again and removed by the compiler (repeated member reads, further inlined helpers, vector copies), worth about 28 names, without
changing the code of form 32. Count the names per pass in the `-vops` dumps before compiling. Invented arithmetic as in form 31 would be a last resort, and marked as inferred. The slot order has to be
looked at separately; form 31 did not correct it. One attempt of the visit was not used because no form with evidence was at hand.

## Round 44, 2026-12-26 (r44-w3): three attempts, 33 to 35 (35 in total); parked

The saved patch stays form 32. Rebuilt first with `-vops` dumps it gave the recorded result (1,884 bytes, 1,135 different, 767 of the same shape).
All forms were measured on the object file of the whole unit, not linked. No match, no credit.

| Form | Change | Bytes | Different | Same shape |
| --- | --- | --- | --- | --- |
| 33 | form 32; `start` as `int`, a local `indices` for the index row of the search loop, both triangle edges declared with the other vectors in front of the loop, `pointA` and `pointB` as `glitch::core::vector2d<float>` with a constructor that clears them, body velocity read twice | 1,884 | 1,113 | 760 |
| 34 | form 33 without `indices` and without the edges in front; the normal from an inlined helper `triangleNormal(first, second, third)` | 1,876 | 1,286 | 698 |
| 35 | form 33 without `indices`; `s_cliffTriMap[start + t]` and `info->bodies[b]` read again at each use, `pointB - pointA` written out in the last two vertices | 1,884 | 1,115 | 765 |

None of them moves the triangle to r7 and the position base to r8. Forms 33 and 35 have fewer differing bytes than form 32, but fewer instructions of
retail's shape and no solved cause, so they are not saved.

### What decides the tie, step by step

- The pairs (`pointA.x`, `first.X`) and (`pointA.x`, `second.X`) have the same cost, 97. The version of the PHI that PRE makes for `first.X` in the edge loop is
  therefore compared with the version of the load of `second.X` (460 in form 32, 459 to 489 in the others). PRE makes that PHI
  late, so it is a new and highest name unless a released name is left for it. Retail needs a low name for `first.X` and a high or new
  name for `first.Y`, which PRE makes two names later.
- PRE takes names in a fixed order: one for each store (70), 57 representatives, then the names of the
  loads moved in front of the search loop (11 with the conversion of `start`, 10 without), then two for each component of `first`. In form 32 the PHI of
  `first.X` is the 29th name after the released ones run out, in form 33 the 7th, in form 34 the 27th, in form 35 the 20th.
- Released names come back last in, first out, so the last ones that PRE gets are those that `fre1` and `copyprop2` released first. Enough names
  are not sufficient: the list decides whether a certain surplus gives a low name for X and a high one for Y. The list can be read from the "Created
  SSA_NAME representative" lines of `088t.pre`, from the end.
- Names that disappear before the late inlining (pass 041) do not count. Extra vectors that are split in the early SRA pass, and copies of
  plain locals, give nothing. What counts: repeated memory reads in the function body (removed by `fre1`), and stores to vectors that stay in memory
  until the late SRA pass (`pointA`, `pointB` and the two edges: one name for each cleared component).

### Findings

- **Memory partitions.** The dump `058t.alias` prints a limit of 500 virtual operands. In forms 32, 33 and 35, `second` is a partition of its own as long as
  the total stays below that limit (466 and 481 in forms 32 and 33). In form 35 the total with `second` apart would be about 506, `second` joins the common
  partition, and about 12 names are lost. An indirect read costs about five operands, a direct read one. Reading `info->bodies[b]` again is
  therefore a bad source of names. This explains why form 35 gains less than it adds.
- The local `indices` gives 13 names or so, the most of all single changes, but it is refuted. Retail's literal pool has
  `MATERIAL_TYPE_CLIFF` in front of `s_heightmapIndex`, as in form 32. With the local the two are exchanged, because both loads are expanded
  inside one address expression. The loads in front of the search loop are therefore probably moved there by PRE from inside the loop, as in form 32.
- The normal must be computed in the function itself. The helper of form 34 changes the code of the three vertices and gives no names.
- The search loop does not end with a value known to be 3 before PRE: PRE would then insert the two remainders on one edge only,
  and retail computes them behind the join.
- Clearing constructors for `pointA`, `pointB` and the edges, and `start` as `int`, do not change the size, and they fit the West Coast Hustle source
  (two-dimensional vectors, vectors in front of the loop). Nothing in retail proves them.

### Next step

From form 35 without the repeated `info->bodies[b]`, about 10 more names are missing, with a total of virtual operands that must stay at or
below 500 (estimate: 496). A calculation of the remaining ordinary repeated reads (body position written out where it is used, velocity) gives about 5, so
no form was compiled for it. Look for a cause that gives names without memory reads: another vector that stays in memory until the late SRA pass,
or a different source of the late inlined edge code. The other way, a higher version for the load of `second.X`, needs that load to be created by the late SRA pass or by PRE,
and no source for it is known. Slots were not looked at in this round.

## Round 45, 2026-12-26 (r45-w1): five attempts, 36 to 40 (40 in total); parked

The saved patch stays form 32. Rebuilt first, it gave the recorded result (1,884 bytes, 1,135 different, 767 of the same shape). All forms were measured
on the object file of the whole unit, not linked. No match, no credit. This visit questioned the structure instead of refining it.

| Form | Change | Bytes | Different | Same shape |
| --- | --- | --- | --- | --- |
| 36 | form 32; the scan of the 12 bodies in an inline helper `hasBodyAt(info, position)` with separate returns, `found` set by the caller | 1,880 | 1,188 | 687 |
| 37 | form 36; the helper takes `pointA` and divides by 100 itself, meant to make it large enough for late inlining | 1,880 | 1,188 | 687 |
| 38 | form 32; `for (i = 0; !found && i < m_infoCount; ++i)` in place of the `break` behind the inner loop | 1,884 | 1,282 | 530 |
| 39 | form 32; `pointA` and `pointB` as `vector3df`, set by plain copies (`pointA = second; pointB = first;`) | 1,884 | 1,135 | 764 |
| 40 | form 39; both triangle edges declared with the other vectors, `start` as `int`, `const vector3df delta = pointB - pointA` | 1,884 | 1,136 | 760 |

### The inferred parts of form 32 and whether their reasons still hold

- **`found` flag with a `break` behind the inner loop: holds.** It gives `m_infoCount` r9 and the address of `direction` fp. With a bool helper (36, 37) `vrp1`
  threads the return value, the block that compares `i` with `m_infoCount` keeps 277 instead of 1,255, `m_infoCount` becomes too cheap and `this` takes r9. With the flag in the outer
  condition (38) that block has 722, and `m_infoCount` goes to the stack.
- **The bool helper from `arrange` and `isIntersectingZ` does not carry over by itself.** Both sizes of it were inlined before the profile pass, so it has no estimates
  of its own. The unit has `-finline-limit=72`. The inliner dump of form 32 shows the late inlining of `getCliffEdge` as a function called once, with 53 insns; the limit for a single inline function should be 36
  (calculated from the flag, not read from a dump). Two divisions do not reach it.
- **`getCliffEdge` with the edge by reference: holds in effect.** The edge loop has to be much more frequent than the triangle loop (see the inequalities below), so GCC did not recognise a loop of two
  rounds. The reference is one way to get that, not evidence for the helper itself.
- **`pointA` and `pointB` as `b2Vec2`: the reason is gone.** Plain `vector3df` copies give the same size and the same number of differing bytes. They are simpler, and the unused Z leaves no code. Nothing in retail decides between the two.
- **`cornerPosition`** was not questioned again; the operand order of the first vertex still needs it or something equal.

### Spill slots as a check of the frequencies

Slots are handed out by the sum of the block frequencies of all references (each divided by 10, at least 1), highest first, equal sums by the lower pseudo number. With C for the triangle block, E for the entry of the edge loop,
H for its header, S for the entry of the scan and D for the block behind it, retail asks for:

- edge counter at or above the address of `first`: `E + 4H` against `6C + E + 2.9H`;
- `this` at or above the address of `third`: `1.5C + D + 2S` against `3C + 1.5H`;
- the normal at or above the corner indices: `2.4C + D/2` against `E + H/2`.

Form 32 (C 44, E 13, H 242, S 194, D 56) has 97:97, 51:52 and 12:13. Its proportions are therefore almost right; two of the three fail by one unit of rounding. A script over all values of H with these proportions
finds only narrow windows, the first near 570. Two other proportions have wider ones: a neighbour test that is not tested a second time and passes 80 percent (H from 250 to 259, from 300 to 339, and nearly everything above 400), or 72 percent (278 to 279, 334 to 339, 375 to 379). These are estimates, not compiled forms. In addition E has to
be at least 10 (PRE), and the outer scan loop has to be at least 4 to 4.6 times H, so that `m_infoCount` is coloured before the address of `direction`. The present scan gives 121 at its entry in the profile pass, which would put H at 151 or 168
and E below 10. A scan with 200 to 270 at its entry and the same loop frequency would satisfy everything; no spelling of it is known.

### Released names

The PHI for `first.X` is the 29th new name in form 32, the 20th in form 39 and the 18th in form 40. In form 40 the total of virtual operands went over 500 again, `second` joined the common partition, and
most of the gain was lost (compare form 35). The count alone is not enough. When the PHI of `pointB.X` has a low version, as in forms 32, 39 and 40, the pair (`pointB.X`, `first.X`) is looked at first, so the version of
`first.X` must lie between the loads of `third.X` and `second.X` (428 and 462 in form 39, 441 and 475 in form 40). The names at the end of the free list of form 40 are 7, 292, 487 and 495; none of them fits.

### Next step

Start from form 32 or 39. Look first for a scan with 200 to 270 at its entry, together with a neighbour test that is not tested again behind the helper; that would settle the slots and change the released names at the same time.
Only then count names. The sixth attempt was not used, because no form with calculated support was left.

## Round 47, 2026-12-26 (r47-w2): six attempts, 41 to 46 (46 in total); parked

The saved patch stays form 32. Rebuilt first, it gave the recorded result. All forms were measured on the object file of the whole unit, not linked. No match, no credit.

| Form | Change | Bytes | Different | Same shape | Fresh names up to `first.X` |
| --- | --- | --- | --- | --- | --- |
| 32 | saved patch, for comparison | 1,884 | 1,135 | 767 of 835 | 29 |
| 41 | form 32; the scan of the 12 bodies in a helper `hasBodyAt(infos, index, point)` of 37 insns, inlined late, with separate returns | 1,892 | 1,392 | 544 | 13 |
| 42 | form 32; `int found` tested as `found == 1`; map entry read twice; scan with `infos[i].bodies[b]` written three times; body position and vertices written out | 1,892 | 1,364 | 560 | 20 |
| 43 | form 39; `do { } while (++b < 12)` in the scan; `int found`, `found == 1`; map entry read twice; body position and vertices 2 and 3 written out | 1,884 | 1,118 | 721 | 13 |
| 44 | form 32; `do/while` scan with the two divisions written in it; `start` as `int`; count read again from the table; map entry read twice; `m_body` through a local; body position and vertices written out by component | 1,896 | 1,396 | 712 | 1 |
| 45 | form 32; only the `do/while` scan and `int found`, `found == 1` | 1,884 | 1,117 | 724 | 29 |
| 46 | form 45; `start` as `int`; map entry read twice; `m_body` through a local; body position written out; no `delta`, `pointB - pointA` written out everywhere | 1,884 | 1,128 | 717 | 8 |

Forms 43 and 45 have slightly fewer differing bytes than form 32, but clearly fewer instructions of the same shape. That is why the patch was not replaced. Form 45 is a small edit of
form 32 and can be made again from the table. All of these spellings are inferred; none is proven by retail.

### Late inlining of the scan does not work (form 41)

A helper of 36 insns or more is inlined late and keeps estimates of its own, as expected. After late inlining, however, GCC builds the block frequencies of the whole function again from the edge
probabilities, scaled so that the hottest block is 10,000. Late inlining can therefore not raise or lower the scan as a whole; only edge probabilities count. The bool helper also keeps the known defect: `vrp1`
threads its constant return value, and the block that compares `i` with `m_infoCount` keeps 277 instead of 1,255.

### Spill slots are nearly solved (forms 43 and 45)

- `int found` with `found == 1` gives the neighbouring test behind the scan 72 percent instead of 50.
- `do { } while (++b < 12)` lowers the exit probability of the inner loop's own test and scales every block outside the scan by about 1.05.
- Calculated beforehand, both together satisfy all slot inequalities of round 45. Compiled, form 45 has the slots of retail from 68 to 108 as well as 40, 44, 48, 52 and 56, including `this`, `third` and the normal, which were wrong in form 32.
  Still wrong: 60 and 64 are exchanged (correct in form 43), 112 and 116 are exchanged, and the slots 24 to 36 are mixed because other values are spilled there.
- The block order stays that of retail in forms 43, 45 and 46. The order simulator reproduces the real order of forms 32, 42, 43, 45 and 46.
- Form 42 lost the order. In the simulator, giving form 42 the block sizes of form 32 changes the result, while putting back its frequencies one group at a time does not. The indexed scan also needs more registers. Keep `const PhysicInfo* const info = &m_infos[i]` and the local `body`.

### Released names

- The last column counts the names that PRE creates after the free list is empty, up to and including the PHI for `first.X`. That PHI must get a released name, so a form needs more released names than form 32 by at least this number.
- Form 44 misses this by a single name, with 483 virtual operands and `second` still in its own partition. It was reached with ordinary repeated reads.
- In form 44 the PHI of `pointB.X` has a high version (560, above the load of `third.X`, 455). Then any released version below the load of `second.X` (487) should do for `first.X`.
- What form 44 cannot keep are the divisions inside the loop: GCC does not move them out, and retail has them in front of the loop. Reading the count again also adds a test at the entry that retail does not have.
- Form 46 leaves these two out and drops `delta` in the length test. It misses 8 names, at 477 virtual operands, and the PHI of `pointB.X` is low again (7).
- Form 43 went over the limit: `second` joined the common partition (19 partitioned symbols), so its 13 is not comparable.

### New difference in forms 43, 45 and 46

From 0x94 to 0x254 these forms choose other registers than retail for the base of the triangle table and the corner coordinates; form 32 was right there. It appears in form 45, so it comes from the scan spelling or the 72 percent test, not from the name sources.
The cause was not determined.

### Next step

Start from form 45, whose slots are nearly right. First find in the register allocation dump why the triangle table base is no longer in r8 between 0x94 and 0x254, by comparing form 32 with form 45; the frequencies of these blocks rose by about 5 to 12 percent.
Then look for about 8 more released names on top of form 46 within 500 virtual operands, without divisions in the scan. Do not compile the forms 41 to 46 again.

## Round 48, 2026-12-26 (r48-w4): six attempts (52 in total); parked

Forms 32 and 45 were rebuilt first with dumps, as the task allowed, and gave the recorded results. All forms were measured on the object file of the whole unit, not linked. No match, no credit.

| Form | Change | Different | Same shape |
| --- | --- | --- | --- |
| 47 | form 46; `pointB` declared before `pointA`, both `vector3df` set by plain copies | 1,131 | 714 of 835 |
| 48 | form 46; `pointB` declared before `pointA`; `getCliffEdge` takes `corner` and `face` by reference; the search counts with `k` and `const int corner = k`; `m_body` read twice, no local | 592 | 757 |
| 48 again | the same source, compiled a second time only for the detailed coalescing dump | 592 | |
| 49 | form 48; `pointA` declared before `pointB` | 449 | 775 |
| 50 | form 49; `found` as `bool` tested as `if (found)`, `do/while` kept; `deltaX` and `deltaY` computed before `width` and used in the length test; `velocity.y` read into a local first; `infos[slot]` in the last loop | 925 | 738 |
| 51 | form 50; the `info` reference in the last loop again | 389 | 800 |

All six have 1,884 bytes. The second compile of form 48 broke the rule against compiling a form twice, so it is counted as an attempt. Form 47 went over the limit of 500 virtual operands (19 partitioned symbols).
Form 48 was not simulated before it was compiled as far as the kept records show. Forms 49 to 51 were calculated from dumps first: 49 from the coalescing list, 50 and 51 from the block order simulator and counted names.

### Form 32 was not right between 0x94 and 0x254

Round 47 says so, but retail has the triangle in r7, the corner in r5, the vertex pointer in r6 and the table base in r8; form 32 has r8, r7, r5 and r6. The first cause was `first.X`, which in retail shares its variable with `pointA.x` and does not
take a register there.

### Released names (solved)

- Wanted are the pairs `pointA.x` with `first.X`, `pointA.y` with `second.Y`, and `pointB.x` and `pointB.y` with `third`. Pairs of equal cost are joined in the order of their version numbers. The PHI of `first.X` therefore needs a version below the load of
  `second.X`, and the PHI of `first.Y` one above the load of `second.Y`.
- Forms 48, 49 and 51 have this: the PHI of `first.X` is version 20, that of `first.Y` 692 or 686, and `second.X` is 485 or 479. The window is two names wide. Form 50 had two or three names more and lost it.
- With `pointB` declared first (48), the detailed dump shows `pointB.x` joined with `first.X` instead. The declaration order is `pointA, pointB`.
- The estimate of form 51 is 367 loads and 130 stores with 18 partitioned symbols, so there is almost no room for further memory reads.

### Block frequencies behind the scan

- Retail's order of the last blocks (min/max arms at 0x570 and 0x71a, the store into `bodies` at 0x726) needs the block of the wall polygon at frequency 1. The 72 percent test `found == 1` makes it 2. Round 47's statement that forms 43, 45 and 46 keep retail's
  order is wrong for these blocks. `bool found` with `if (found)` gives the right order, together with the `do/while` scan.
- The same change puts the slots 112 and 116 right.
- The two deltas are computed before `width`: retail subtracts at 0x49a and 0x4a4 and reads `m_infoCount` at 0x4ac.
- Reading `velocity.y` first makes SRA load `x` before `y`, as in retail. The local `velocityY` is steering, taken from a comment in the West Coast Hustle source.

### The register of `second.Y` (0x13e), solved in form 51

The priority in loop 1 is cost / (conflicts left + 5 hard registers + 1), rounded down; this reproduces every value checked. The address of `third` must be pushed while its priority is 2. That happens only if the face offset (cost 200) has at most 60 conflicts
left at that time; it had 62 in forms 45, 49 and 50. The lower frequency behind the scan removes two of them.

### What is left in form 51

- Corner r6 and `first.Z` r5; retail has them the other way round. `first.Z` has priority 37, the corner 33. In form 49 the corner had 42 (cost 424 instead of 400), because the triangle loop was more frequent (49 instead of 46). Retail seems to need that
  frequency and the low one behind the scan at the same time.
- The difference stored at 0x1c6 (`third.X - second.X`) is spilled to slot 60; retail keeps it in sl.
- The slots 24 and 28 are exchanged, 60 and 64 are exchanged, and the normal is at 100 to 108 instead of 92 to 100, with the two corner offsets at 92 and 96 instead of 104 and 108.
- In the scan, the byte offset has r5 and the body r4; retail has them exchanged. This holds in every form so far. The body has the higher frequency sum (34,550 against about 33,200) and is coloured first. A higher frequency of the latch block, about 7,725 instead of 7,275, would turn it.
- `direction = (-Y, X, 0)`: retail loads X first. The vertices and the shape fields at 0x636 and 0x6b4 have the same loads and stores in a slightly different order.

All spellings are inferred except the position of the two deltas, which the listing shows. `velocityY`, the reference parameters and the separate `k` are steering.

### Next step

Start from form 51. Look for a scan whose latch is more frequent (a lower probability that the second comparison succeeds). That changes the scan registers and the scale of all other blocks, so calculate the corner's cost and the slot sums with it. Keep the number of
released names: a change of one name down is allowed, more is not. Do not compile the forms 47 to 51 again.

## Round 49, 2026-12-26 (r49-w4): six attempts (58 in total); parked

Form 51 was rebuilt first with dumps and gave the recorded result. All forms were measured on the object file of the whole unit, not linked. No match, no credit.

| Form | Change | Size | Different | Same shape |
| --- | --- | --- | --- | --- |
| 52 | form 51 with three small load order changes (below); the scan test as `if (x != ... \|\| y != ...) continue; found = true; break;` | 1,908 | 896 | 545 of 835 |
| 53 | the same load order changes; the scan test as in form 51, followed by a trailing `continue;` | 1,888 | 916 | 679 |
| 54 | form 53 with an unused label `nextBody:;` instead of the `continue` | 1,888 | 290 | 805 |
| 55 | form 54 without the local for `direction.X`; the corner search as `int k = 0; do { ... } while (++k < 3)` | 1,884 | 993 | 683 |
| 56 | form 55 with `corner` as the counter itself, no separate `k`, and passed to `getCliffEdge` by value | 1,888 | 234 | 812 |
| 57 | form 56 with `const int index = triangle + corner;` in the search loop | 1,888 | 230 | 812 |

The load order changes of form 52 are `massData.center.Set(0.0f, 0.0f)` in the constructor of `b2BodyDef`, `vertices[1].x` and `.y` assigned one by one, and a local for `direction.X` before the direction is turned. The third one was dropped again in form 55.

### Simulations before the compiles

- 52 and 53 were calculated with the block graph of form 51 left as it was. Both calculations were wrong: in 52 jump threading left the latch at 2,425, and in 53 the `continue` made the entry of the scan four times as frequent and moved `i` in front of `position.y`.
- 54 was calculated with the latch at 9,409, which is what it got. The new spill of `second.Y` was not foreseen.
- For 55 the pushes of the register allocator were replayed from the dump. The replay gives the order of all 95 to 110 potential spills in forms 32, 45, 49, 51, 53, 54, 55 and 56. It predicted the frequencies of the search loop, but the released names were not counted, and
  they moved: five names too many.
- 56 was calculated from the count of released names (5 or 6 fewer than form 55; it got 6). 57 was calculated from the order in which PRE inserts its expressions. Both came out as expected.

### Solved

- **Scan offset r4 and body r5.** The latch needs a frequency of at least about 7,725. Jump threading leaves a copy that merges with the latch and lowers it to 7,275. GCC does not merge a block that begins with a user label, so the label keeps 9,409. The label is steering, not evidence of
  the original source.
- **Corner r5 and `first.Z` r6.** The corner needs a cost of 424 instead of 400, so the second block of the search loop must have a frequency of 120 or more. The `for` loop gives 117, the `do/while` loop 122, because its exit test is predicted from three iterations and not from four.
  Nothing behind the loop changes its frequency. This is also the spelling of the scan loop.
- **Released names.** The `do/while` adds a PHI for the counter and leaves five names too many. Without the separate `k` and with `corner` by value six names fewer are created, and the window for `first.X` and `first.Y` is met again. The two inferred parts `const int corner = k` and
  the reference to `corner` are therefore gone.
- **`second.Y` in r9.** The local for `direction.X` doubles the cost of that load (80 instead of 40). It is then pushed later and leaves the face offset one conflict more than the 60 that are allowed. Without the local the register is right.
- **Operand order at 0x11a and 0x162.** GCC puts the operand with the lower version number first. With the index in its own local, the conversion of `triangle` is inserted before the load of the table and gets a high number.

### Effect on the other functions of the unit

Between forms 51 and 57 only this function and `FillPointsFromZone` (0x2aff18) change. With forms 51 and 55 in the unit `FillPointsFromZone` differs from retail in 24 bytes (registers and the order of two stores); with 52, 53, 54, 56 and 57 it keeps its retail bytes. The cause was not
determined. A form that is put into the unit must be checked against that function too.

### What is left in form 57

1. `third.X - second.X` at 0x1c6 is spilled to slot 60; retail keeps it in sl. Its priority is 96 / (27 + 5 + 1) = 2. With 26 conflicts left it would be 3, it would be pushed after the products of the cross product, and it would get sl while they get r9, as in retail. This also exchanges
   the slots 60 and 64: with this value in the slot of `pointB.y` the sum of that slot is 51 against 48, without it 39 against 48.
2. The slots 24 and 28. `pointA.x` and the edge counter both have the sum 101, and the lower register number comes first. The way the short-lived values are shared between the two slots in retail shows that the edge counter comes first there, so its sum must be higher than that of
   `pointA.x`. Round 48 did not see this.
3. The slots 92 to 108. The normal and the two corner offsets all have the sum 13; retail needs the normal higher, or with lower register numbers.
4. `width` in the edge loop (r4 in retail, copied to sl only at 0x528), and `deltaX` and `deltaY` (r6 and r5 in retail, r5 and r6 here). The loads at 0x416 to 0x424 and 0x47e differ in order. The cause was not determined.

A search over the block frequencies (one or two branch probabilities changed at a time, values that GCC's predictors give) found no setting that satisfies points 2 and 3 together with the block order and the corner. The remaining difference is therefore probably in the number of references or
in the register numbers, not in the probabilities.

The spellings are inferred. `nextBody:;`, `velocityY`, `index` and the reference to `face` are steering and are marked in the patch.

### Next step

Start from form 57. For point 3 try `normal` as a named variable that is split late, as `pointA` is; its parts would then get lower register numbers than the offsets. Count the released names first: form 57 has 224 free names before PRE. By the calculation one more still fits the window, one fewer does not.
For point 1 look for one conflict less on the difference at 0x1c6. Do not compile the forms 52 to 57 again.

## Round 51, 2026-12-26 (r51-w1): four attempts (62 in total); parked

Form 57 was rebuilt first on the base that holds the matched `UpdateManagedBroadPhase`. The patch applies cleanly and the result is unchanged: 1,888 bytes, 230 different, 812 of 835 instructions of the
same shape. With the patch in the unit, `UpdateDynamicCollisions` differs from retail in 2 bytes; with forms 59 to 62 no other function of the unit differs. No match, no credit. The patch in this folder is still form 57, which has the fewest different bytes. All forms were
measured on the object file, not linked.

| Form | Change | Size | Different | Same shape |
| --- | --- | --- | --- | --- |
| 59 | form 57 without the helper: the switch in the loop, the arm of edge 0 (`default`) first, `continue` in both arms; the loop limit in a static variable that is never written, so that GCC does not see two rounds | 1,884 | 1,093 | 746 |
| 60 | form 59 with `bool valid = false;`, `valid = true;` in the arms when the neighbour is no cliff, and `if (!valid) continue;` after the switch | 1,884 | 751 | 796 |
| 61 | form 57 with the arm of edge 0 first; the helper also computes the position after the switch and returns it in a `b2Vec2&` | 1,884 | 1,096 | 648 |
| 62 | form 61 with the position returned in two `float&` | 1,880 | 978 | 772 |

### Confirmed by these forms

- **Block order.** Retail's order of blocks before reload is: loop header, arm of edge 0, its copies, arm of edge 1, its copies, position, scan. Reload hands out r0 to r3 in turn along this order. Form 57 has the arm of
  edge 1 first, and jump threading moves the position block to the end. With retail's order (form 60) the registers of the loads at 0x416 to 0x41e are right, and `deltaX` and `deltaY` get r6 and r5 as in retail.
- **What moves the position block.** When all edges into the block that tests the helper's result are threaded, GCC keeps that block for the target of its first incoming edge and puts a copy for the other target at the
  end (form 57 and form 60 show the two cases). A copy that is merged with the position block takes it along. If the helper has a statement after its switch (forms 61 and 62), the copy is merged into that statement's block, and the position stays in place.
- **Frequency of the position block.** In form 60 it becomes the frequency of one arm (91), because each arm has its own success edge. In forms 61 and 62 it is the sum of both (203).
- **Slots 92 to 108.** With the neighbour tests in the function itself (form 60) the two corner offsets are older than the parts of the normal, and all five slots are as in retail. With the tests in a helper that is inlined
  late they are newer and come first.
- **Slot 60, `third.X - second.X`.** The value has 41 conflicts in the list of the allocator, the same ones in forms 57 and 60. Among them are four constants that GCC moves out of the loop: the integer 0 twice and 0.0f twice, the second 0.0f as a copy of the first.
  One of these four less would give the priority retail needs. This is a deduction; no form has shown it.

### What contradicts each other

From a calculation of the slot sums, retail's slot order needs a header of about 253, a position block of about 190 to 199 and the offsets older than the normal.

- The tests in the function itself give a pass probability of 0.72, so 182 at most: `this` then sorts behind the addresses of `third` and `second`.
- The tests in the late helper give 0.80, so 203: `pointA.x` and the edge counter tie at 101, and the offsets are newer than the normal.
- A mean of 0.76, one arm with each probability, satisfies every slot in the calculation. No source that gives it was found.

### Released names

| Form | First.X PHI | First.Y PHI | Wanted |
| --- | --- | --- | --- |
| 60 | 686 | 102 | below 321, above 324; two names fewer before it would give 102 and 409 |
| 61 | 706 | 708 | below 438, above 441; eight or nine more reusable names are needed |
| 62 | 423 | 427 | below 437, above 440; about twelve fewer are needed |

In form 61 the position is split late and takes names. In form 62 the two variables get PHIs in every enclosing loop, which are released again. This also makes the top of the function differ in forms 59, 61 and 62, because `pointA.x`
and `pointA.y` then share the wrong registers and slots.

### Next step

Look first for a source of the 0.76, or for another block layout that gives a position block of 190 to 199 with the tests in the function itself. Then correct the names, starting from form 60 (two too many). After that the
order of `direction.X` and `direction.Y` at 0x47e and the constant at slot 60 remain. The static variable of forms 59 and 60 and the helpers of forms 61 and 62 are inferred. Do not compile the forms 52 to 62 again.

## Round 52, 2026-12-26 (r52-w3): no attempt (62 in total); parked

Form 57 was rebuilt first on the base that holds the matched `ShouldCollide` and `UpdateManagedBroadPhase`. The patch applies cleanly and this function is unchanged: 1,888 bytes, 230 different, 812 of 835 instructions of the same
shape. What changed is the neighbour that reacts: `GetRandomDestination` now differs from retail in 4 bytes, and `UpdateDynamicCollisions` no longer differs. Without the patch neither does. Measured on the object
file, not linked. No match, no credit.

Everything below is calculated from the kept dumps of forms 57, 59, 60, 61 and 62, with the slot model of round 51 and the block order simulator. Nothing of it was compiled.

### The tests that lead into the position block

There are two arms, each with one test, `neighbour >> 13 == MATERIAL_TYPE_CLIFF`. Both sides are values read at run time, so there is no pointer test and no comparison with a constant. The only other test is that of the flag or helper result.

| Place of the test | Heuristics | Passes |
| --- | --- | --- |
| in the function, `continue` in the arm (form 59) | not equal 72, continue 50 | 72% |
| in the function, flag set in the arm (form 60) | not equal 72 | 72% |
| in the late helper, `return false` (forms 57, 61, 62) | not equal 72, early return 61 | 80% |
| in the late helper, early return on both edges | not equal 72, early return cancels | 72% (expected, not seen in a dump) |
| result of the flag or helper | none or continue | 50% |

Other combinations inside 74 to 78 percent exist only on paper: 61 with 67 (constant return) is 76, but it needs a test without the "not equal" estimate and a returned constant other than 0 and 1; 85 against an early return is 78, but it needs a pointer test.

### What the slot model says about them

- **One arm at 72 and the other at 80 percent** satisfies every slot with a header of 251 to 253 and a block of 63 behind the scan, if the offsets are older than the parts of the normal. 72/72 leaves `this` at 50 against 52 for the address of
  `third`; 80/80 leaves the edge counter at 101 against 101 or 102 for `pointA.x`.
- **A switch with a third, empty way** (`case 0`, `case 1`, no default) has a mean of 74 to 81 percent, but the arms then have only a third of the header. The slots 40/44 and 76/80 are wrong for every estimate. Ruled out.
- **Unequal arms** (an `if (edge == 1)` at 28 percent, or 33, 39, 61, 72) violate the order for every header from 140 to 329. The two arms have 50 percent each.
- **The test directly in the loop** (form 59) satisfies every slot only for a header of 194 to 198 with a block of 63 behind the scan, that is about 142 at the entry of the scan. The present scan gives 127. Form 59 therefore misses
  slot 48 (`this` 36 against 37) and slots 112/116 (6 against 7) by one unit each. The spellings of the scan calculated so far give 121, 126, 127, 133, 134, 139, 146 and 151. 139 would leave only 112/116 wrong, but needs 4.5 percent on one exit
  of the inner loop and 3 percent on the other, which GCC does not do: it divides the estimate by the number of exits.
- **Block order does not decide.** With the graph of form 60 the simulator gives the same order for a position block of 182, 192 and 203 and for both ways of dividing 72 and 80.

### Why 72 and 80 percent could not be put into a form

- The 80 percent exist only in a function that is inlined late. There the offsets are new names, and the parts of the normal have low versions because they are loaded before the late inlining. A higher version gives a lower pseudo number, so
  the offsets come first in slots 92 to 108. `normal` as a named variable does not help by itself: `fre1` replaces its reads by the values that were stored, which have the low versions.
- A late helper in which the first arm has its own `return true;` should have 72 and 80 percent, because GCC predicts an early return on both edges of that test and on one edge of the last one. This is a deduction from GCC's rule. Each arm then
  has its own success edge, however, and the position block keeps the frequency of one arm (about 91 to 101), as in form 60. For the full frequency both arms must share one success edge with a statement behind it, and then both tests have the same estimate.
- In the function itself no heuristic but "not equal" and `continue` applies to these tests.

So no form was found in which all three conditions hold: tests in the function, a shared success edge, and a mean of 76 percent. No form was compiled, because each candidate is already known to miss at least one slot.

### Released names

- Form 60 needs two names fewer before the PHI of `first.X`: the next ones on the list are 102 and 409, which fit (below 321, above 324).
- Form 59 has 441 and 439. It needs a version below 316 and one above 319. By the order in which PRE takes the names, about four fewer in front would give 58 and one of 529 to 533. This position in the list was read from the new names of form 59, not proved.
- In both forms the eight names of stores removed by `dse1` and the 15 or 16 copies removed by `dce2` are released late and are therefore taken early.

### Not reached

The order of `direction.X` and `direction.Y` at 0x47e and the lifetime of `width` were not looked at, because the choice between the structures of forms 57, 59 and 60 comes first.

### Next step

Look for a scan with about 142 at its entry and 63 behind it, for the structure of form 59. That structure is the simplest one: no helper, no flag, the arms in the order of the listing and `continue` in each, as in the matched West Coast Hustle source. Its names are
then four too many. If no such scan exists, look for something that lowers the versions of the two offsets in a late helper, or that raises the sum of `this` by two in form 60. Do not compile the forms 52 to 62 again.

## Round 53, 2026-12-26 (r53-w2)

### Calculated before the first compile

- **The plain `goto` of West Coast Hustle.** It was not among the spellings of round 52 (121 to 151 are all scans with a `found` flag). An edge that leaves both loops gets the 3 percent of the inner loop, not the 4.5 of the outer one
  (seen in the dump of form 20). The scan is then entered at about 207 with two nested comparisons and at 331 to 353 when the comparison is kept in a flag; the block behind it has 62. Neither is 142.
  With nested comparisons the second one has 3 percent instead of 50, and the simulator then puts the rest of the scan in line in place of the end of the edge loop. Retail does not have that order. So the inner loop needs a flag or a stored result.
- **The window is wider than round 52 said, and it can be met without changing the scan.** 142 or 143 at the entry fits with 60 to 69 behind the scan. With the present 127 at the entry every slot fits if the edge loop is entered from the
  triangle block with a probability of 0.24 to 0.26 instead of 0.2875. Two tests at 50 percent give 0.25: the test of the body and the velocity joined with `&&`, so that GCC stores the result.
- **Slot 48.** The block behind the scan has 59 in form 59 because the final test of `found` is threaded. With `if (found) goto nextEdge;` in the loop over the bodies' owners there is no such test, and the block has 65. That gives `this` 37, as much as the address of `third`.

| Structure, from form 59's own references | `this` / `third` | 112 / 116 |
| --- | --- | --- |
| form 59 (these sums agree with its dump) | 36 / 37 | 6 / 7 |
| joined body test | 36 / 37 | 7 / 7 |
| `goto` from the outer scan loop | 37 / 37 | 6 / 7 |
| both (form 63) | 37 / 37 | 7 / 7 |

Prediction for form 63: retail's slots from 32 to 120, block order as in form 59. The released names were not predicted.

### Form 63 and the prediction for form 64

Form 63 (1,888 bytes, 749 different, 752 of the same shape) has the calculated frequencies (triangle block 39, edge loop entry 11, header 176, scan entry 127, block behind it 65) and a PHI of `first.X` at 78 and of `first.Y` at 540.
One frequency was not foreseen: the block that counts `i` has 300 instead of 1,313. `found` was declared inside the loop, so all three edges into its test carry a constant, `vrp1` threads all of them, and the block that stays
keeps the frequency of the first edge. `m_infoCount` is then too cheap for a register and `this` takes one. In form 59 `found` is declared in front of the loop. Its value is then not a constant for `vrp1`, only one edge is threaded, and the
test is removed in `dom1` with the block at 1,313.

Prediction for form 64 (form 63 with `found` declared in front of the loop): 1,313 in that block, `m_infoCount` in a register, `this` in slot 48. The operand order of the first velocity product (0x2c6) stays wrong; it comes from the joined condition.

### Form 64 and the prediction for form 65

Form 64: 1,880 bytes, 987 different, 640 of the same shape, but the slots from 40 to 124 are all as in retail, `m_infoCount` has a register and the block that counts `i` has 1,313, as predicted. What is wrong is one released name: the PHIs of `first.X` and
`first.Y` get 58 and 79 in place of 79 and 541. `pointA.y` then shares a variable with `first.Y` as well, the copy at 0x468 is gone, and with it the block that holds it; that moves the end of the triangle loop in front of 0x46c. The extra name comes from
`found`: in front of the loop it leaves two PHIs that are released (76), in the loop one (form 63).

Prediction for form 65 (form 63 with an unused label in front of `++i`): names as in form 63 (78 and 540), the block that counts `i` at 1,313, slots as in form 64, block order as in form 59. Left: the operand order at 0x2c6.

### Form 65 and the prediction for form 66

Form 65: 1,888 bytes, 343 different, 795 of 835 of the same shape. Everything predicted came out: names 78 and 540, 1,313, every slot from 32 to 124, the block order up to the last blocks. What is left, with causes from the dumps:

1. **0x2c6** (operand order) and **0x478** (`count > i` in place of `i < count`). Both come from the joined condition. When `vrp1` threads it, the way out to the `continue` is the first edge into the test, so the entry of the edge loop is
   a copy at the end of the function. Its PHIs are released last, and the header copy of the scan gives the count one of these low names (126, below `i` with 164). In form 59 it gets 521.
2. **`second.Y` (slot 24, retail r9) and `width` (sl, retail r4 and sl only from 0x528).** The replay of the allocator's pushes agrees with the dump (95 of 95). `second.Y` has 27 conflicts left and needs 26. `width` has 31 and needs 30. The
   conflicts that both have in common are only `this`, the GOT and four vector addresses, and retail has slots for all six. So no common cause is known. (Corrected after form 66: an earlier version of this point blamed the four
   constants moved out of the loop. The replay leaves these four out, `a40` to `a43`, and still equals the dump, so they are not in the 27 or the 31.)
3. **0x47e**: `direction.Y` is coloured before `direction.X` and takes r3.
4. **The last two blocks** (0x71a, 0x726) are exchanged. The block that stores the body has frequency 1 (0.51), in form 59 it had 0 (0.4997). With 0 the simulator gives retail's order. It hangs on the block behind the scan: 64.8 now, at most 63.4 wanted.

Prediction for form 66 (form 65 with the body test as a flag that is set to true in the block, and form 59's local for the velocity): the same frequencies and names; point 1 right, because the first edge now leads into the edge loop. The other points stay.

### Form 66 and the prediction for form 67

Form 66: 1,872 bytes, 1,082 different, 672 of 835 of the same shape. The prediction was only partly right. Points 1 (0x2c6 and 0x478) and, not predicted, 3 (0x47e, `direction.X` first) came out. But PRE no longer makes the PHIs for
`first.X`, `first.Y` and `first.Z`, and the size and the registers go with them.

Cause, read from the dumps 063, 064 and 088: `vrp1` threads every way into the test of the flag. The block of the first edge is kept as the original, and the frequencies of the other threaded edges are taken off it. The other destination
gets a copy with the right sum.

- Form 65: the way to the `continue` is first. The entry of the edge loop is the copy: frequency 11, but a block at the end, whose names are released last (0x478 wrong).
- Form 66: the way into the edge loop is first. The entry stays in place, but keeps 3 of 11. PRE wants 10 on this edge.

So a flag that is constant on every way in cannot give both. Prediction for form 67 (form 66 with the comparison itself assigned to the flag, no other change): only the way without a body is constant and threaded. The entry of the edge loop is
then a block of its own that keeps its place and 10. The profile of pass 040 stays that of forms 65 and 66. PRE makes the three PHIs again, and 0x2c6 and 0x478 stay right. Not calculated: the numbers of the names, and whether 0x47e stays right.

### Form 67 and the prediction for form 68

Form 67: 1,876 bytes, 1,053 different, 639 of 835 of the same shape. Everything predicted came out: the entry of the edge loop keeps its place and 10, PRE makes the three PHIs, 0x2c6 and 0x478 are right, and so is 0x47e. What is wrong is the
pair of names again: the PHIs of `first.X` and `first.Y` get 57 and 252, both low, the same fault as in form 64.

The names can be counted (`pairs.py`). For each member PRE takes two names, first for the load, then for the PHI. Form 67 takes 439, 57 (X), 100, 252 (Y), 537, 535 (Z). `first.X` needs a low name and `first.Y` a high one. With one name less
released before PRE the PHIs get 100 and 537, with two less 252 and 535; both fit. With none or three less they do not. The same count explains forms 64 (58 and 79, wrong) and 65 (78 and 540, right).

The function writes `pointB.x - pointA.x` and `pointB.y - pointA.y` out again for `vertices[3]`, although `deltaX` and `deltaY` hold them. FRE turns the two into copies, and `dce2` (079) releases their names directly before PRE. Prediction for
form 68 (form 67 with `deltaX` and `deltaY` in `vertices[3]`, no other change): two names less, PHIs near 252 and 535, slots as in form 65, 0x2c6, 0x478 and 0x47e right. `second.Y`, `width` and the last two blocks stay wrong.

### Form 68 and the state at the end of round 53

Form 68: 1,876 bytes, 942 different, 773 of 835 of the same shape. The names came out as predicted (246 and 529, one low and one high), and 0x2c6 and 0x478 are right. Two predictions failed: 0x47e has `direction.Y` first again, and slots 24 to 36
are not those of form 65.

Most of the different bytes have one cause. The end of the triangle loop stands at 0x300 in place of 0x6ec, so everything behind it is displaced. The threading in `vrp1` takes the way without a body out of the test of the flag, and the test then
goes to the `continue` with 59.4 percent in place of 50. The block order follows the more likely way. The simulator replays the order of form 68 exactly. With only this split changed to 50 percent or less it puts the end of the loop
where retail has it, and with the block that stores the body at 0 as well, the last two blocks come out in retail's order.

| Form | Change | Size | Different | Same shape (of 835) |
|---|---|---|---|---|
| 63 | form 59 with a joined body test, `found` in the loop over `i`, `goto nextEdge` | 1,888 | 749 | 752 |
| 64 | form 63 with `found` in front of the loop | 1,880 | 987 | 640 |
| 65 | form 63 with an unused label `nextInfo:;` | 1,888 | 343 | 795 |
| 66 | form 65 with the body test as a flag set to true in the block | 1,872 | 1,082 | 672 |
| 67 | form 66 with the comparison itself assigned to the flag | 1,876 | 1,053 | 639 |
| 68 | form 67 with `deltaX` and `deltaY` in `vertices[3]` | 1,876 | 942 | 773 |

What the body test must give, from forms 65 to 68: the entry of the edge loop keeps its place in the block order (0x478), it keeps a frequency of at least 10 (PRE), and the way to the `continue` is not above 50 percent (the end of the triangle loop).
Form 65 misses the first, form 66 the second, forms 67 and 68 the third. No spelling that gives all three is known.

Left, besides that:

1. `second.Y` has 27 conflicts and needs 26 for retail's r9 (counted in forms 65 and 68). `width` has 31 and needs 30 (form 65). No common cause is known.
2. The block that stores the body has frequency 1 and needs 0.
3. 0x47e: right in forms 66 and 67, wrong in 65 and 68. The cause was not determined.

Next step, not tried: a spelling of the body test in which no way in is constant, so that `vrp1` threads nothing. Calculate the three conditions above before the compile, then the names with the count described under form 67.

Not done: no linked run of the unit, because no form matched. The effect of these forms on the other functions of the unit was not measured. The source of the unit is unchanged.

## Round 54, 2026-12-26 (r54-w2)

### Calculated before the first compile

The edge loop is entered from the triangle block (39) and needs three things: the ratio 0.24 to 0.26 (slots), its own place (0x478), and at least 10 (PRE). In addition the way from the product test to the `continue` must have at most 50 percent.
`vrp1` works by these rules, read from the dumps of form 65 (passes 063 and 064) and from the numbers of form 66: if every way into a test is threaded, the original block goes to the destination of the first incoming edge and has the frequency of
that edge. The new edge of a copy is appended before the old edge is removed, and the last edge then takes the place of the removed one.

| Spelling | Ratio | Ways into the flag test, in order | Entry of the edge loop | Way to `continue` | Result |
| --- | --- | --- | --- | --- | --- |
| two nested tests (form 59) | 0.2875 | no flag | in place, 10 to 11 | 50 | slots wrong |
| joined condition (form 65) | 0.25 | product true (9, `continue`); other two together (11) | copy at the end, 11 | 50 | place wrong |
| flag set in a nested block (form 66) | 0.25 | no body (3); product false (8); product true (8) | in place, 3 | 50 | too rare for PRE |
| flag gets the comparison (forms 67, 68) | 0.25 | only the way without a body is constant | in place, 10 | 59.4 | loop end wrong |
| positive form, `!m_body` or product not above 0, loop inside | 0.25 | product false (8); product true (8); no body (3) | in place, 8 | 50 | too rare for PRE |
| both height tests and the body in one condition | 0.50 | product true first | copy at the end | 50 | slots wrong |
| flag test at 39, 29 or 28 percent toward `continue` (call, early return, constant) | 0.305 to 0.36 | as forms 67 and 68 | in place | 46 or less | slots wrong |
| late helper with its own early return | 0.25 | as form 65 or 66, depending on its returns | as there | as there | wrong |
| joined condition that sets a named flag, flag tested by itself (form 69) | 0.25 | first test as form 65; second test: the loop (11), then `continue` (10) | in place, 9 to 11 | 50 | all three fit |

In the last row the condition gives two tests in a row. The first is threaded as in form 65. Its copy leads into the second test, whose first way is then the one to the edge loop, so the original block of the second test keeps its place. Whether the
copy's new edge is threaded in the same pass was not known; if not, 9 remains.

Prediction for form 69 (form 65 with that flag, `deltaX` and `deltaY` in `vertices[3]`, and the velocity from an inline helper that reads `y` first): the table's last row; slots as form 65. Names: the second test adds one released name between
those of the first test and of `retval.516`, so without the change to `vertices[3]` the PHI of `first.Y` would get a low name. With two names less `first.X` gets the name of the copied first flag (low) and `first.Y` about 538 (high).
0x2c6 right, because `velocity.x` takes an earlier (high) name than `velocity.y`. Not calculated: 0x47e. `second.Y`, `width` and the last two blocks stay wrong.

### Form 69 and the prediction for form 70

Form 69: 1,888 bytes, 245 different (343 in form 65), 795 of 835 of the same shape. The last row of the table came out in every point: both tests are threaded in the same pass, the entry of the edge loop keeps its place with 11, the way to the
`continue` has 50 percent, and the loop end is at 0x6ec. The names are 58 and 533, one low and one high. 0x478 is right.

One prediction was only half right. At 0x2c6 the operands are in order, but `y` is loaded behind the first product. The constructor of `vector3df` leaves a label behind it only where it is inlined directly into this function. That label ends the block with
the two loads. When the constructor stands in a helper that is inlined itself, the label is gone, and the load of `y` moves to its use.

Prediction for form 70 (form 69 with the constructor back in the condition and a helper that returns only the `b2Vec2`): both loads in front of the products, `x` with a high name from the inlined helper, so 0x2c6 to 0x2d4 as retail; frequencies, slots and
names as form 69.

### Form 70 and the prediction for form 71

Form 70: 1,888 bytes, 213 different, 801 of 835 of the same shape. This is the lowest number of different bytes so far (form 57 had 230). As predicted, 0x2c6 to 0x2fe are exact. The names are 251 and 539. What is left, by cause:

1. The block in front of the edge loop (0x302 to 0x322). Retail computes the offset of the second corner (slot 104) first, then the division, then the offset of `corner` (slot 108). Ours has the reverse order, as every form with the arm of edge 0 first (59 to 70).
   `lim` moves these values out in the order in which it walks the dominator tree. In form 57 the arm of edge 1 stands first, and this block is exact there, but the reload registers at 0x416 are not. So retail has the arm of edge 0 first in the block order
   and visits it last in the walk.
2. `second.Y` and slots 24 and 28 (0x13e to 0x1ca).
3. 0x47e, `width` and the last two blocks.

For point 1: a block that gets a new immediate dominator becomes the newest child and is visited last. That happens when an empty block in front of it is removed while the dominators are kept. In the arm of edge 0 the reads of `first` are the ones
that PRE replaces. If `pointB = b2Vec2(first.X, first.Y)` stands first in that arm, its own block (the constructor leaves a label behind it) holds nothing else, is empty after `dceloop1` (093), and is removed directly before `lim` (094).

Prediction for form 71 (form 70 with that statement first in the arm of edge 0): the order of retail in the block at 0x302, and with it the reload registers from 0x32a. Frequencies and the order of the blocks stay. The names should stay, because no statement is added.

### Form 71 and the prediction for form 72

Form 71: 1,884 bytes as in retail, 1,074 different, 743 of 835 of the same shape. The prediction for the block at 0x302 came true: `lim` now moves the offset of the second corner first, then the division, then the offset of `corner`, as in retail.
The prediction about the names was wrong. The name of `first.X` went from 251 to 423. It is then above the name of `pointA.x` (320), the two no longer share a register, and the scan and the triangle block get other registers.

The cause is counted, not guessed. `copyprop2` (062) releases the names of copies and `vrp1` (064) takes them again, the last released first. In form 70 it releases 74 names, in form 71 it releases 76: with `pointB` first, the subtraction reads `first.X` and `first.Y` through two
copies of `pointB`. So every name that `vrp1` takes afterwards moves by two places, and the result of the inlined compare gets 423 in place of 251. `dce1` releases it and PRE takes it for `first.X`.

So two copies fewer are needed behind the triangle block. `(corner + 2) % 3` is written twice (third corner, and arm of edge 1). The second one makes exactly two such copies (names 128 and 129, block 27 in 061). With one local variable for it they do not exist.

Prediction for form 72 (form 71 with `const int last = (corner + 2) % 3;` in front of `third`, used in both places): `copyprop2` releases 74 names; the name of `first.X` is about 249 and that of `first.Y` stays above 500, so the registers of form 70 come back; the block at 0x302 stays in
retail's order. Frequencies and block order do not change. The points `second.Y`, 0x47e, `width` and the last two blocks stay open.

### Form 72 and the prediction for form 73

Form 72: 1,888 bytes, 185 different, 806 of 835 of the same shape: the best form so far. The prediction came out in full. `copyprop2` releases 74 names, the names of `first.X` and `first.Y` are 249 and 537, the registers of form 70 are back, and 0x302 to 0x322 and
0x32a to 0x41c are as in retail. Left are `second.Y` (slot 24 and 28 exchanged), 0x47e with 0x4b6, 0x4e6, `width`, and the last two blocks. The two extra bytes are the literal pool's padding.

`second.Y` again, from the replay of the pushes: the threshold is met by one conflict less for `second.Y`, but also by one less for `edge1.Y` (19 when it is pushed, 18 needed) together with the others. Then `edge2.Z` (21) is pushed in front of `second.Y`, which has 26 left. `width` needs one less too.
All conflicts that these have in common have a slot or a register in retail, so there is still no source for it.

The last two blocks need the block behind the scan at 63.4 or less. Now it is 64.8, the sum of the ways out of the loop over `i`. In form 59 the flag was tested again behind the loop. That test is 50 percent of the scan's entry (126.7), which is 63.35, and the store of the body had 0.4997.
Forms 63 to 65 replaced it with `goto nextEdge` only to give the block that counts `i` its frequency, and form 65 found that the unused label does that by itself.

Prediction for form 73 (form 72 with `found` in front of the loop over `i`, `break` in the loop and `if (found) continue;` behind it, as in form 57): the block that stores the body gets 0 and the last two blocks change places as in retail; the block that counts `i` keeps 1,313. `found` leaves one name more for PRE
(form 64). In form 72 there is room for exactly one: the names would be 80 and 539, one low and one high. With two more they would be wrong. `second.Y`, `width` and 0x47e stay.

### Form 73 and the prediction for form 74

Form 73: 1,880 bytes, 995 different, 649 of the same shape. The frequencies came out as predicted: the block behind the scan has 63, the block that stores the body 0, the block that counts `i` 1,313. The names did not. `found` in front of the loop with a second test
behind it leaves three PHIs that `phicprop1` (076) releases, not one. PRE takes 418, 251 (X), 322, 60 (Y), 82, 252, so both PHIs are low. With three names less released they would be 82 and 541, with four less 252 and 539. Both fit.

The function computes `pointA / 100` again for the position of the body and `pointB - pointA` again for `vertices[2]`, although `position`, `deltaX` and `deltaY` hold them. FRE turns the four into copies and `dce2` (079) releases their names before PRE (143 to 226 in the list of 079).

Prediction for form 74 (form 73 with `position` for the body and `deltaX`, `deltaY` in `vertices[2]`): four names less, or three if the read of `position` leaves a copy; the PHIs are one low and one high; registers and slots of form 72; the last two blocks in retail's order. `second.Y`, `width` and 0x47e stay.

### Form 74 and the state at the end of round 54

Form 74: 1,888 bytes, 208 different, 812 of 835 of the same shape. The names came out as predicted (244 and 531) and the last two blocks are in retail's order. One prediction failed: slots 48, 52 and 56 are rotated. `this` has 56 and needs 48.
That accounts for most of the bytes that form 74 has more than form 72. A smaller part is r5 and r6 exchanged from 0x4a0 to 0x6a8.

| Form | Change | Size | Different | Same shape (of 835) |
|---|---|---|---|---|
| 69 | form 65 with the joined body test as a flag set in the block; `deltaX` and `deltaY` in `vertices[3]` | 1,888 | 245 | 795 |
| 70 | form 69 with the velocity read by value through a small function | 1,888 | 213 | 801 |
| 71 | form 70 with `pointB` first in the arm of edge 0 | 1,884 | 1,074 | 743 |
| 72 | form 71 with one local for `(corner + 2) % 3` | 1,888 | **185** | 806 |
| 73 | form 72 with `found` in front of the loop over `i`, tested again behind it | 1,880 | 995 | 649 |
| 74 | form 73 with `position`, `deltaX` and `deltaY` used again | 1,888 | 208 | **812** |

The main patch now holds form 72 (it held form 57, which is in the history of this file). `PhysicAttributesAddCollisionShapes-form74.patch` holds form 74.

**Solved in this round:** the body test, the entry of the edge loop, the block at 0x302 with the reloads behind it, 0x478 and, in form 74, the last two blocks.

**What is left:**

1. **`second.Y`** (0x13e to 0x1ca, slots 24 and 28; both forms). Pseudo 160 has cost 96 and 27 conflicts when it is pushed; it needs 26. The conflicts, by name: `this`, the GOT, the addresses of `first`, `second`, `third` and `direction`, `corner`, `triangle`, the index table, the position table, the two vertex
   addresses, `second.X`, `second.Z`, `third.X`, `third.Y`, `third.Z`, `edge1.Z`, and ten temporaries of the third vertex. Retail's listing has each of them, instruction for instruction, so none was found that is not alive in retail. A frequency of 40 for the triangle block would solve it as well (cost 128), but the slot model
   allows no such setting. There is a second way: the subtraction for `third.Y - second.Y` (335) is pushed with 19 left and priority 2. With 18 it would wait, `first.Z - second.Z` (333) would go first, and `second.Y` would have 26. That is a calculation from the push order, not tested with a form.
2. **`width`** (retail r4, moved to sl only at 0x528; both forms). 31 conflicts, needs 30. It shares only `this`, the GOT and the four addresses with `second.Y`. One long-lived value less would solve both, but retail has a slot or register for all six.
3. **0x47e**: retail loads `direction.X` into r3 and `direction.Y` into r2. In both forms `direction.X` is a potential spill and is pushed in front of the negated Y.
4. **Slot of `this`** (form 74 only). The sums of the slots are 37 for `second` and `third` and 36 for `this`; the order needs at least 37 for `this` (form 72 has 37 and the right order). The block behind the scan that reads `m_infoCount` has 59 there and counts 5; from 60 on it counts 6.
   At the same time the block after it has to stay at 63.4 or less for the last two blocks. Form 72 has 65 for both, form 74 has 59 and 63.

**Next step:** a spelling of the scan that gives 60 or more to the loop's exit and 63.4 or less to the block behind it joins forms 72 and 74. By this count it leaves points 1 to 3. Calculate it with the profile solver first.

**Compiler findings.** These come from the dumps, not from a match:

- `vrp1` (064) takes the names that `copyprop2` (062) released, the last one first. Each copy that a source change adds or removes behind the triangle block moves all later names by one. `vr.py`-style counts of 061, 063 and 064 predicted the names of form 72 exactly.
- `lim` moves invariants out of a loop in the order of the dominator walk. An arm whose first block becomes empty after `dceloop1` is visited last. This explains retail's order at 0x302 with the arm of edge 0 first (forms 71 to 74).
- When all ways into a test are threaded, the original block goes to the destination of the first edge and keeps that edge's frequency.

**Inferred source in the patches,** all marked there except the last two: the static `s_cliffEdgeCount`, the local `index` in the corner search, the flag for the body test, `bodyVelocity`, and the unused labels `nextBody:` and `nextInfo:`. The place of `pointB` in the arm of edge 0 and the local `last` were chosen for the compiler's
order and names as well.

Not done: no linked run of the unit, because no form matched. The effect of these forms on the other functions of the unit was not measured. The source of the unit is unchanged. Attempts: 6 in this round, 74 in total.

## Round 55, 2026-12-26 (r55-w3)

### Calculated before the first compile

A joint model of form 72 (`build/r55/joint.py`) takes the block frequencies and calculates all stack slot sums and all pushes of the allocator in the triangle loop and the edge loop. On the saved dumps it gives every slot sum and the whole push order (253 of 253 and 83 of 83).

Two statements of rounds 53 and 54 were wrong (this was calculated from the saved dumps):

- **0x47e was never right in forms 66 and 67.** They load `direction.X` first, but into r2, as form 72 does. The allocator gives the same order (X pushed in front of the negated Y) in forms 65 to 74. X has 13 conflicts when it is pushed. With 12 it is pushed behind the negated Y and gets r3.
- **`width` is decided in the edge loop, not in the triangle loop.** `width` and the product `deltaX * deltaX` have the same priority (5), cost (96) and number of conflicts (11). The lower allocno number is pushed first, and that is `width`; the product then takes r4. One unit more cost for `width` is enough.
  That happens when the two arms of the `width` choice count 6 units together in place of 5 (an estimate of about 50 to 53 or 62 to 69 percent in place of 73), or when the block behind the choice is below 60.

Prediction for form 75 (form 72 with the choice of `width` in a small inline function with an early return): 63.4 percent if the function keeps its own estimate, and then r4 for `width` and sl for the products from 0x4b4 to 0x528. If it is inlined before the estimates, the code is that of form 72.

### Form 75 and the prediction for form 76

Form 75: 1,888 bytes, 241 different, 801 of 835 of the same shape. The function was inlined before the estimates, so the choice keeps 73 percent and `width` keeps sl. The names of `first.X` and `first.Y` moved (79 and 539 in place of 249 and 537), which gives the additional differences.

Prediction for form 76 (form 72 with `m_infoCount > s_singleInfoCount`, a static that is never written, like `s_cliffEdgeCount`): no estimate, so 50 percent, arms of 32 and 32, 6 units together. `width` then costs 104, the product is pushed first, `width` gets r4 and the products sl; the code from 0x4b4 to 0x528
and the size (1,884) become those of retail. `second.Y`, 0x47e and the last two blocks stay. This is a test of the model with a steering static, not a proposal for the source.

### Form 76 and the prediction for form 77

Form 76: 1,884 bytes as in retail, **65 different** (185 in form 72), 807 of 835 of the same shape. The prediction came out: the arms have 32 and 32, `width` has r4, the products have sl, and 0x4b4 to 0x532 is as in retail. The names stay in place (106 and 539).
With both ways at 50 percent the block order takes the arm that is first in the source, so 200 stands in line and 300 at the end; retail has the reverse (0x4b0 `bgt`).

Prediction for form 77 (form 76 with the two arms exchanged, `<= ... ? 200 : 300`): 300 in line, 0x4b0 and the two literals as in retail, everything else as form 76. Left: `second.Y`, 0x47e, the last two blocks.

### Form 77 and the prediction for form 78

Form 77: 1,884 bytes, **62 different**, 810 of 835 of the same shape. As predicted, 0x4b0 and the two literals are right. Left are only `second.Y` (0x100 to 0x1fa), 0x47e to 0x48e and the order of the last two blocks.

By the model, `second.Y` needs only one unit (8) less cost for the address of `third` (590) or of `second` (592), or one unit more for the pointer `a` of the minimum. 0x47e needs 48 more for `direction.X` or at least 56 less for the GOT register in the edge loop.

Prediction for form 78 (form 77 with `if (i < m_infoCount) continue;` behind the scan in place of `goto nextEdge`): a comparison of two variables has no estimate, so the block behind the scan gets half of 126.7, that is 63.35, and the last two blocks change places as in retail. The test itself is threaded and leaves no code.
Not calculated: the frequency that the block at 0x47c keeps after the threading (60 or more is needed for the slot of `this`), and the names.

### Form 78 and the prediction for form 79

Form 78: 1,876 bytes, 851 different, 763 of 835 of the same shape. The frequencies are the ones that forms 72 and 74 could not give together: the block at 0x47c has 65 and the block behind it 63. The slot of `this` and the order of the last two blocks are as in retail.
What is wrong is the pair of names again: PRE takes 445, 447 (X), 82, 58 (Y), 540, 538 (Z), so X is high and Y low. With one name less released it would be 82 and 540, with two less 58 and 538; both fit. The arms of `width` are exchanged in this form (200 in line).

Prediction for form 79 (form 78 with `deltaX` and `deltaY` in `vertices[2]`, two names less, and the choice of `width` written `> ... ? 300 : 200` again): names 58 and 538, the registers of form 77, the last two blocks as in retail, 0x4b0 right. Left: `second.Y` and 0x47e.

### Form 79 and the state at the end of round 55 (five attempts of six, 79 in total); parked

Form 79: 1,880 bytes, 519 different, 780 of 835 of the same shape. The names came out as predicted (58 low, 532 high), so did the triangle loop, the slots, 0x4b0 and the order of the last two blocks. Two parts of the prediction failed:

- The block that fills the body definition (0x526 to 0x560) uses other registers and is four bytes shorter, which displaces everything behind it. Form 78 has the same fault, so the names are not its cause. The instructions before the allocator and the frequency (1) are the same as in forms 74 and 77, which have this block right. The cause was not determined.
- 0x47c to 0x492 and 0x4e2 to 0x508 use other scratch registers than form 77.

| Form | Change | Size | Different | Same shape (of 835) |
|---|---|---|---|---|
| 75 | form 72, choice of `width` in an inline function with an early return | 1,888 | 241 | 801 |
| 76 | form 72, choice of `width` against a static that is never written | 1,884 | 65 | 807 |
| 77 | form 76 with the arms exchanged (`<= ... ? 200 : 300`) | 1,884 | 62 | 810 |
| 78 | form 77 with `if (i < m_infoCount) continue;` behind the scan | 1,876 | 851 | 763 |
| 79 | form 78 with `deltaX`, `deltaY` in `vertices[2]` and the arms as in form 76 | 1,880 | 519 | 780 |

The low count of form 77 depends on `s_singleInfoCount`, a static that was added only to remove a branch estimate. The listing gives no evidence for it: retail compares with the constant 1 at 0x4ae, and any spelling that gives the two arms 6 units together would do the same. It is a finding about the estimate, not about the source, and must not go into the source as it is. Form 72 (185 different) is the best form without it.

Left in form 77:

1. `second.Y` (0x100 to 0x1fa). In the model one unit (8) less cost for the address of `second` or `third`, or one unit more for the pointer of the minimum, or one conflict less for one of about 35 registers, is enough.
2. 0x47e to 0x48e. `direction.X` needs 12 conflicts and has 13. In the model that takes 32 more cost for it, or the GOT register pushed in front of it (64 less cost).
3. The order of the last two blocks. Forms 78 and 79 have it, form 77 does not.

Next step, not tried: find why the definition block changes between form 74 and form 78 (compare the colouring of the outer region in the two dumps), then a natural spelling of the `width` choice with an estimate of 50 to 53 or 62 to 69 percent.

The main patch now holds form 77 (it held form 72, which is in the history of this file). `PhysicAttributesAddCollisionShapes-form79.patch` holds form 79. Not done: no linked run of the unit, because no form matched, and no test whether the inferred statements can be removed. The effect on the other functions of the unit was not measured. The source of the unit is unchanged.

## Round 57, 2026-12-26 (r57-w3)

### Calculated before the first compile

These statements come from the saved dumps of forms 74 to 79 and from a joint model of the edge loop and the triangle loop (`build/r57/base4.py`, `base5.py`), not from a compile.

- **0x47e is a question of load order, not of a missing conflict.** All 12 long-lived registers that conflict with `direction.X` are alive in retail too. Our code loads Y first. Then nothing is read between the load of X and its store, X is made equivalent to its memory, costs 48 and is pushed before the negated Y. If X is loaded first, the load of Y lies between, X costs 96, the negated Y becomes equivalent to its memory and is pushed first. X then gets r3 and Y r2, as in retail. The simulated allocation gives this for every numbering of the two registers that was tried, and the triangle loop does not change.
- **The plain test `m_infoCount > 1` (73 percent) can be right for `width`** if the block behind it has less than 60. With 73 percent, every slot, `width` and `second.Y` are right together for example with 137 to 143 at the entry of the scan, 80 to 90 at 0x47c and 48 to 58 behind it. The present forms have 127, 65 and 63 to 65.
- `second.Y` therefore need not have a cause of its own. A higher frequency of the edge loop header (182 to 194 in place of 176) is enough in the model.

Prediction for form 80 (form 77 with two independent changes). First, `direction.X` in a local before the direction is turned: X in r3 and Y in r2, so 0x47e to 0x48e as in retail. Second, the constant 1 in place of the static, with the choice of `width` in a member of an `extern template` class with an early return: 73 combined with 39 gives 63.4 percent, 300 in line, `width` in r4. `second.Y` and the last two blocks stay.
The names are the risk: `first.X` and `first.Y` have 106 and 539 (one low, one high) in form 77 and may move, because the late helper takes released names.

### Form 80 and the prediction for form 81

Form 80: 1,888 bytes, 233 different, 761 of 835 of the same shape. The first change came out as predicted: 0x47e to 0x48e is as in retail. The second did not. GCC inlined the helper before the branch estimates, because it has no call and does not grow the code, so the choice keeps 73 percent, `width` keeps sl, and the
other registers of the edge loop are those of form 72. 300 stands in line. The names of `first.X` and `first.Y` are 79 and 539 and still fit.

The model with `direction.X` first was then run over other frequencies. With the plain test of 73 percent everything in the triangle loop and the edge loop (slots, `width`, `second.Y`, 0x47e) is right in a few narrow ranges only. For a scan as in the present forms (127 at its entry) there is none.
One natural structure reaches such a range: `if (m_infoCount > 0) { do { ... } while (++i < m_infoCount); }`, whose first test has 73 percent in place of 95.5, with `for (b = 0; b < 12; ++b)` inside. That gives 158.4 at the entry of the scan and 99 at 0x47c. The block behind the scan then has to be 40 to 56,
that is about 27 or 28 percent of the entry. A test `found > 0` of a counter behind the scan has 73 percent and gives 42.8; a flag has 50 percent and gives 79, which is too much for `width`.

Prediction for form 81 (form 74, which has two names more in the right place, with `direction.X` first, this scan and the plain test `m_infoCount > 1`): all stack slots right, `second.Y` in r9 and slot 28, `width` in r4, 0x47e right, the last two blocks in retail's order. Not calculated: the names of `first.X` and `first.Y`,
the frequency that 0x47c keeps after threading, and the colouring of the blocks outside the two loops.

### Form 81 and the prediction for form 82

Form 81: 1,884 bytes, 1,102 different, 551 of 835 of the same shape. The prediction failed because its profile was wrong. The test at the end of a `do { } while (++i < m_infoCount)` jumps to the head of the loop. GCC gives such a test 86 percent for the way back (the loop branch estimate) and not 95.5 (the loop exit estimate).
The entry of the scan then has 322 in place of 158, and all slots change. `found > 0` gave 73 percent as calculated. The model itself was not tested by this form.

The model was then run over a wider range. The plain 73 percent test also fits when the frequencies are lower: the scan entered with 80 to 86, and 40 to 59 in the block at 0x47c with nothing between it and the `width` choice. That is the scan of forms 72 to 80 with one difference: the loop over `i` has three exits in place of two.
GCC divides 9 percent by the number of exits, so each gets 3 in place of 4.5. The scan is then entered with 83.8 and the block behind it has 42.5. No test behind the scan is needed, and `width` needs neither the static nor a helper. Everything in the two loops is right, `second.Y` included.
Which statement of the original gives the third exit is not known. It must be entered rarely (less than 3 of 10,000) and leave no code.

Prediction for form 82 (form 80 with the plain test for `width` and, as a test of the model, an exit in the matching block behind two conditions that are never true): 84 to 86 at the entry of the scan, 42.5 at 0x47c, all slots right, `second.Y` in r9 and slot 28, `width` in r4, 0x47e right, the last two blocks in retail's order. The names of
`first.X` and `first.Y` are the risk, because `vrp1` makes names for the two conditions and releases them.

### Form 82 and the prediction for form 83

Form 82: 1,876 bytes, 1,063 different, 568 of 835 of the same shape. The frequencies came out as calculated: 85 at the entry of the scan, 43 behind it. But the edge loop is then entered from the triangle block with 7, and round 54 had already found that PRE needs at least 10 there to make the PHIs of `first.X` and `first.Y`. The model did not
contain this limit. It rules out every solution with a scan entry below about 125, so the third exit of the loop over `i` is not the answer.

With that limit added, one group of solutions is left whose other parts are all natural: `if (m_body) if (... > 0.0f) continue;` as two nested tests (28.75 percent, no flag `movesAway`), `if (found) continue;` behind the scan, and the plain test `m_infoCount > 1`. The scan must then be entered with 137 to 139.5. The two limits have a simple reason: the block at 0x47c
needs 70 or more for the slot of `this`, and the block behind the test (half of the entry) needs less than 70 for `width`. The scan of forms 69 to 80 gives 126.7. It lacks 9 percent. The inner loop would have to be left with 14.9 to 15.1 percent per turn in place of 13.75, for example with 3 percent on one exit and 4.5 on the other.
No natural spelling with that sum is known.

Prediction for form 83 (form 74 with `direction.X` first, the two nested tests, and two never true conditions in the scan that only raise the number of its exits to five, 2 percent each): 138 at the entry of the scan, 70 to 71 at 0x47c, 69 behind it, 10.6 at the entry of the edge loop; slots, `second.Y`, `width`, 0x47e and the last two blocks as in retail.
The conditions are a test of the model, not a proposal for the source. The names of `first.X` and `first.Y` are not calculated.

### Form 83 and the prediction for form 84

Form 83: 1,884 bytes, 1,140 different, 618 of 835 of the same shape. The frequencies came out exactly as calculated (138 at the entry of the scan, 69 behind the test, 11 at the entry of the edge loop). The names did not fit: PRE takes 526 and 524 for `first.X`, so both coordinates are high, and the triangle loop gets other registers. In form 74 it takes 82 and 244 for X
and 533 and 531 for Y. The nested tests release fewer names than the flag did.

`first.X` needs both its names from the released list, and `first.Y` its second name behind the end of the list. So two or three released names more are needed. Writing `pointB - pointA` out again in `vertices[2]`, as in form 77, releases two more (round 54).

Prediction for form 84 (form 83 with that change): X low, Y high, and with them the registers and slots of the triangle loop; then the points of the prediction for form 83.

### Form 84 and the prediction for form 85

Form 84: 1,884 bytes, 1,140 different, 618 of 835 of the same shape, the same bytes as form 83. PRE takes 57 and 437 for `first.X`; 437 is not low enough (the limit is the name of the load of `second.X`, 311). One released name more would give a low one.

The second half of the function is right for the first time without the static: from 0x47a to 0x690 all registers are those of retail (`width` in r4, 0x47e, the products, the body definition). Only stack slots differ there, and all offsets are two bytes too low because the triangle has another register. So the frequencies behind the scan do decide these points.
Two limits were missing in the calculation, and both speak against this group of solutions:

- When the test behind the scan is threaded, the block at 0x47c does not keep all exits of the loop over `i` but only 4.5 percent of the turns that come back, here 64 in place of 70. `this` then has the wrong slot (56 in place of 48).
- The block that stores the body stands in line, because its frequency is 0.54 and is rounded to 1. It must be below 0.5, so the block behind the test must have 63.4 or less (known since round 54). Half of 137 is more.

With both limits, and at least 10 at the entry of the edge loop, one group is left: the flag `movesAway` as in form 74, 157.5 to 158 at the entry of the scan, and 27 or 28 percent of it behind the test (a counter compared with `> 0` or `== 1`). The scan is entered with 157.9 if its inner loop has six exits with 2 percent each.

Prediction for form 85 (form 74 with `direction.X` first, `int found` tested with `> 0`, and three never true conditions in the scan): entry 157.9, 0x47c 74, behind the test 43, entry of the edge loop 11.3; slots, `second.Y`, `width`, 0x47e and the last two blocks as in retail. The names should be those of form 74 (X low, Y high), because none of the changes
releases a name; form 81 had one less, which the calculation puts down to its test in front of the loop.

### Form 85 and the state at the end of round 57 (six attempts of six, 85 in total); parked

Form 85: 1,884 bytes, 1,146 different, 550 of 835 of the same shape. The frequencies came out as calculated (158 at the entry of the scan, 74 at 0x47c, 43 behind the test) and the last two blocks are in retail's order. The names did not: PRE takes 84 and 435 for `first.X`. 435 is not low enough, so the triangle loop has other registers and
the slots that depend on it differ. One released name is missing, as in form 81. The cause is therefore one of the changes that both share (`direction.X` first, or the counter `found`), not the test in front of the loop.
The model was made from the conflict graph of form 77, so with these names it says nothing about the slots. Whether its slots are right for form 85 is not shown.

| Form | Change | Size | Different | Same shape (of 835) |
|---|---|---|---|---|
| 80 | form 77 without the static, `width` in a member of an `extern template`, a local for `direction.X` | 1,888 | 233 | 761 |
| 81 | form 74, `direction.X` first, counter `found > 0`, `if (m_infoCount > 0) do { } while` over `i`, `for` inside | 1,884 | 1,102 | 551 |
| 82 | form 80 with the plain test for `width` and a third exit of the loop over `i` (steering) | 1,876 | 1,063 | 568 |
| 83 | form 74, `direction.X` first, two nested tests of the body, five exits of the inner loop (steering) | 1,884 | 1,140 | 618 |
| 84 | form 83 with `pointB - pointA` written out in `vertices[2]` | 1,884 | 1,140 | 618 |
| 85 | form 74, `direction.X` first, counter `found > 0`, six exits of the inner loop (steering) | 1,884 | 1,146 | 550 |

No form has fewer different bytes than form 77 (62), so the main patch still holds form 77 with its static. New patches: `-form80` (0x47e right, no steering static), `-form84` (all registers from 0x47a to 0x690 right with the plain test `m_infoCount > 1`) and `-form85` (all calculated frequencies).

**Solved:** 0x47e to 0x48e. A local for `direction.X` before the direction is turned gives retail's code (form 80). Form 77 with this local was not compiled; it should leave only `second.Y` and the last two blocks.

**What retail's code asks of the frequencies.** All limits together, for the plain test `m_infoCount > 1`; the first four come from the model, the last two from compiled forms:

1. `second.Y` and slot 48 (`this`): 157.5 to 158 at the entry of the scan with 71 or more at 0x47c after threading. 136.5 to 157 also fits, but mostly needs 80 or more there.
2. `width`: less than 60 behind the test (or 69 to 69.9).
3. Slots 100 and 112: 40 to 43 or 45 to 47 in the triangle block, so a quarter of it reaches the edge loop (`movesAway`), except for a few values near 138 and 157.
4. The block behind the scan has 27 to 41 percent of the entry of the scan. A flag gives 50.
5. The entry of the edge loop: at least 10 (PRE; form 82 and round 54).
6. The last two blocks: less than 63.4 behind the test (form 84).

The scan of forms 69 to 80 gives 126.7. A spelling that is left with 17.1 percent per turn of the inner loop in place of 13.75 is needed, and none is known that is natural.

**Next steps, not tried:**

- Form 85 with `pointB - pointA` written out in `vertices[2]`. That releases two names (forms 83 and 84 show it). `first.X` would then get a name in front of 84 and `first.Y` 435, which counts as high (form 84 behaves like form 83 there). This is the direct test of the whole model. If it is exact, only the three never true conditions need a natural cause.
- Form 77 with the local for `direction.X`, to have the smallest count.
- For the natural cause: other shapes of the inner loop, calculated with the profile solver. A test at the end of a loop that jumps to its head has 86 percent, not 95.5 (form 81), which is one more way to raise the share.

**Compiler findings.** These come from the dumps, not from a match:

- A test whose block jumps straight to the head of its loop gets the loop branch estimate (86 percent back), not the loop exit estimate. A `do { } while (++i < n)` with an unknown `n` is therefore left with 14 percent per turn, a `for` with 4.5 (two exits).
- Each exit of a loop gets 9 percent divided by the number of exits, but not less than 2 percent. Five or more exits therefore raise the sum (forms 83 to 85).
- A conditional exit that can never be taken still counts in this number when only VRP or DOM removes it.
- A small member of an `extern template` class without a call is inlined before the branch estimates (form 80).
- A value that is loaded, and whose store is not separated from the load by another load, becomes equivalent to its memory and costs half. The order of two loads can so decide the registers of both.

**Inferred source in the patches,** in addition to the statements listed in round 54: the local `x` for `direction.X`, the counter `found` in form 85, and the member `CliffWall<int>::width` in form 80. The never true conditions in forms 84 and 85 are steering and must not go into the source as they are.

Not done: no linked run of the unit, because no form matched, and no test whether the inferred statements can be removed. The source of the unit is unchanged.

## Round 58, 2026-12-26 (r58-w3)

Form 77 was rebuilt unchanged with dumps (`build/r41/r77b`): 1,884 bytes, 62 different, 810 of 835 of the same shape. No attempt.

### Prediction for form 86 (written before the compile)

Form 86 is form 77 with one change, the next form that round 57 named: `const float x = direction.X;` in front of `direction = vector3df(-direction.Y, x, 0.0f);`. It keeps the steering static `s_singleInfoCount`.
Prediction: 0x47e to 0x48e as in retail (X in r3, Y in r2), as in form 80. `second.Y` (0x100 to 0x1fa) and the order of the last two blocks stay, so about 50 bytes stay different. Risk: the local moves the released names; form 80 kept `first.X` low and `first.Y` high with the same local.

### Form 86 (one attempt in this visit, 86 in total); parked

Form 86: 1,884 bytes, 54 different, 815 of 835 of the same shape. The prediction held: 0x47e to 0x48e is as in retail and nothing else moved. It is saved as the main patch; form 77 is kept as `PhysicAttributesAddCollisionShapes-form77.patch`. Dumps: `build/r41/r86`.
What is left in form 86: `second.Y` (0x100 to 0x1fa: retail keeps `second.Y` in r9 and spills `third.Y` to slot 28, ours does the reverse and exchanges slots 24 and 28), and the two blocks at the end (retail: the block that sets the address for the minimum at 0x71a, then the block that stores the body at 0x726; ours in the other order).

No further form was compiled. The calculations below show that no natural spelling of the scan can give the frequencies that the model of rounds 55 to 57 asks for, so a compile of one would have been a guess.

### Retail's listing read again, next to form 86 and West Coast Hustle

What retail shows about the statements:

- **Entry of the scan.** 0x392 loads `m_infoCount` and tests it against 0. The loop is entered at 0x39e, where `m_infos` is loaded and stored to slot 44. The other way (0x712, at the end of the function) loads `m_infos` into the same slot and jumps to 0x47c. So there are two copies of the load: one moved out of the loop, one inserted by PRE.
  PRE only does that if `m_infos` is read behind the scan and in front of the call of `normalize()`. The saved forms have `PhysicInfo* const infos = m_infos;` there, and West Coast Hustle has the same statement at the same place.
- **Exits of the scan.** A null body goes to the block that counts `i` (0x472). An unequal coordinate goes to the block that counts the body (0x46c). Two equal coordinates fall into the block that counts `edge` (0x3f8). The block that counts `i` falls into 0x47c. `found` has no code at all, so its test was threaded away or never existed.
- **The equal case is the fall-through of the second comparison.** The block reordering pass takes the more probable way. A comparison that is itself estimated as a loop exit (3 percent) would be placed out of line. So the comparison result went through a bool first (an `operator==` of two `b2Vec2`, or a joined condition), which leaves 50 percent on each side. The saved forms have this.
- **The arm of edge 1** jumps straight to the block that counts triangles (0x6ec) when the neighbour is a cliff. The bound 2 was therefore known when the jump was threaded. The block behind the created shape falls into 0x6ec as well (a `break`).
- **`infos + slot * 208`** is computed at 0x4b0, between the length test and the test of the product, from the value in slot 44. Its only uses are in the loop that stores the body, which is one loop deeper, so the sink pass cannot have moved it. The source has a reference to `infos[slot]` at that place.
- **The store of the body** computes its address from the counter (`(b + 22) * 4 + 4`), while the loop reads through a pointer.
- **The choice of the width** is `cmp r3, #1; bgt` with the arm for 200 at the end of the function (0x70e).

Where form 86 is steered or unnatural (all marked in the patch unless noted):

1. `s_cliffEdgeCount`, a static in place of the bound 2 of the edge loop. Retail compares with 2.
2. `s_singleInfoCount`, a static in place of the 1 in `m_infoCount > 1`. Retail compares with 1.
3. The flag `movesAway` and the helper `bodyVelocity` in the body test.
4. The unused labels `nextBody:` and `nextInfo:`.
5. The scan as `do { } while (++b < 12)` with a flag and `goto nextEdge` inside the loop over `i`.
6. `cornerPosition` for the first vertex only, the local `index` in the corner search, the local `last`.
7. `PhysicInfo* const infos = m_infos;` in front of the turn (see above: retail needs a read there, but this statement is a guess).
8. The local `x` for `direction.X`.
9. `pointB - pointA` written out in `vertices[2]` although `deltaX` and `deltaY` exist (not marked).
10. `default:` in place of `case 0:`, with `pointB` first in that arm (not marked).

### What a scan can give under GCC 4.4's estimate rules

Rules used (from the findings and the profile dumps of forms 59, 77, 81 and 85): a loop exit gets 9 percent divided by the number of exits of its loop, not less than 2 percent; an exit of two loops takes the estimate of the inner one; a latch test with a known count gets 1/12 as `do { } while (++b < 12)` and 1/13 as `for`;
a test that jumps straight to the loop head with an unknown count gets 86 percent; float comparisons go through a bool and have no estimate (50 percent); a block with a `continue` gets no loop exit estimate.

The inner loop has three exits in every spelling that fits retail (null body, equal, count): 3 percent, 3 percent and the count. It is left with 13.75 percent per turn as `do while` and with 13.15 percent as `for`. A `for` with `b < 12 && bodies[b]` or with `&& !found`, a `while` with two conditions, a helper that searches one `PhysicInfo`,
a helper that searches all of them, and a helper that returns an index or the body all have the same three exits and so the same share. A helper that is inlined late keeps its own edge probabilities, which are the same.
More exits change it: four give 14.4 percent, five 15.45, six 17.1. Two exits of 9 percent each would give 17.2, but a loop with one exit cannot leave to two places.

The loop over `i` has two exits of 4.5 percent in every spelling. With S the frequency of the block in front of the scan and n the entries of the inner loop per 10,000 turns of it:

| Loop over `i` | S | block at 0x47c (A) | behind the test (C) |
|---|---|---|---|
| `found` tested in the loop with `goto nextEdge` (forms 72 to 86) | 0.0921 n | 0.512 S | A |
| `found` tested in the loop (`break`) and again behind it (forms 74 and 85) | 0.0921 n | 0.4665 S | 0.5 S for a flag, 0.27 S for `> 0`, 0.28 S for `!= -1`, 0.15 S for a pointer |
| `for (i = 0; i < m_infoCount && !found; ++i)` and a test behind it | 0.0965 n | 0.466 S | as above |

So S is 121.1, 126.7, 126.9 or 132.7 for the natural spellings (the saved forms have 126.7).

### What the model asks for

The joint model of round 57 (`build/r57/base5.py` with `direction.X` first; run from `build/r41`; scripts of this round in `build/r58`) was run over these numbers, with the body test as a flag (a quarter of the triangle block reaches the edge loop):

- With a test behind the scan of 27 or 28 percent and A = 0.4665 S: S from 157.25 to 158.25, or from 170 to 172.75. That is 17.07 to 17.18 or 18.45 to 18.75 percent per turn of the inner loop.
- With A = 0.512 S and C from 0.27 S to 0.39 S: S from 140 to 143.75. No spelling gives this pair, because A = 0.512 S comes from a scan without a test behind it, where C equals A.
- With a flag behind the scan (C = 0.5 S): nothing.
- For S = 121.1, 126.65, 126.9 and 132.7, every A from 0.30 S to S and every C from 0.10 S to A was tried, with a quarter and with 28.75 percent of the triangle block reaching the edge loop: nothing.
- A search over all combinations of the rules above (22 shares for the inner loop, 8 and 11 estimates for the two exits of the loop over `i`, 10 for the test behind it) found only: six exits in the inner loop (form 85), two exits of 9 percent (S = 158.4, no spelling), and combinations in which the loop over `i` has a known count of 12, which retail does not have.

**Conclusion.** No natural spelling of the scan reaches a window of the model. The scan can move S by 10 percent at most, and the windows start 10.5 percent above the saved forms and need a colder block behind the scan at the same time. The cause of the rest is therefore not in the scan alone.
The model ties the triangle block (T), the entry of the edge loop (E) and its header (H) to S through the edge loop with the static bound and through the flag of the body test. Both are steering statements. With T, E and H set free and S at a natural value, the model has solutions, for example:
S = 126.7 with E from 10.3 to 10.6, T from 41 to 42.4, A from 0.64 S to 0.69 S and C = 0.5 A; S = 132.7 with E from 12.1 to 12.4, T from 42.2 to 43.1 (T/E = 3.48, which is the body test as two nested tests), A = 0.69 S and C = 0.5 A or 0.27 A.
These are points of a random search (11 hits in 18,000), not windows. They say where to look: at the edge loop and the body test, with the scan in a natural spelling.
The model was built from the conflict graph of form 76 and no match has confirmed it. Its frequency predictions came true in forms 82 to 85; its statements about registers did not get a test, because the names differed each time.

### The two points that are left in form 86

- **`second.Y`.** It has 4 references in the triangle block. The block has 38.99 in the model and 39 in the dump, which counts 3; from 40 on it counts 4 and `second.Y` gets its register (round 54). In form 86 the triangle block is four times the entry of the edge loop, and that follows from S. S = 130 would give 40, but then the slot of `this` (48) and slot 112 are wrong in the model unless A and C move as well.
- **The last two blocks.** Calculated from the frequencies in the dump: the block that stores the body has 1.44 (entry of the last loop) times 0.38, which is 0.54 and is rounded to 1. The block for the minimum has 0.72, also 1. Retail's order needs the first to round to 0, so the entry of that loop must be below about 1.33 (now 65 x 0.5 x 0.045 = 1.46). This is the limit of 63.4 from round 57 seen from the other side.
  The estimate of 4.5 percent on the test of the product comes from the edge loop having two exits. With three exits it would be 3 percent and the block would have 0.37, but the entry of the edge loop would fall as well, which `second.Y` and PRE do not allow.
  The reordering rule behind this was taken from memory of GCC's source (the key of a block is its frequency, lowered by 100 times the frequency of an incoming edge from a finished trace), not checked against a dump.

### Next visit

1. Do not look for the cause in the scan. Keep it in a natural spelling (`for` loops, `if (!body) break;`, the comparison through a bool) and treat S as given: 121 to 133.
2. Look for a natural edge loop and body test that give T, E and H near the free solutions above. The open questions are the two steering statements that tie them to S: why the edge loop has an unknown count at the profile pass (the static), and the flag of the body test.
   The findings of an earlier round name two ways to an unknown count that were not followed up on this base: the counter passed by reference to a helper, and `edge = 2` in place of the last `break`.
3. For a new candidate, compute S, A, C, T, E and H from its profile dump first (`build/r58/r58_fq.py` prints the blocks) and run them through `freqs()` and `J2()` of `build/r57/base5.py` before judging the bytes.

Inferred source in form 86: the list above. Not done: no linked run of the unit, because no form matched, and no removal tests. The source of the unit is unchanged.

## Round 60, 2026-12-26 (r60-w2)

Form 86 was rebuilt unchanged with dumps (`build/r41/r86`): 1,884 bytes, 54 different, 815 of 835 of the same shape. No attempt.
This visit removes the three steering statements that the model depends on (the static edge bound, the static in the choice of the width, the flag `movesAway`) and looks for a natural edge loop and body test.
Scripts: `build/r60` (`r60_b.py`, `r60_c.py` run the joint model of `build/r57/base5.py` over the combinations below; run them from `build/r41`).

### Why the static edge bound exists

- Forms 1 to 16 had `for (edge = 0; edge < 2; ++edge)` with the switch in the function, as West Coast Hustle has. Round 41 found that the order of retail's spill slots (`first` at 32, the GOT at 40, `this` at 48, `third` at 52, `second` at 56) asks for an edge loop several times more frequent than the triangle block, and that GCC had recognised the loop as one of two rounds.
- Forms 17 to 57 took the switch into a helper that gets the counter by `const int&` and is inlined late. The address-taken counter hides the count at the profile pass. Forms 24 and 25 (round 42), where a small helper was inlined early, had the two rounds again (66.7 percent) and 1,370 different bytes.
- Form 59 (round 51) took the switch back into the function, because retail's block order (header, arm of edge 0, arm of edge 1, position, scan) and the age of the corner offsets need the tests in the function itself. With the helper gone the counter was a plain register again, so the bound went into `s_cliffEdgeCount`, a static that is never written, "so that GCC does not see two rounds".
- So the constant 2 never broke a detail; it changes the whole profile. The numbers are below.

### The edge loop under GCC 4.4's rules (calculated)

All frequencies are relative to the hottest block (the head of the inner scan loop, 10,000), so the scan fixes S (126.7 with the scan of form 86) and H = S / 0.72 = 176 (the body of the edge loop; 0.72 is the neighbour test). The spelling of the edge loop decides only E (its entry) and with it T = E / q (the triangle block; q = 0.25 for the flag or the joined body test, 0.2875 for two nested tests).
d is the flow that leaves through the `break` behind the created shape (C / 2 x 0.045 = 1.46).

| Edge loop | Rule | E | T (q = 0.25 / 0.2875) |
|---|---|---|---|
| `for (edge = 0; edge < 2; ++edge)`, `while`, also with `!= 2` | count known: the head test leaves with 1/3 (two rounds, three tests); first match, so the `break` does not change it | H / 2 + d = 89.5 | 358 / 311 |
| `do { } while (++edge < 2)` | count known: the latch leaves with 1/2 | H / 2 + d = 89.5 | 358 / 311 |
| counter by reference to a helper that is inlined late, or bound known only after the profile pass (the static), with `break` | count unknown, two exits of 4.5 percent | H x 0.045 / 0.955 + d = 9.75 | 39.0 / 33.9 |
| the same with three exits (a second `break` or a `goto` out of the loop) | 3 percent each | 6.4 | 25.7 / 22.3 |
| `edge = 2;` in place of the last `break` (`for`) | the latch value comes through a PHI, so neither the count analysis nor the evaluation by steps knows the count; one exit of 9 percent | H x 0.09 / 0.91 = 17.4 | 69.6 / 60.5 |
| `edge = 2;` with `do { } while` | the test stands in the latch: 86 percent back | H x 0.14 = 24.6 | 98.5 / 85.7 |
| `switch` with `case 0`, `case 1` and no `default` | three ways out of the switch at the profile pass (a third each; the way past both arms goes straight to the scan), so H = S / 0.8133 = 155.8 | 79.4 (known), 8.8 (unknown, `break`), 15.4 (`edge = 2`) | 317 / 276, 35.2 / 30.6, 61.6 / 53.6 |
| `if (edge == 0) ... else ...` | no estimate for a comparison with 0: 50 percent, the same numbers as `default` and `case 1` | as the switch with `default` | |
| the last two tests as `continue` or nested | the same edges; the test in front of the created shape is a loop exit either way (4.5 percent) | no change | |
| the last two tests joined with `&&` | the exit estimate applies to the joined result, d doubles | 11.2 (unknown, `break`) | 44.8 / 39.0 |

A known count gives E = H / 2 whatever the scan and the body test are, so T is at least H. Retail's slots ask for T near H / 4.5. This is the reason of round 41, and it holds for every form of the scan and of the body test: it does not depend on them.
Retail's listing does not decide between the spellings: the head test at 0x326 (`cmp r0, #1` on the stored counter) and the latch at 0x3f8 (`cmp r1, #2`) are what every one of them leaves, because threading does not go through a loop header.

### The body test (calculated)

Two nested ifs as in West Coast Hustle: the pointer test has 85 percent, the product 50, so q = 0.5 x (1 - 0.85 x 0.5) = 0.2875. The joined condition and the flag: 0.25. No other value is reachable with a pointer test and a float comparison.

### The combinations in the joint model

`r60_b.py` and `r60_c.py`: bad slots, `width` and `second.Y` for each combination, with the plain test `m_infoCount > 1` (73 percent).

| Edge loop | Body test | E | T | Bad slots | `width` | `second.Y` |
|---|---|---|---|---|---|---|
| unknown count, `break` (form 86 without the second static) | flag | 9.75 | 39.0 | 0 | wrong | wrong |
| unknown count, `break` | nested | 9.75 | 33.9 | 1 (112) | wrong | wrong |
| `edge = 2` | flag | 17.4 | 69.6 | 3 (48, 76, 108) | wrong | right |
| `edge = 2` | nested | 17.4 | 60.5 | 3 (48, 76, 108) | wrong | right |
| `edge = 2`, `do while` | nested | 24.6 | 85.7 | 5 | wrong | right |
| known count | flag | 89.5 | 358 | 7 | wrong | right |
| known count | nested | 89.5 | 311 | 7 | wrong | right |
| known count, `case 0`, `case 1`, no `default` | nested | 79.4 | 276 | 7 | wrong | right |
| `edge = 2`, no `default` | nested | 15.4 | 53.6 | 4 | wrong | right |
| unknown count, `break`, no `default` | flag | 8.8 | 35.2 | 4 | wrong | right |

The other scans of round 58 (S = 121.1 and 132.7, the test behind the scan at 50, 27, 28 or 15 percent) and the plain `goto` of West Coast Hustle (S = 207 or 331) were run as well: no combination has all slots, `width` and `second.Y` right. With a known count every one has seven bad slots.
So by the model no wholly natural combination matches. The model is not confirmed by a match, so the two natural edge loops are compiled as a test of it: the constant bound, and `edge = 2`.

### Prediction for form 87 (written before the compile)

Form 87 is form 86 with the three steering statements removed and nothing else changed: `edge < 2`, `m_infoCount > 1 ? 300.0f : 200.0f`, and the body test as two nested ifs. The scan with its two labels stays.
Prediction for the profile dump: triangle block T = 311, entry of the edge loop E = 89 to 90, head test 264 to 268 with 66.7 percent back, body H = 176, S = 127, A = C = 65, the arms of the width 47 and 18.
Prediction for the code: seven slot pairs wrong (40, 48, 64, 76, 108, 116, 28/32), `width` in sl, several hundred bytes different. The names were not calculated. If T, E and H come out as calculated and the slots are wrong, the constant bound is refuted for today's forms as well.

### Form 87 and the prediction for form 88

Form 87: 1,876 bytes, 1,360 different, 498 of 835 of the same shape (attempt 87). The profile dump has exactly the calculated numbers: triangle block 311, entry of the edge loop 89, head test 264 with 66.7 percent back, body 176, scan entry 127, 65 behind the scan, the arms of the width 47 and 17.
The code is far from retail, as the model said. So the constant bound in a plain `for` is refuted for today's forms too, and the rules for a known count are confirmed. Dumps: `build/r41/r87`.

Form 88 is form 87 with `edge = 2;` in place of the `break` behind the loop that stores the body. The store loop then lies inside the edge loop, and the counter's latch value comes through a PHI.
Prediction for the profile dump: one exit, so the head test has 91 percent back; entry of the edge loop E = 17.4, head test 193, body H = 176, triangle block T = 60 to 61, S = 127, A = C = 65.
Prediction for the code: the way from the created shape through the latch is threaded to the triangle counter, so the code is that of a `break`; slots 48, 76 and 108 wrong by the model, `second.Y` in r9, `width` in sl. Risk known from form 23: the address of the record may move into the block that creates the body. Names not calculated.

### Form 88 and the prediction for form 89

Form 88: 1,872 bytes, 1,181 different, 416 of 835 of the same shape (attempt 88). The profile dump has the calculated numbers: one exit, 91 percent back at the head test (193), entry of the edge loop 17, triangle block 61, body 176, scan entry 127, 65 behind it.
Not foreseen: without the `break` the test in front of the created shape is no loop exit, so it has 50 percent and the block that creates the body has 16 in place of 1. PRE takes 526 and 531 for `first.X` and `first.Y` (both high), so the triangle loop has other registers as well.
`edge = 2` does hide the count, but with one exit of 9 percent the entry is too frequent and the created shape far too frequent. Both natural edge loops are therefore refuted by compiled forms, with profiles as calculated. Dumps: `build/r41/r88`.

**What the model asks for when T, A and C are free** (`build/r60/r60_d.py`, `r60_e.py`; S = 126.7, H = 176, the plain test `m_infoCount > 1`): all slots, `width` and `second.Y` are right together for T from 40 to 43, A from 70 to 89 and C below 60. E may be anything from 9.75 to 11.2.
In units of ten: the triangle block must count 4 (now 38.99, so 3), the block at 0x47c must count 7 (now 6) and the block behind it 5 (now 6). With T at 40 and A = C = 65 the slots 48 (`this`) and 112 are wrong, so the three have to move together.
A is above C by 17 percent or more. A and C are the two ends of a diamond in the source (the choice of the width), so only a threaded test between the scan and that choice can give this; it is the result of round 57 from another side.
Form 85 has such frequencies (S 158, H 219, T 45, E 11, A 74, C 43) and the model accepts them (no bad slot, `width` and `second.Y` right). It failed on the names only: PRE took 84 and 435 for `first.X`.

**The names of form 85, counted again.** Round 57 named "form 85 with `pointB - pointA` written out in `vertices[2]`" as the next form. The saved lists speak against it: the two names of that pair were 445 and 447 in form 78 and 57 and 437 in form 84, so the PHI of `first.X` would get a name near 440 again.
The pair of `pointA / 100` written out again for the position of the body is taken behind the pair of `vertices[2]` and had 82 and 58 in form 78 and 322 and 60 in form 73 (the lists of forms 73 and 74, and of 78 and 79). With that pair in front of form 85's list (84, 435, 533, 531) the PHI of `first.X` gets a low name and the PHI of `first.Y` gets 435.

Form 89 is form 85 with one change: `definition.position = b2Vec2(pointA.x / 100.0f, pointA.y / 100.0f);` as in form 86. It keeps the steering of form 85 (the static edge bound, the flag `movesAway`, the counter `found > 0` and the three conditions that are never true), so it is a test of the model, not a proposal for the source.
Prediction: the profile of form 85 unchanged (S 158, A 74, C 43, T 45, E 11); PRE takes a pair with a low second name (near 60) for `first.X` and 84 and 435 for `first.Y`; then all slots, `second.Y` in r9, `width` in r4, 0x47e and the last two blocks as in retail.
Risk: 435 has to count as high for `first.Y` (the limit was 311 in form 84), and the load of `first.Y` gets a low name (84) for the first time.

### Form 89 and the prediction for form 90

Form 89: 1,884 bytes, 1,146 different, 550 of 835 of the same shape (attempt 89), the numbers of form 85. The profile is that of form 85. The names did not come out: PRE takes 316 and 439 for `first.X` and 84 and 437 for `first.Y`, so the PHI of `first.X` is high again.
What the PRE dumps show about the names (order of "Created SSA_NAME representative" and of the inserted loads, forms 74, 85, 86 and 89): PRE takes free names from one list, first for the representatives of values, then for the loads and PHIs of `first`. When it reaches `first.X`, the list holds two names in forms 74 (82, 244), 85 (84, 435) and 86 (106, 250), and is empty after them, so `first.Y` and `first.Z` get new names (high).
The match needs the last name of the list for the PHI of `first.X` to be low, or exactly one name left. The pair written out again adds two names directly above the old two (316, 439), not at the top of the list as assumed. An odd number is needed: with one name more, `first.X` gets that name and 84, and `first.Y` gets 435 and a new name.

Form 90 is form 89 with only X divided again: `definition.position = b2Vec2(pointA.x / 100.0f, position.y);`. This is steering (a test of the name count and, through it, of the frequency model), not a proposal for the source.
Prediction: the profile of form 85; the list holds three names at `first.X`, the PHI of `first.X` gets 84 and the PHI of `first.Y` a new name above 530; then all slots, `second.Y` in r9, `width` in r4, 0x47e and the last two blocks as in retail. Risk: the load of `first.X` gets a name of unknown height; whether one component adds exactly one name is taken from the pair, not counted.

### Form 90 and the state at the end of round 60 (four attempts of six, 90 in total); parked

Form 90: 1,884 bytes, 116 different, 737 of 835 of the same shape (attempt 90). The names came out as predicted: PRE takes 438 and 84 for `first.X` (PHI low) and 436 and 534 for `first.Y` (PHI high). The profile is that of form 85 (T 45, E 11, H 219, S 158, 43 behind the test).
Right without `s_singleInfoCount`: `width` in r4, 0x47e, the products, and the order of the last two blocks. Wrong, against the model's prediction:

- `second.Y` is still spilled (0x13e) and slots 24 and 28 are exchanged, as in form 86.
- `this` has slot 60 in place of 48. Its sum is 46; the addresses of `second` and `third` have 49 each (in form 86 all three have 37 and the lower register number decides). The model had 71 or more at 0x47c as enough; three units are missing.
- Slots 44, 60 and 64 and the slots 92 to 108 are rotated; in the scan `i` has r8 and the first quotient sl (retail the reverse); r9 and sl are exchanged from 0x528 on.

So the joint model, built from the conflict graph of form 76, does not hold at the frequencies of form 85 (S 158). Its statements near form 86 (S 126.7) are untested. The search for six exits of the inner scan loop is therefore closed: the frequencies that this would give do not produce retail's slots.

| Form | Change | Size | Different | Same shape (of 835) |
|---|---|---|---|---|
| 87 | form 86 without the three steering statements: `edge < 2`, `m_infoCount > 1 ? 300 : 200`, the body test as two nested ifs | 1,876 | 1,360 | 498 |
| 88 | form 87 with `edge = 2;` in place of the last `break` | 1,872 | 1,181 | 416 |
| 89 | form 85 with `pointA / 100` written out again for the position of the body | 1,884 | 1,146 | 550 |
| 90 | form 89 with only X written out again (steering) | 1,884 | 116 | 737 |

The main patch is unchanged (form 86). New patches: `-form87` (the base without the three steering statements) and `-form90`. Dumps: `build/r41/r87`, `r88`, `r90`; those of form 89 were deleted (`build/r41/r89`), its source is `build/r41/r89.cpp`.

**Answers to the questions of this visit**

1. *The edge loop.* Every spelling in which GCC can count the two rounds (`for`, `while`, `do ... while`, with `<` or `!=`, with a switch or an `if`) gives E = H / 2 and T at least H. Retail's slots need T near H / 4.5. This holds whatever the scan and the body test are, so the reason of round 41 still stands; form 87 shows it on today's base.
   `edge = 2` hides the count but leaves one exit of 9 percent and makes the created shape a 50 percent arm (form 88). A `switch` with `case 0` and `case 1` and no `default` has three ways at the profile pass and lowers E below 10 with an unknown count (calculated; PRE needs 10).
   Only an unknown count with two exits fits: the counter by reference to a helper that is inlined late (forms 17 to 57, which cannot give retail's block order with the tests in the function), or a bound that becomes a constant after the profile pass. No third natural spelling was found.
2. *The body test.* q is 0.25 (flag or joined) or 0.2875 (nested). With direct float comparisons against 0.0 (no call in the condition, so the estimate for comparisons with zero applies) q would be 0.19, 0.277, 0.365 or 0.42. None gives T from 40 to 43 with E = 9.75.
3. *Combined.* No natural combination has all slots, `width` and `second.Y` right in the model, and the two that were compiled are far off. T from 40 to 43 would need E from 10 to 10.75, that is 38 to 55 at the test in front of the created shape (now 32.5); the joined last tests give 65 (T 44.8).

**Next visit**

- Do not repeat: the constant bound in any loop form, `edge = 2`, the switch without `default` with the static bound (E below 10), form 85 with either pair written out, six exits in the scan.
- The steering statics stay the only known way to retail's profile in the edge loop. Whether they may stand in the source is the coordinator's decision; form 86 keeps them.
- What is left in form 86 is still `second.Y` and the last two blocks. Near form 86 the model asks for T from 40 to 43, the block at 0x47c at 70 to 89 and the block behind it below 60, all three together (untested). After form 90 the model should be rebuilt from the dumps of form 86 before it is used again; check its sum for `this` against the dump of form 90 first (it is three units too high there).
- The names: when PRE reaches `first.X`, exactly two free names must be left, the second one low (forms 74 and 86), or three (form 90). Count them in the PRE dump (the order of "Created SSA_NAME representative" and of the inserted loads) before judging the bytes of a new form.

**Compiler findings of this round.** From dumps, not from a match:

- A loop whose counter is also set in the body (`edge = 2;`) has no known count at the profile pass, in a `for` as well. With one exit the head test gets 9 percent.
- A test in front of a block that ends in `break` is a loop exit (4.5 percent with two exits). The same test in front of a block that stays in the loop has 50 percent.
- PRE takes free SSA names from one list, for value representatives first and for inserted loads and PHIs after them. A redundant expression written out again adds its names directly above the last names of that list, not at its top.

Inferred source in the new patches: as in forms 85 and 86. Form 87 has no steering static and no flag, but keeps the unused labels `nextBody:` and `nextInfo:`, `bodyVelocity`, `cornerPosition`, `index`, `last`, `infos` and the local `x`. Form 90 holds the static edge bound, the flag, the counter `found > 0`, three conditions that are never true and the half written position; all are steering.
Not done: no linked run of the unit, because no form matched, and no removal tests. The source of the unit and the config are unchanged. Two attempts were not used, because no further form had support from a calculation.

## Round 61, 2026-12-26 (r61-w2)

Form 86 was rebuilt unchanged with dumps (`build/r41/r86`): 1,884 bytes, 54 different, 815 of 835 of the same shape. No attempt.

### The coordinator's leads, checked against GCC's rules before any compile

- **(a) `++edge` in several places** (`if (cliff) { ++edge; continue; }` in the arms, one more at the end of the body or behind the scan). The value at the loop head is then a PHI of several `edge + 1`. This does not hide the count: when the scalar evolution pass follows a PHI inside the loop it follows every argument and merges the results, and equal results (`+ 1` on every way) merge to the same evolution, so the counter is the plain induction variable {0, +, 1} and the head test gives two rounds, as in form 87. Several latch edges do not help either: the profile pass joins them in one block first. Only a way that sets the counter to a constant makes the merge fail (that is form 88, `edge = 2`). Not compiled.
- **(b) the switch advances the counter** (`edge = 1;` in the arm of edge 0, `edge = 2;` in the arm of edge 1). This hides the count (the latch value is a PHI of constants) and keeps two exits, but retail's listing excludes it: retail stores 0 in front of the loop and has a single `adds r1, #1` with the store at 0x3f8. With constants in the arms the stores would stand in the arms. Not compiled.
- **(c) an address-taken counter**: forms 17 to 57; nothing new.

### A fourth way, from FINDINGS45 (worker 3, CreateCollisionsList): the empty join in front of the loop

"A loop with a constant start behind an inlined `if/else` has an unknown trip count at the profile pass if the join in front of it holds no statement." The profile dump of form 87 shows why this applies here: its block 19 is the join of the two ways that reach the edge loop (no body: 15 percent of block 15; product not above 0: 50 percent of block 17), and it holds exactly one statement, `face_83 = triangle_39 / 3`. Because of that statement the loop head has one entry edge with the constant 0 (`edge_4 = PHI <0(19), edge_233(67)>`) and GCC counts two rounds.
Without a statement there the join is removed before the profile pass, the loop head has two entry edges, the profile pass makes a new preheader with its own PHI (`PHI <0, 0>`), the start of the counter is then a name and not a constant, and neither the count analysis nor the evaluation by steps knows the count. West Coast Hustle has exactly this source: `if (moving) { ... continue; }`, then the `for`, with `triangle / 3` written in both arms. Form 8 (round of 2026-12-25) moved the division in front of the loop, and every form since has kept it there; with the flag `movesAway` (one test, one entry edge) or the `face` statement the count is known, which is why the static bound was needed.
The division in the arms also fits retail's block at 0x302 (offset of the second corner, division, offset of `corner`): `lim` moves the statements of the arm of edge 1 first (offset, division), then those of the arm of edge 0 (offset; its division is a duplicate that `dom` removes).

### Prediction for form 91 (written before the compile)

Form 91 is form 87 (no steering static, no flag; `edge < 2`, `m_infoCount > 1 ? 300.0f : 200.0f`, the body test as two nested ifs) with one change: the statement `const unsigned short face = triangle / 3;` is removed and both arms index with `static_cast<unsigned short>(triangle / 3)`.
Prediction for the profile dump: the head of the edge loop has a PHI whose start is a name from a new block with `PHI <0, 0>`; the head test has "loop exit heuristics 4.5%" in place of "loop iterations 66.7%"; E = 9.75 (10), T = E / 0.2875 = 33.9 (34), H = 176, S = 127, A = C = 65, the arms of the width 47 and 18. These are the numbers of the row "unknown count, `break`, nested" of round 60.
Prediction for the code: one division in the block at 0x302; far nearer to form 86 than form 87 was (1,360). By the model of round 60: slot 112 wrong, `width` in sl, `second.Y` spilled. Names not calculated. Risks: two divisions left in the preheader; the new preheader changes the place of the loop's entry (0x478).

### Form 91 and the prediction for form 92

Form 91: 1,884 bytes, 1,078 different, 632 of 835 lines equal (744 of the same shape) (attempt 91). The profile dump has the predicted numbers: the loop head is `edge_4 = PHI <edge_199(67), edge_234(66)>` with the new block 67 holding `edge_199 = PHI <0(17), 0(15)>`; the head test has "loop exit heuristics 4.5%" (form 87: "loop iterations 66.7%"); block 67 (E) has 10, the triangle block 34, the body of the edge loop 176, the scan entry 127, 65 and 65 behind the scan.
So the empty join in front of the `for` hides the count without any steering statement: the static `s_cliffEdgeCount` is not needed. One division is left in the block at 0x302, in retail's place.
What is wrong in form 91, by cause (dumps `build/r41/r91`):

- **The names.** PRE gives the PHIs of `first.X` and `first.Y` 529 and 525, both high (retail's registers need X low and Y high; form 86 has 250 and 537). The free list can be read from the PRE dumps of forms 86 and 91 (`build/r61/nm.py`, `rel.py`): PRE first takes 57 names for value representatives, then seven for the chain of the index table in the triangle loop, then two each for the load and the PHI of `first.X`, `first.Y`, `first.Z`.
  In form 86 the list holds, behind the 57: 576, 572, 570, 391, 402, 57, 248, then 106, 250, then the high block 539, 537, 535, 533. In form 91: 566, 565, 410, 412, 438, 244, 240, then at once the high block 531, 529, 527, 525. Two names are missing on top: the flag `movesAway` gave `vrp1` two names more that `dce1` released again (16 released against 13).
- **The triangle block has 34** (the two nested tests pass 28.75 percent; form 86 has 39 with the flag). Slots 112 and 116 are exchanged, as the model of round 60 said for this row.
- `width` is in sl (plain test, 65 behind the scan), `second.Y` is spilled, the last two blocks are exchanged: as in the model's row.

The flag `movesAway` cannot be combined with the empty join: its test is one block with one way into the loop, so the start of the counter is a constant again. With two ways in, the share that reaches the edge loop is 0.5 x (1 - 0.85 x 0.5) = 0.2875 with tests through a call, and 0.19, 0.277 or 0.42 with direct float comparisons; 0.25 is not reachable.
The two last tests joined with `&&` (which would raise E to 11.2 and the triangle block to 39.0) are excluded by the listing: retail computes the address of the record between the length test and the last product (0x4e0 to 0x4ec), which needs a statement between two `if`s.

Form 92 is form 91 with one change for the names: `shape.vertices[3].Set((pointB.x - pointA.x) / 100.0f, (pointB.y - pointA.y) / 100.0f);` in place of `deltaX` and `deltaY` (form 67 had this spelling; `vertices[2]` is written out in the same way already). FRE turns the two differences into copies and their names are released before PRE, on top of the list.
Prediction: the profile of form 91 unchanged (T 34, E 10, H 176, S 127, 65, 65). The list is two names longer on top, so the chain ends two places earlier, `first.X` gets the two names that are 244 and 240 in form 91 (both below 311, the name of the load of `second.X`) and `first.Y` the first two of the high block. With X low and Y high the registers of the triangle loop should be those of form 86 as far as the frequency 34 allows; slots 112/116, `width`, `second.Y` and the last two blocks stay wrong.

### Form 92 and the state at the end of round 61 (two attempts of six, 92 in total); parked

Form 92: 1,884 bytes, 1,078 different, 632 of 835 lines equal (744 of the same shape) (attempt 92): the numbers of form 91. The profile is unchanged, as predicted. The prediction about the names was half right: `dce2` releases two names more (16 against 14) and they are on top of the list, but `first.X` gets 442 for the load and 539 for the PHI, so the PHI is still high.
Read from the dumps (`build/r61/nm.py r92`, `rel.py r92`): the lists of forms 91 and 92 are the same up to `dce2` (every name of form 92 is the name of form 91 plus 6). PRE first takes the five top names for the PHIs of the preheader that the loop pass makes again for the two-entry loop head (`edge_542 = PHI <0(62), 0(64)>` is one of them), and what is left behind the 57 representatives is then not form 91's list moved by two:
form 91 has 566, 565, 410, 412, 438, 244, 240, then the high block; form 92 has 577, 576, 571, 416, 417, 418, 444, 442, then the high block from 539. Three names changed their place (572, 250 and 246 went, 417, 442 and 539 came), so the list moved by one place only and the low names behind the chain are all above 311. Why these three change was not found; the dumps of PRE were made without details, so the order of its own releases cannot be read.
So a pair written out again does not carry over from the forms with the flag. In form 91's list the PHI of `first.X` is low only if exactly two more names stand in front of 244 and 240 and the rest keeps its order.

**What round 61 settled**

1. **The edge loop needs no static.** With no statement between the body test and the `for` (the division written in the arms, as in West Coast Hustle) the loop head has two entry edges and GCC does not know the count at the profile pass: two exits of 4.5 percent, E 9.75, the profile of form 86's edge loop. Form 91 shows it; its patch is `PhysicAttributesAddCollisionShapes-form91.patch` (no static, no flag `movesAway`, the plain test `m_infoCount > 1`).
2. **The flag `movesAway` and this mechanism exclude each other.** Any spelling that stores the body test in one flag (`&&`, a named flag, a helper) has one way into the loop and a known count. With the natural mechanism the share of the triangle block that reaches the loop is 0.2875 (tests through a call) or 0.19, 0.277, 0.42 (direct float comparisons), and the triangle block has 33.9, 51.3, 35.2 or 23.2 in place of form 86's 39.
3. **Leads (a) and (b) of the coordinator are refuted without a compile** (equal increments merge to one induction variable; constants in the arms would leave their stores in the arms, and retail has one `adds r1, #1`).
4. The last two tests joined with `&&` are excluded by the listing (the address of the record stands between them).

**The model in the new regime** (`build/r61/sweep.py`, run from `build/r41`; the joint model of round 57, which is not confirmed by a match and failed at the frequencies of form 85): 360 natural combinations of the scan (four spellings of round 60), the two tests in front of the loop (through a call or direct), the neighbour tests (72, 50, 28 percent) and the width test, all with the two-entry loop.
No combination has slots, `width` and `second.Y` right together. The nearest: the scan with a flag tested behind it, 27 or 28 percent behind the test (a counter compared with `> 0`), both tests in front of the loop as direct comparisons (triangle block 32.7): all slots and `width` right with the plain test, `second.Y` wrong. The same with 50 percent behind the test: slot 112 wrong, `second.Y` right. Form 91's own row (33.9, 65, 65) has slot 112, `width` and `second.Y` wrong, which is what its code shows.

| Form | Change | Size | Different | Lines equal (of 835) | Same shape |
|---|---|---|---|---|---|
| 91 | form 87 without the statement `face = triangle / 3`; the division in both arms | 1,884 | 1,078 | 632 | 744 |
| 92 | form 91 with `pointB - pointA` written out in `vertices[3]` | 1,884 | 1,078 | 632 | 744 |

The main patch is unchanged (form 86, with its two steering statics and the flag). New patch: `-form91`. Dumps: `build/r41/r86` (rebuilt), `build/r41/r91`; those of form 92 were deleted (`build/r41/r92`), its source is `build/r41/r92.cpp`.

**Next visit**

- Start from form 91, not from form 86: its edge loop is natural and has retail's size. Everything that was tuned with the flag and the static (the `do ... while` corner search, the labels `nextBody:` and `nextInfo:`, the pairs written out again, the local `index`) was tuned for a triangle block of 39 and for another name list, and has to be checked again at 33.9.
- First get the names right, because without them the bytes of a form say nothing (form 91 and 92 differ from retail mostly through the registers of the triangle loop): the PHI of `first.X` needs a name below the load of `second.X` (311 in form 91), the PHI of `first.Y` a high one. Compile with `-fdump-tree-pre-details` to read the order in which PRE takes and releases names; `build/r61/nm.py` and `rel.py` list the names per pass.
- Then the frequencies: slot 112 (the slot offset against `count`; needs the triangle block at 40 or more, or the loop latch one unit lower), `width`, `second.Y`, the last two blocks. In this regime the triangle block can only rise through E (a hotter loop head: a neighbour test of 50 percent in one arm gives 37.4 to 38.8) or through direct comparisons.
- Do not repeat: `++edge` in several places, constants for the counter in the arms, the joined last tests, `vertices[3]` written out on form 91, any flag for the body test without the static.

**Compiler findings of this round.** From dumps of compiled forms:

- A `for` with a constant start whose head is reached by two edges (an `if` without `else` directly in front of it, no statement between) has an unknown count at the profile pass: the pass makes a preheader with `PHI <0, 0>`, and the start of the counter is then a name. One statement at the join (here `face = triangle / 3`) restores the known count. This is the finding of FINDINGS45 (worker 3) on a second function, with the cause read from the dump.
- An invariant written in both arms of a switch inside the loop is moved out twice by `lim` and joined afterwards: one division stays, in the order of the arm that `lim` visits first.
- PRE takes the top names of the free list for the PHIs of a preheader that it has to make again; a form with a two-entry loop head therefore shifts the names of everything PRE inserts.

Inferred source in the new patch (form 91): as form 87 (the unused labels `nextBody:` and `nextInfo:`, `bodyVelocity`, `cornerPosition`, `index`, `last`, `infos`, the local `x`); no steering static, no flag.
Not done: no linked run of the unit, because no form matched, and no removal tests. The source of the unit and the config are unchanged. Four attempts were not used: no further form had support from the dumps (the name list of the new regime cannot be calculated from the present dumps).

## Round 62, 2026-12-26 (r62-w2)

Form 91 was rebuilt unchanged with dumps and `-fdump-tree-pre-details` (`build/r41/r91d`): 1,884 bytes, 1,078 different, 632 of 835 lines equal. No attempt. Scripts of this round: `build/r62` (`run.sh` compiles a form with all dumps and PRE details, `mk.py` puts a body into the unit's source, `m1.py` runs the joint model of round 57 on a profile).

### Statement by statement: West Coast Hustle (Android, matched), form 91, retail's listing

West Coast Hustle's retail function (0x31e284 in `libsanangeles.so`) was disassembled for this table. It differs from Miami's retail in three places that decide spellings, marked (W) below.

| Statement | West Coast Hustle | Form 91 | What retail's listing allows | Taken in form 93 |
|---|---|---|---|---|
| count, start, entry | `int count; unsigned short start;` no early return | `const int`, `if (count == 0) return;` | The four vectors are zeroed behind the test of the count (0x30, 0x36). Needs the early return in front of the declarations | form 91 |
| triangle | read once, `if (triangle == 65535) continue;` | map read twice | one `ldrh`, both allowed; the second read only releases one name more | West Coast Hustle |
| corner search | `for (; i < 3; ++i) if (...) break;` | `do { index = triangle + corner; ... } while (++corner < 3)` | the same rotated loop. The local `index` and the `do` were tuned for T = 39 (cost of `corner`, names) | West Coast Hustle |
| three positions | three equal statements with `indices[triangle + ...]` | `cornerPosition` (unsigned sum) for the first, `(corner + 1) % 3 + triangle`, `last + triangle` | 0xd2 `triangle + corner`, 0x11a and 0x162 `remainder + triangle`. Reassociation puts the remainder first whatever the source says. Equal int sums in the loop and behind it are a partial redundancy; PRE removes it only if the `break` edge has 10 or more (it has 4 at T = 34; calculated below) | three equal statements, plain sums |
| `(corner + 2) % 3` | written twice | local `last` | no evidence | written twice |
| facing test | X and Y only | whole vector | Z is subtracted at 0x29c | form 91 |
| body test | nested, velocity copied to a local, steering (`zeroDef`, `c0`, `c1`) | nested, `bodyVelocity()` called twice | both loads in front of the products, X behind the normal | nested, `const b2Vec2 velocity = m_body->GetLinearVelocity();` |
| edge loop | `for (edge = 0; edge < 2; ++edge)`, division in both arms | the same | round 61 | the same |
| switch (W) | `case 0`, `case 1`, no `default`. West Coast Hustle's retail tests all three ways (0x31e5ee `subs`, `cmp #0`; 0x31e722 `cmp #1`, `bne`) | `default`, `case 1` | Miami's retail has one test (`cmp r0, #1` at 0x326 and 0x412) and no third way. GCC 4.4 does not remove the default edge of a switch, so the source is not `case 0`, `case 1` | form 91 |
| arm of edge 0 (W) | direction, pointA, pointB | pointB, direction, pointA | West Coast Hustle's retail hoists the offset of arm 0 first (slot 48, used at 0x31e63e), Miami's the offset of arm 1 (slot 104). So Miami's arm 0 differs from West Coast Hustle's; `pointB` first is the known cause (round 54) | form 91 |
| position | `b2Vec2 position(...)` in front of the scan | the same | 0x37e | the same |
| scan (W) | two `for`, reference, `break` on null, `goto nextEdge` from the inner loop, members read directly | `do while` with two unused labels, flag `found`, `goto` from the loop over `i`, pointer, `GetXForm()` | In Miami the equal case falls through from the second comparison (0x3f6), in West Coast Hustle the unequal one (0x31e694). The cause is not the flag: a condition with a call (`GetXForm()`) gets a cleanup point and goes through `retval`, so both comparisons have 50 percent and the block order takes the rarer successor; without a call the second comparison is the loop exit (3 percent). So Miami's condition holds a call. `found` leaves no code. The reference is excluded: `simple_iv` takes integer and pointer types only, and retail steps the record by 208 (0x476) | two `for`, pointer, `break`, `GetXForm()`, `goto nextEdge` from the inner loop |
| turn | `direction = vector3d(-direction.Y, direction.X, 0)`, then `edgeInfo = info`, then normalize | `infos` first, local `x` | X is loaded first at 0x47e; a load of `m_infos` is needed there for 0x712 | West Coast Hustle |
| delta | `b2Vec2 delta` behind normalize | `deltaX`, `deltaY` | no difference in code | `const b2Vec2 delta(...)` |
| width | `infoCount > 1 ? a : b` | the same | 0x4ae | the same |
| last two tests | two `continue` | nested, with the reference between them | 0x4e0 needs the statement between the tests; the edges are the same either way | form 91 |
| body definition | `position` used again | `pointA / 100` written out again | no difference in code | `definition.position = position;` |
| vertices | member by member, `delta` used | `Set` for 0, 2 and 3, the differences written out again in 2 | each store stands in front of the next product (0x650, 0x66c, 0x684, 0x69c, 0x6a6): member by member | member by member, `delta` |
| store of the body, `break` | the same | the same | 0x6ce | the same |

### Calculated for form 93 (before the compile)

Rules: the profile dump of form 91 (loop exit is a first match: 3 percent in the inner scan loop, 4.5 in the loop over `i`, in the edge loop and at the search `break`; known counts 12/13 and 3/4 for `for`; 50 percent for the two comparisons and for `continue`; 85 for the pointer; 72 for the neighbour tests).

- **Scan with the plain `goto`.** Inner loop: 0.8685 back per turn, so 1,315 entries per 10,000. A share of 0.204 of the entries leaves through the `goto`. The loop over `i` comes back with 0.955 x 0.796, so S = 330.6 and the block behind the scan has 0.1874 S = 62 (round 53 had 331 and 62 for this spelling and did not compile it).
- **Edge loop.** H = S / 0.72 = 459, head test 481, E = 481 x 0.045 + 62 x 0.5 x 0.045 = 23.0, T = E / 0.2875 = 80.1, the two tests behind it 40 and 34. The arms of the width 45 and 17, the created shape 1.4.
- **PRE.** E is 23, so the PHIs of `first` are made (10 is needed). The search loop: body 2.643 T = 212, `break` edge 212 x 0.045 = 9.5. This is on the limit of 10: if PRE counts it as hot it inserts the index load on the other exit and the corner code is not retail's. At T below 79 it is cold. Not decidable by calculation.
- **Block order.** Both comparisons have 50 percent and the block that counts `edge` is rarer than the latch, so the equal case falls through as in retail.
- **Model of round 57** (`build/r62/m1.py`; not confirmed, built on form 76): slots 48, 100 and 116 wrong, `width` in sl, `second.Y` in a register. The same scan with the plain `for` and a flag (S = 121.1) has E = 9.3: below 10, so PRE would not make the PHIs. That is why the flag forms needed `do { } while`.
- **Names.** Not calculable for a new statement list. In form 91 (`r91d`) PRE takes 5 names for the preheader, 57 for representatives and 11 for the chain of the index table before it reaches `first.X` (load 531, PHI 529). The free list has low names at places 66 to 72 (410, 411, 412, 438, 244, 240, 436); the PHI of `first.X` is low and that of `first.Y` high if PRE needs 4 or 5 names fewer in front of `first.X`.

**Prediction for form 93:** the profile above (S 331, 62 behind the scan, H 459, E 23, T 80); the PHIs of `first` made; the scan and the block order of retail; far from retail in slots, because every block outside the scan is 2.6 times as frequent as in form 86 while the block behind the scan is not. This form tests whether the regime of form 86 (S 127) or West Coast Hustle's scan is right.

### Form 93 and the prediction for form 94

Form 93: 1,896 bytes, 1,177 different, 554 of 835 lines equal (attempt 93; `build/r41/r93`, source `build/r62/body93.txt`). The profile dump has the calculated numbers exactly: scan entry 331, 62 behind it, edge loop body 459, head test 481, entry 23, triangle block 80, 40 and 34 behind the two tests, search loop body 212.

- **West Coast Hustle's scan is refuted for Miami.** With every block outside the scan 2.6 times as frequent, `this` gets fp (retail: slot 48, fp holds the address of `direction`), the address of `direction` r9, and `m_infoCount` is spilled in the scan (retail r9). The regime of forms 86 and 91 (S near 127, a flag `found`) stands.
- **The limit of PRE was hit.** The `break` edge of the search loop came out hot (212 x 4.5 percent = 10): PRE put `triangle + 3` and the index load on the other exit (0xca `adds r3, r7, #3`), so the corner code is doubled. Retail has one copy. With equal int sums in the loop and behind it the triangle block must stay below about 79; any form of the 127 regime does.
- **The block order of the scan is retail's with the plain `goto`** (the equal case falls through into the block that counts `edge`), as calculated: the cause is the call in the condition, not the flag.
- **`const b2Vec2 velocity = m_body->GetLinearVelocity();` is wrong**: Y is loaded first and the first product has the velocity in front of the normal (0x2c6). `bodyVelocity()` stays.
- **The turn without a temporary is wrong**: Y is loaded first (0x482). The temporary for X stays; it is the usual way to write a quarter turn.
- Right with the natural spelling: the two remainder sums (`remainder + triangle` at 0x11c and 0x164 from `triangle + (corner + 1) % 3`; reassociation orders by rank), the block at 0x302 (offset of the second corner, division, offset of `corner`), the member by member stores of the vertices.
- First vertex: not readable here (doubled). By the rank rule of the reassociation pass the PHI of `corner` stands in front of the conversion of `triangle` in a plain sum, so retail's `triangle + corner` at 0xd2 still needs the sum made inside `cornerPosition` (calculated, not seen).

Form 94 is form 91 with the natural statements that form 93 did not refute, and nothing else: the triangle read once, the corner search as `for` without the local `index`, the remainders written `triangle + (corner + 1) % 3` and `triangle + (corner + 2) % 3` (no local `last`; the second one written again in the arm of edge 1), `infos` behind the turn, `const b2Vec2 delta(...)` used in the length test and in vertices 2 and 3, `definition.position = position;`, all vertices member by member. It keeps `cornerPosition`, `bodyVelocity`, the temporary `x` and the scan of form 91 with its two labels (source `build/r62/body94.txt`).
Prediction: the profile of form 91 (T 34, E 10, H 176, S 127, 65 and 65) except the search loop (`for`: body 2.643 T = 90, latch 86; form 91 has 93 and 89). The `break` edge has 4, so PRE leaves the corner code alone. Operand order at 0xd2, 0x11a and 0x162 as retail. The names cannot be calculated; they are read from the PRE dump. By the model's row for this profile slot 112, `width` and `second.Y` stay wrong whatever the names are.

### Form 94 and the prediction for form 95

Form 94: 1,884 bytes, **768 different** (form 91: 1,078), 762 of 835 lines equal (form 91: 632) (attempt 94; `build/r41/r94`). The profile is the predicted one (search loop body 90, latch 86; the rest as form 91). The corner code is single, 0xd2, 0x11a and 0x162 have retail's operand order, and the triangle loop from 0x88 to 0x100 has retail's registers (triangle r7, corner r5) for the first time without the flag.
So the natural statements are the better base: the `do ... while` corner search, the local `index`, the local `last`, the map read twice, the pairs written out again and `Set` were all tuned for the profile of the flag and are not needed. Saved as `PhysicAttributesAddCollisionShapes-form94.patch`.

What is wrong in form 94, by cause:

1. **The names of `first.X` and `first.Y` are exchanged.** PRE takes 521 and 519 for `first.X` (PHI high; needs a name below 304, the load of `second.X`) and 517 and 5 for `first.Y` (PHI low; needs a high one). So `first.Y` shares the pseudo of `pointA.y` and `first.X` takes r4: 0x252 to 0x26c, 0x32a to 0x34a, 0x404 to 0x43a, slots 24, 36, 44, 60 and 64.
   The free list at PRE (top first; `build/r61/nm.py r94`): 5 names for the preheader (1, 669, 667, 131, 455), 57 for representatives, 11 for the chain of the index table (432, 237, 168, 429, 526, 524, 522, 520, 518, 525, 523), then 521, 519, 517, 5, 8, 185, 188, 240, 459, 458.
   X low and Y high needs PRE to take 5 or 6 names more in front of `first.X` (X 188 or 240, Y 459 or 458), or 10, 11 or 14 names more on top of the list (X 168, 237 or 90; Y 526, 429 or 432). What stands on top is known: `dce2` releases 6 (two copies of `&s_heightmapPosition->x`, one of `m_infoCount`, two of `second.Z` from the minimum and maximum, one `edge + 1`), `dse1` 8 (the dead stores of the two definition constructors: position twice, type, density, category, mask, group, vertex count), `phicprop1` 9 (two sets of PHIs of `first`, `second`, `direction` and the memory tag at the two-entry loop head, and one of `corner`).
   A pair written out again adds 2 on top; the natural statements only take away. No natural statement that gives 5 or 6 fewer or 10 more was found. PRE inserts `first.X`, `first.Y`, `first.Z` in the order of the SSA versions of their loads in the facing test (268, 271, 274), which the inlined `operator-` fixes.
2. **Slots 112 and 116 exchanged, `second.Y` spilled (0x13e), `width` in sl, the last two blocks exchanged.** These are the four points that the model of round 57 gives for this profile (T 33.9, E 9.75, 65 and 65; `build/r62/m1.py`), so the model holds here. With the scan rows of round 58 and both search loops the model has all slots right only for T from 36 to 39.5 with E 9.75 (`build/r62/m2.py`), and no row has `width` and `second.Y` right as well.
   T = E / 0.2875 cannot move: in this unit `<` and `>` on floats cannot stand in a condition (they may trap, so they stay behind a `bool`), which leaves 50 percent for both tests, and the pointer test has 85.

Form 95 is form 94 with a natural scan in place of the `do ... while` with the two labels: `bool found = false; for (int i = 0; i < m_infoCount && !found; ++i) { for (int b = 0; b < 12; ++b) { if (!body) break; if (...) { found = true; break; } } } if (found) continue;` (source `build/r62/body95.txt`). It is the only scan of plain `for` loops whose edge loop entry reaches 10: with `found` tested inside the loop over `i` and a `for` inside, S is 121.1 and E 9.3, and PRE would not make the PHIs of `first`.
Prediction: inner loop 1,315 entries per 10,000; the loop over `i` has two tests in its head (4.5 percent each), so S = 126.9; the test behind the scan has 50 percent, 63.4 behind it; E = 9.73 (10), T = 33.8 (34), H = 176. PRE makes the PHIs. The tests of `found` leave no code. By the model slot 48 (`this`) goes wrong as well, because the block at 0x47c keeps only about 59 after threading. The block that stores the body has 63.43 x 0.00789 = 0.5003: on the limit, so the last two blocks cannot be called. Names not calculable.

### Form 95 and the prediction for form 96

Form 95: 1,896 bytes, 1,391 different, 352 of 835 lines equal (attempt 95; dumps deleted, source `build/r62/body95.txt`). The frequencies came as predicted (inner loop 1,315, 65 behind the scan, E 11, T 35) and PRE made the PHIs of `first` (X 522 and 529, Y 527 and 525: both high). The form is 12 bytes longer and differs from 0xc on, so the frame is another one.
The scan of plain `for` loops with `&& !found` in the head is refuted; form 94's scan stays.

The ten names in front of `first.X` in form 94 (526, 524, 522, 520, 518, 525, 523 at the end of the chain, then 521, 519, 517) are the PHIs that `vrp1` makes when it threads the triangle loop: two for each of five vectors that live in memory.
The five are `edge1`, `edge2` and the three temporaries of `first = cornerPosition(...)`, `second = packedVertex(...)`, `third = packedVertex(...)` (D.14272, D.14273, D.14274; an assignment makes a temporary and calls `operator=`).
Without the three temporaries six of the ten names are missing, which is the shift of six that puts the PHI of `first.X` on the name of the loop head PHI of `edge2` (240 in form 94, below the load of `second.X`) and that of `first.Y` on a name behind it (458 in form 94, high).

Form 96 is form 94 with the three vectors declared where they get their value (`const vector3df first = cornerPosition(...);` and so on, in the loop; `direction` stays in front). Source `build/r62/body96.txt`. West Coast Hustle declares them in front of the loop and assigns; retail's listing does not show the place of a declaration.
Prediction: the profile of form 94 unchanged (no condition changes). The temporaries and their PHIs at the loop head (456 to 458) and from `vrp1` are gone. The PHI of `first.X` gets a name below the load of `second.X` and the PHI of `first.Y` one above, so 0x252 to 0x26c and 0x404 to 0x43a take retail's registers, if the names released by `dce2`, `dse1` and `phicprop1` stay as they are.
That part is not sure: `phicprop1` releases PHIs of `first` and `second` at the loop head, which may go as well (then the shift is larger than six). The four points of the frequencies (slots 112 and 116, `second.Y`, `width`, the last two blocks) stay wrong.

### Form 96 and the state at the end of round 62

Form 96: 1,864 bytes, 1,361 different, 572 of 835 lines equal (attempt 96; dumps deleted). The prediction failed. With the three vectors declared in the loop the profile stays (T 34, E 10, 65 behind the scan), but the function is 20 bytes shorter and differs from 0x36 on: at 0x36 ours builds an address in r4 (`movs r4, #146; lsls r4, r4, #1; add r4, sp`) where retail has `mov r0, sp; adds r0, #25`, so the vectors lie elsewhere in the frame.
The names moved by far more than six: PRE gives `first.X` 471 and 473 and `first.Y` 474 and 477, all above the load of `second.X`. So the three vectors are declared in front of the loop and assigned, as in West Coast Hustle, and the temporaries of the assignments belong to retail's names.

Forms compiled in round 62 (the rebuild of form 91 for its dumps is no attempt):

| Form | Change | Bytes | Different | Equal lines of 835 |
|---|---|---|---|---|
| 93 | form 91 with all departures from West Coast Hustle taken back that the listing allows, the scan as in West Coast Hustle (two `for`, `goto` out of the inner loop), the velocity as a local | 1,896 | 1,177 | 554 |
| 94 | form 93 with form 91's scan, the velocity by value from the body, the temporary for the quarter turn, the switch as `default` and `case 1` | 1,884 | 768 | 762 |
| 95 | form 94 with a scan of two plain `for` loops, `&& !found` in the outer head | 1,896 | 1,391 | 352 |
| 96 | form 94 with `first`, `second`, `third` declared in the loop | 1,864 | 1,361 | 572 |

Confirmed in round 62:

- The corner search is a plain `for` with `break` over a local `corner`; the triangle is read once into a local; the three vertices are `triangle + corner`, `triangle + (corner + 1) % 3`, `triangle + (corner + 2) % 3` with no local for the index and none for the last corner. This gives retail's registers and operand orders from 0x88 to 0x162 (form 94).
- The switch is `default:` and `case 1:` (retail has one `cmp #1`; West Coast Hustle's retail tests three ways). The quarter turn needs a temporary for `direction.X` (without it Y is loaded first). The velocity is read from the body by value at each use (a local `b2Vec2` loads Y first and turns the operands at 0x2c6).
- West Coast Hustle's scan (direct `goto` out of the inner loop) is not Miami's: `this` takes fp, `m_infoCount` is spilled and the edge that leaves the search loop becomes hot enough for PRE to double the corner code. The scan of two `for` loops with `&& !found` is not it either (form 95).
- `first`, `second` and `third` are declared in front of the triangle loop and assigned (form 96).

Open, for the next visit (base: form 94):

1. The names. From the place of `first.X` the free list of form 94 reads 521, 519, 517, 5, 8, 185, 188, 240, 459, 458. Retail needs the PHI of `first.X` below the load of `second.X` (304) and the PHI of `first.Y` above. That is six names fewer in front (the PHIs of `vrp1` for vectors in memory, two each) or 10, 11 or 14 more on top (the names `dce2`, `dse1` and `phicprop1` release).
   Not tried: vectors in memory other than the three temporaries (`edge1`, `edge2`, `normal` as in West Coast Hustle, which declares `normal` in front and writes the cross product out), and the eight dead constructor stores that `dse1` removes (the default values of the two definitions). Calculate the list with `build/r61/nm.py` before a compile; form 96 shows that a declaration moves more than its own names.
2. The frequencies. Slots 112 and 116, `second.Y` in a slot, `width` in sl and the order of the last two blocks are what the model of round 57 gives for T 33.9 and E 9.75 (`build/r62/m1.py`, `m2.py`); the model has the slots right for T from 36 to 39.5 at that E and never all four. T follows from E through two tests of 50 percent and one of 85, which the unit's flags fix. So either the model misses a term or retail's triangle block has another test; compare the allocation order of form 94 (`build/r41/r94/ira.txt`) with retail at 0x13e first.

Attempts: 4 in round 62 (forms 93 to 96), 96 in total. The unit's source and configuration are unchanged.

Dumps kept: `build/r41/r94` (form 94). Deleted: `build/r41/r91d`, `r93`, `r95`, `r96` (the bodies are in `build/r62/body93.txt` to `body96.txt`; `python build/r62/mk.py <name> <body>` and `bash build/r62/run.sh <name>` make them again).

## Round 63, 2026-12-26 (r63-w1)

Form 94 was rebuilt unchanged with dumps and PRE details (`build/r41/r94`): 1,884 bytes, 768 different, 762 of 835 lines equal. No attempt. Scripts and bodies of this round: `build/r63` (`python build/r62/mk.py <name> build/r63/bodyNN.txt`, then `bash build/r62/run.sh <name>`).
The coordinator's idea for this visit: the scan over the existing bodies as a function of its own with one caller, inlined late (`if (hasShapeAt(position)) continue;`), and the same question for the other pieces of the function.

### The inliner's rules for such a function (GCC 4.4, `-finline-limit=72`; read from `build/r41/r94/r94.cpp.045i.inline` and the rules of the earlier rounds)

- Retail's symbol list has no further local or global function of `PhysicAttributes.cpp` near this one, so the piece left no copy. A member function that is not `static` at file level keeps a copy (global, or weak for `inline`; a weak one is also excluded from "functions called once"). So only a file `static` function fits. The unit already has three matched functions with such a helper: `heightmapCenter` (65 insns), `canPlayerClimb` (47), `ignoresOwner` (143), all listed under "Deciding on functions called once".
- A `static` function with one caller is inlined early (before the profile pass, profiled inside the caller) when it has fewer than 36 insns, and late (after the profile pass of both functions) from 36 on. The count is taken after the early passes: 2 per condition, 1 per arithmetic statement, 10 per division, 0 for loads, copies and conversions.
- The scan alone has about 22 (seven conditions, four or five sums and products; form 41's scan of one `PhysicInfo` with the two divisions had 37). So a function that takes the finished `position` is inlined early. It is late only if it does the two divisions itself (about 42): it takes the point, not the position, and the caller writes `pointA / 100` again for the body definition (West Coast Hustle writes it again there too).
- After late inlining GCC rebuilds every block frequency from the edge probabilities (form 41), so the scan is not "scaled by the call". What a late function keeps is its own edge probabilities, and what changes in the caller is the test of the result (50 percent, `continue`) in place of the two ways out of the scan.

### Calculated profiles (rules of rounds 58 to 62; H = S / 0.72, E = 0.0471 H + 0.0225 C, T = E / 0.2875)

| Scan as a function | S | A, C (stale 50 percent of S) | E | T | Verdict before a compile |
|---|---|---|---|---|---|
| two `for`, `return true` in the inner loop (the natural one), early or late | 331 | 165 | 25.4 | 88 | excluded: this is form 93's regime (every block outside the scan 2.6 times as frequent), and the `break` edge of the corner search has 10.5, so PRE doubles the corner code (limit T below 79) |
| `PhysicInfo` searched by an inline member (`for`, three returns), loop over `i` in the late function | 121.1 | 60.6 | 9.29 | 32.3 | excluded: E below 9.5, PRE makes no PHIs of `first`; and the block that counts `i` keeps 277 (forms 36, 37, 41) |
| the same with `do ... while` in the member | 126.7 | 63.35 | 9.72 | 33.8 | not excluded by E; the 277 defect expected |
| `for` with `&& !found`, `return found` (form 95's scan) | 126.9 | 63.43 | 9.73 | 33.8 | not excluded by E; block that stores the body 0.5003 (on the limit) |
| form 94's scan (`do ... while`, `found`, the two labels) with `return true` | 126.7 | 63.35 | 9.72 | 33.8 | not excluded |

- The early return estimate (39 percent) never applies in the scan: every `return true` leaves a loop, and the loop exit estimate is a first match. `return false` is the last statement and has none.
- The call estimate does not reach the neighbour tests: the block with the call is the join of the two arms, and neither test dominates it (finding of round 50). The test of the result itself has 50 percent: its false arm starts with the block of the quarter turn, which holds no call (`normalize()` stands behind the constructor's label in the next block).
- So no helper moves T: T = E / 0.2875 with E pinned at 9.7 by S. What a helper does change is the block behind the scan: 0.5 S = 63.35 in place of 0.512 S = 64.9, kept after `vrp1` threads the result. Round 54 asked for exactly this: 60 or more (slot of `this`) and 63.4 or less (the block that stores the body gets 0.4998 and rounds to 0, so the last two blocks come in retail's order).
- Model of round 57 (`build/r62/m1.py`, row S 126.9, A = C = 63.4): slot 112 wrong, `width` in sl, `second.Y` spilled. So of the four points of cause (b) a helper can only solve the last two blocks.

### The other pieces as functions (calculated, not compiled)

- **The choice of the edge's points** (the `switch`): forms 17 to 57 had it as a late function; round 51 took it back because retail's block order and the age of the corner offsets need the tests in the function. As a function that gets `edge` by value it is early (no division: about 20 insns) and changes nothing; late it needs the counter by reference. Nothing new.
- **Storing the created body** (`for (b < 12) if (!bodies[b])`): about 8 insns, always early, and a `return` in place of the `break` leaves the same two exits of 4.5 percent. The block that stores has entry x 0.38 either way; no change.
- **The creation of the wall**: with its ten divisions it is late (above 100 insns). The test in front of it stays a loop exit (4.5 percent, first match; the call estimate is ignored), so E and T do not move. Inside, the frequencies are 1 or 0 in both spellings. It would move the names (the eight dead stores of the two definitions that `dse1` releases would belong to the inlined body) and the constructors' place in the frame; not calculable, and retail's frame (definitions at the same offsets as form 94) gives no reason for it.

### Cause (a): where the names in front of `first.X` come from (dumps of form 94)

- PRE takes values in the order of their value ids, and SCCVN hands out value ids in rising order of the SSA version of each value's leader. The leaders of the three loads inside the edge loop are `D.14452_78 = first.X` and `D.14453_79 = first.Y` (from `pointB = b2Vec2(first.X, first.Y)`, the first statement of the arm of edge 0) and the load of `first.Z` in `first - second`. So the order X, Y, Z is fixed by the argument order of the constructor; every natural spelling of the arms reads X before Y. With the order Y, X the present list would already fit (Y 521 and 519, X 517 and 5).
- The list below the chain is what `dce1` released first, bottom up: 458, 459, 240, 188 (assertions of `vrp1`), 185, then 8 (`retval` of the comparison) and 5 (`found`), then the ten PHIs of `vrp1` (517 to 526). 5 and 8 are names of the scan from the first SSA numbering. In a late function these two get high names, so the PHI of `first.Y` (now 5) would be high without any change of count; the PHI of `first.X` (519) stays high unless the count moves as well.
- Six fewer in front or 10, 11 or 14 more on top (round 62): no natural statement found. The temporaries of the three assignments are needed (form 96).

### Prediction for form 97 (written before the compile)

Form 97 is form 94 with one change: the scan of form 94, unchanged with its two labels, stands in `static bool hasShapeAt(const PhysicAttributes* attributes, float x, float y)`, which divides by 100 itself and returns true where form 94 has `goto nextEdge`; the caller has `if (hasShapeAt(this, pointA.x, pointA.y)) continue;` and `definition.position = b2Vec2(pointA.x / 100.0f, pointA.y / 100.0f);` (source `build/r63/body97.txt`). The point goes in as two floats so that `pointA` is split by the early SRA pass as in form 94.
Prediction: the inliner lists it under "functions called once" with 38 to 44 insns. Profile after inlining: scan entry 127, loop over `i` 1,440 and 1,375, 63 in the three blocks behind the scan (form 94: 65), the arms of the width 46 and 17, 32 in front of the last test, the block that stores the body 0; E 10, T 34, H 176 as form 94. PRE makes the PHIs of `first`.
Code: the last two blocks in retail's order; slots 112 and 116, `second.Y` and `width` as in form 94. The names cannot be calculated: if the list keeps its order, the PHI of `first.Y` becomes high and that of `first.X` stays high (both high, as in form 91), and then the registers of the triangle loop are wrong and the form is worse than form 94 in bytes. The compile is made for the PRE dump: it shows the list of a late scan.

### Form 97 and the prediction for form 98

Form 97: 1,884 bytes, 1,056 different, 627 of 835 lines equal (attempt 97; `build/r41/r97`). Every calculated point came out:

- The inliner: `hasShapeAt` has 38 insns, is not inlined early and is listed under "Deciding on functions called once" (net change -15 insns).
- The profile after inlining (`055t.ccp2`): scan entry 127, 1,375 and 1,440 in the loop over `i`, 63, 63, 63 behind the scan, 17 for the cheaper arm of the width, 32 in front of the last test, no frequency (0) for the block that stores the body; edge loop entry 10, triangle block 34, edge loop body 176.
- **The last two blocks are in retail's order** (0x71a the address for the minimum, 0x726 the store of the body), for the first time without a steering static. So this point of cause (b) is solved by a test of the scan's result at 50 percent behind the scan, which is what a function gives.
- Slots 112 and 116, `second.Y` (spilled) and `width` (sl) are as in form 94, as the model said.
- The names: PRE gives `first.X` 513 and 520 and `first.Y` 518 and 516, both PHIs high, as expected. That is the cause of nearly all the bytes that form 97 has more than form 94 (the registers from 0x80 to 0x260 and in the two arms).

The list of a late scan, read from the PRE dump (`build/r61/nm.py r97`, `rel.py r97`): 5 names for the preheader, 57 representatives (the first three are 497, 432, 405, which `dce2` released: it releases 8, form 94 has 6; the two more are the pair of `pointA / 100` written again), the chain 68, 109, 110, 404, 45, 282, 212, 521, 519, 517, 515, then 513, 520 (X), 518, 516 (Y), 514, 512 (Z), 498, 495, 493, 161, and below that 164 and the assertion names 436 to 431.
Against form 94: the names of the scan (5 and 8 there) are now 493 to 498, behind the ten PHIs of `vrp1` (512 to 521), and three low names (45, 282, 212) stand in front of the ten. The load of `second.X` is 280.
X low and Y high in this list needs six names more on top (X 282 and 212, Y 521 and 519), or eight or nine names more taken in front (X 493 and 161 or 161 and 164, Y 164 and 436 or 436 and 435). Five or seven on top do not fit (212 and 521; 45 and 282, which is above 280).

Form 98 is form 97 with the natural signature: `static bool hasShapeAt(const PhysicAttributes* attributes, const b2Vec2& point)`, called as `hasShapeAt(this, pointA)` (source `build/r63/body98.txt`). `pointA` then has its address taken until the function is inlined, so the early SRA pass leaves it in memory and the late one (073t) splits it.
Prediction: the inliner and the profile as form 97 (38 insns, late; 127, 63, 63, 63, block that stores the body 0), the last two blocks in retail's order, the three other points of (b) unchanged. Names: by the finding of round 45 (worker 3) an aggregate passed by reference to a late function releases one name per store and PHI when it is split, here four stores and one to five PHIs, and the split takes names from the top of the list at that moment. The net shift cannot be calculated; the form fits only if it is six on top. Risk: `pointA` in memory during the early passes changes the PHIs of `pointA` and `pointB` and with them the slots 24, 36, 60 and 64.

### Form 98 and the state at the end of round 63

Form 98: 1,884 bytes, 1,055 different, 621 of 835 lines equal (attempt 98; `build/r63/body98.txt`).

- As predicted: 38 insns, inlined late ("functions called once"); the profile is that of form 97 to the number (127, 1,375, 1,440, 63, 63, 63, 17, 32, edge loop entry 10, triangle block 34); the last two blocks in retail's order; slot 112 and 116 exchanged, `second.Y` spilled, `width` in sl.
- The names, which the prediction left open: the late SRA pass (073t) releases 54 names and makes 92, so it uses up the whole free list. PRE gets only 33 of its 57 representatives from the list and takes new names from 676 on. `first.X` is 711 and 712, `first.Y` 713 and 714, `first.Z` 715 and 716, all above every other name. A point passed by reference to a late function therefore cannot give a low PHI of `first.X`; the form is closed.

Forms compiled in round 63 (base form 94, nothing else changed):

| Form | What | Bytes | Different | Lines equal |
| --- | --- | --- | --- | --- |
| 94 | rebuilt unchanged for the dumps (no attempt) | 1,884 | 768 | 762 of 835 |
| 97 | the scan as `static bool hasShapeAt(attributes, x, y)`, inlined late | 1,884 | 1,056 | 627 of 835 |
| 98 | form 97 with `const b2Vec2&` in place of `x, y` | 1,884 | 1,055 | 621 of 835 |

Form 94 stays the best form without a steering static (768). Form 97 is saved as `PhysicAttributesAddCollisionShapes-form97.patch` because it is the only form without a steering static that has retail's order of the last two blocks; it is not a better base by bytes.

What round 63 settles:

1. A scan helper is possible by GCC's rules only as a file `static` function of 36 insns or more (late). The natural spelling with two `for` loops and `return true` inside gives S 331 in front of the scan and T 88, so PRE would double the corner code: excluded by calculation. Only the scan of form 94 (do-while over twelve bodies, `found`, test behind the loop) with `return true` keeps S 127 and T 34.
2. The late helper gives 0.5 S = 63 behind the scan and with it retail's last two blocks. It does not move slot 112, `second.Y` or `width`: these three points of cause (b) are the same in forms 94, 97 and 98, at 63 as at 88 behind the scan. They are therefore not a matter of the frequency behind the scan alone.
3. The late helper makes cause (a) worse: the scan's names come after `vrp1`'s PHIs, both PHIs of `first` are high. It would need exactly six more released names on top of the list at PRE.
4. The other pieces as functions (edge-point choice, storing the body, wall creation) were calculated only: none changes a frequency that the four points depend on, and each is under 36 insns or needs the caller's locals by reference (form 98 shows what a reference costs).

Next visit: do not repeat a helper variant without first writing down a statement list that gives six names on top in form 97's list (chain 68, 109, 110, 404, 45, 282, 212, 521, 519, 517, 515). The open part of (b) should be read from `ira.txt` of form 97 against form 86 (the form with 54 bytes): which conflicts of `second.Y` and `width` differ, with the last two blocks already equal.

Attempts: 2 in round 63 (forms 97 and 98; 4 of the 6 allowed were not used, because no further form had a calculation behind it), 98 in total. The unit source and the configuration were not changed.

Inferred statements in the saved form 97 (on top of form 94's): the function `hasShapeAt` itself and its two labels `nextBody` and `nextInfo`.

## Round 64, 2026-12-26 (r64-w1)

Form 94 was rebuilt unchanged with dumps and PRE details (`build/r41/r94`): 1,884 bytes, 768 different, 762 of 835 lines equal. No attempt. Bodies of this round: `build/r64` (`python build/r62/mk.py <name> build/r64/bodyNN.txt`, then `bash build/r62/run.sh <name>`).

### Cause (a): which loads lead the values of `first.X` and `first.Y` (correction of round 63)

Read from `build/r41/r94/pre.txt`:

- The values that PRE inserts at the head of the edge loop have the ids 0196 (`first.X`), 0199 (`first.Y`) and 0202 (`first.Z`). The ids are three apart, so the leaders are not versions 78 and 79 (they would be neighbours). The lines `exp_gen[19]` and `tmp_gen[19]` show them: `pointA$x_317 (0196)`, `pointA$y_320 (0199)`, `D.27635_323 (0202)`. These are the three loads of the inlined `operator-` in `direction = third - first`, the first statement of the arm of edge 1. `pointB$x_78` and `pointB$y_79` (arm of edge 0) get the value numbers of 317 and 320 ("Setting value number of pointB$x_78 to pointA$x_317").
- Why: all loads in the edge loop are in one strongly connected component (they feed the stores of `direction`, and `normalize()` defines the memory of `first` again). SCCVN sorts a component by the reverse postorder of the blocks and then by statement, and the first load visited becomes the value number. The arm of `case 1` comes first in reverse postorder (it is the second edge of the switch). Value ids are then handed out in rising order of the version of each leader, and PRE takes the values of a block in rising order of id.
- So the order of the three values is the order of the versions of the first load of each member in the arm of `case 1`. FRE keeps the first load in the block, here those of `operator-` (316 to 324, made by the early inliner in statement order).
- Calculated for the natural spellings (all give X, Y, Z):
  - `direction` first, then the points by constructor, `Set`, member by member, or as `vector2d<float>` (West Coast Hustle): leaders are the loads of `operator-`, X 317, Y 320, Z 323.
  - points first, then `direction`: leaders are the argument temporaries of the point, numbered by the first SSA pass in statement order (X 101, Y 102), Z 323.
  - an inline conversion function (by reference or by value, returning a `b2Vec2` or filling one): it is inlined early, the early inliner copies statements in order and gives new rising names; by value the copy constructor of `vector3d` (user defined in this unit) loads X, Y, Z in order.
  - arms in the other order, or `if (edge == 1)`: only changes which arm leads; in the arm of edge 0 the leaders are 78 and 79 (X first) or the loads of `first - second` (303, 306).
  - Only two things make a Y load with a lower version than the X load: loads that SRA makes for a copy of a plain aggregate (it makes y first: `pointB$y_384`, `pointB$x_385`), and names from the free list. `first` is a `vector3d` with a user copy constructor, so no plain copy reads it; a late function gets names from the free list, but a conversion function is far below 36 insns and is inlined early.
- Result: no natural spelling gives the order Y, X. The idea can only be tested with a statement that reads Y first.

### Prediction for form 99 (written before the compile)

Form 99 is form 94 with one change, in the arm of `case 1`: `const float firstY = first.Y;` in front of `direction = third - first;`, and `pointA = b2Vec2(first.X, firstY);` (source `build/r64/body99.txt`). The statement is inferred and steering; it is compiled to decide whether the order of the two values alone gives retail's names.
Prediction: the profile of form 94 unchanged (no condition changes). FRE keeps `firstY` (a low version, numbered by the first SSA pass in the arm of `case 1`) for `first.Y` and 317 for `first.X`; the value of `first.Y` gets a lower id than that of `first.X`, and PRE inserts Y first. If the free list keeps its order (521, 519, 517, 5, 8, 185), `first.Y` gets 521 and 519 (PHI high), `first.X` 517 and 5 (PHI low), `first.Z` 8 and 185, and 0x252 to 0x26c, 0x32a to 0x34a and 0x404 to 0x43a take retail's registers and slots 24, 36, 44, 60 and 64. The list may move by one name, because FRE now removes 320 and keeps the local's name; then the form fails. Cause (b) (slots 112 and 116, `second.Y`, `width`, the last two blocks) stays as in form 94.

### Form 99 (attempt 99)

Form 99: 1,884 bytes, **623 different** (form 94: 768), 782 of 835 lines equal (form 94: 762). Dumps `build/r41/r99`. The prediction held to the name: PRE inserts `first.Y` first with 521 and 519 (PHI high), then `first.X` with 517 and 5 (PHI low), then `first.Z` with 8 and 185; the free list did not move. The profile is that of form 94.
0x252 to 0x26c, 0x32a to 0x34a and the arms from 0x416 on now have retail's registers, and slots 24 and 36 hold what retail holds. So cause (a) is the order of the two values and nothing else, and the order is decided by the version of the first load of each member in the arm of `case 1`.

What is left in form 99, by cause (read from `build/r41/r99/ira.txt`; `build/r64/refs.py` lists the references of a pseudo by block, `build/r64/slotmap.py` the stack offset of each spilled pseudo, `build/r64/psim.py` replays the pushes of loop 1 with other block frequencies):

1. **Slots 44, 60 and 64 (0x378, 0x37c, 0x3a6, 0x41e to 0x4a0, 0x4e2, 0x716).** Not part of cause (a). Slots are handed out by the summed frequency of each group of spilled pseudos, ties by pseudo number. Form 99: `pointB$x` (r165, 28) with two triangle values (46 in all), `pointB$y` (r166) with one (36), the copy of `m_infos` (r635, 28) alone. Retail has the copy of `m_infos` in the first of the three slots.
   Form 86 has retail's order, and there the copy is `prephitmp.5186` (r146, a PHI that tree PRE makes from two loads, one at the entry of the scan and one on the way around it), which stands in front of r166 and r167 by number and takes the triangle values. In forms 94 and 99 `infos = m_infos` stands behind the stores of the quarter turn; these stores stand between the loads for the tree passes (the load of `this->m_infos` has `direction` among its virtual operands), so tree PRE leaves the load alone, the user variable `infos` gets a high pseudo (r589, split to r635 in the edge loop), and only the RTL pass removes the load.
   So `infos` is read in front of the quarter turn, as in forms 86 and 91. Round 62 moved it behind the turn together with other statements; it was never tested alone.
2. **`second.Y` (r158) spilled and `third.Y` (r154) in r9, retail the reverse; with it slots 24 and 28 from 0x100 to 0x1fa.** r158 has four references and is pushed as a possible spill with priority 2 (cost 96), r154 with priority 4 (cost 72), so r154 is popped first and takes the last register. The replay (`psim.py r99 <block>=<frequency>`) pushes r158 behind r154 when one of these single numbers changes: the triangle block (bb8) at 40 or more (now 34); the preheader of the edge loop (bb10) at 30 or more (now 27); **the block behind the length test (bb31, 0x4e0) below 30 (now 32)**. Not: the loop latch, the corner search, the edge loop body, the scan, the block at 0x47c.
3. **Slots 112 and 116.** `count` (r202) has 1 + 1 + 4 (two references at the entry, one in the latch of the triangle loop at 47), the slot offset (r215) 1 + 3 + 3 (preheader, triangle block at 34, block behind the length test at 32). Retail needs `count` not below the offset (the lower number wins a tie). Single numbers: the latch at 50 or more (triangle block at 36.2 or more), or the block behind the length test below 30.
4. **`width` in sl inside the edge loop (0x4b4 to 0x528), retail r4 there and sl only from 0x528 on.** The allocno of `width` in the edge loop (a284) costs 20 in a high register: 4 for each unit of its two definitions (the arm of 200 at 18 counts 1, the arm of 300 at 47 counts 4). The parent has sl, and the allocno keeps the parent's register as long as the high register is not dearer than the moves at the border. Form 86 (arms 32 and 32, 3 + 3 units, cost 24) has r4. With the plain test (27 and 73 percent) 6 units need the block in front of the choice at 68.5 or more (now 65).
   The extra `mov sl, r4` at 0x4b4 takes one reload register more than retail, which turns the rotation of the reload registers behind it: 0x4e0 to 0x4ec and 0x404 to 0x410 follow from this point.
5. **The last two blocks.** As rounds 54 and 63 found: the block that stores the body must round to 0; it is the block behind the length test times 0.0158, so below 30 it is 0.47 or less.

So one number, the block behind the length test (0x4e0) between 20 and 29, gives points 2, 3 and 5 together. Alone it breaks slots 92 to 108: the three components of `normal` (r177 to r179: twice the triangle block, bb11, once the block behind the length test = 6 + 1 + 3 = 10) must not fall below r210 and r212 (preheader of the edge loop 2, one arm 8 = 10). With 2 for the block behind the length test they need the triangle block at 40 (8 + 1 + 2 = 11 against 3 + 8).
Together with `this` (r222: 37 against 37 for the addresses of `second` and `third`; at a triangle block of 40 it needs the block at 0x47c at 70) the numbers that fit all slots are: triangle block 40 to 43, block at 0x47c 70 to 89, block behind the length test 20 to 29. This is the result of the model of round 60 (T 40 to 43, A 70 to 89, C below 60), now read from the dump of a form with retail's names. The share of the block at 0x47c that passes the length test is then 0.23 to 0.41, not 0.5.

### Prediction for form 100 (written before the compile)

Form 100 is form 99 with one change: `PhysicInfo* const infos = m_infos;` stands in front of the temporary `x` and the quarter turn (source `build/r64/body100.txt`).
Prediction: the profile unchanged. Tree PRE makes a PHI of `this->m_infos` at the join behind the scan (one load inserted on the way around the scan); it is taken after `first.Z` (its block lies deeper in the dominator tree), so the names of `first.X` and `first.Y` stay. The PHI's variable gets a low pseudo, in front of `pointB$x`, and takes the first of the three slots: 44, 60 and 64 as in retail. Everything else as form 99. Risk: the number of representatives (57) changes and moves the names of `first`.

### Form 100 (attempt 100) and the state at the end of round 64

Form 100: 1,884 bytes, 618 different, **792 of 835 lines equal** (attempt 100; dumps `build/r41/r100`, saved as `PhysicAttributesAddCollisionShapes-form100.patch`). The prediction held: slots 44, 60 and 64 are retail's, the names of `first` did not move (Y 521 and 519, X 517 and 5), the profile is unchanged. The byte count is high only because the code between 0x14c and 0x19e and between 0x406 and 0x528 stands two bytes off; 43 lines differ.

Forms compiled in round 64 (base form 94; the rebuild of form 94 is no attempt):

| Form | Change | Bytes | Different | Lines equal of 835 |
| --- | --- | --- | --- | --- |
| 99 | form 94 with `const float firstY = first.Y;` in front of `direction = third - first;` in the arm of `case 1`, and `pointA = b2Vec2(first.X, firstY);` | 1,884 | 623 | 782 |
| 100 | form 99 with `PhysicInfo* const infos = m_infos;` in front of the quarter turn | 1,884 | 618 | 792 |

Settled in round 64:

1. **Cause (a) is solved by the order of two values, with one inferred statement.** The leaders of `first.X` and `first.Y` are the first loads of each member in the arm of `case 1` (not versions 78 and 79 of the arm of edge 0, as round 63 wrote). No natural spelling numbers a Y load below an X load (list above), so the local `firstY` stays as an inferred, steering statement. It leaves no code.
2. **`infos` is read in front of the quarter turn** (slots 44, 60, 64).
3. **What is left is one profile**, read from a form that has retail's names (units of ten, the way IRA counts): the triangle block at 4 (40 to 43, now 34), the block at 0x47c at 7 (70 to 89, now 65; 68.5 is enough for `width` alone), the block behind the length test at 2 (20 to 29, now 32), with the scan entry (127), the edge loop body (176) and its arms (88) as they are. Each point of cause (b) and the number that decides it:
   - `second.Y`: the triangle block at 40, or the block behind the length test below 30 (replay of the pushes, `build/r64/psim.py`).
   - slots 112 and 116: `count` 2 + latch against the slot offset 1 + triangle block + block behind the length test; at a triangle block of 40 the block behind the length test must count 2.
   - `width` (and through the reload rotation 0x404 to 0x410 and 0x4e0 to 0x4ec): the two arms of the choice must count 6 together (now 1 + 4): the block at 0x47c at 68.5 or more.
   - the last two blocks: the block behind the length test at 31 or less.
   - not to break: `normal` in slots 92 to 100 (needs the triangle block at 40 once the block behind the length test counts 2), `this` in slot 48 (needs the block at 0x47c at 70 once the triangle block counts 4).
4. Idea (3) of the coordinator (the scan as a late static function on top of the solution of (a)) is excluded by calculation: in form 97's list the pair behind the first one is 518 and 516, so with Y first the PHI of `first.X` is high.

Not found: a natural statement that gives these three numbers. Calculated and excluded: the share that passes the length test is 0.5 for every spelling of the test itself (`continue` or nested); the call estimate (29 percent) would need a call in the block behind the test at the profile pass, which only a late function holding the last test and the creation of the wall would give; that form was not calculated to the end (its names and the frequencies inside the function are open) and not compiled. The triangle block at 40 needs 3.2 to 4.1 leaving through the `break` (now 1.5) or 0.22 to 0.235 of the triangle block reaching the edge loop (now 0.2875).

Next visit (base: form 100):

- The pseudo numbers in the list above are those of form 99. In form 100 the triangle values stand one higher (`second.Y` r159, `third.Y` r155; `psim.py r100 31=29 w=159,155` gives the same answers: r159 is pushed in front of r155 as the form stands, and behind it with bb8 at 40, bb10 at 32 or bb31 at 29).
- Look for the three numbers together, not one by one; `build/r64/refs.py r100 <pseudo>` and `build/r64/psim.py r100 <block>=<frequency>` check a calculated profile against the slots and the push order before a compile. The block numbers of the RTL are those of `build/r41/r100/asmc.txt` (bb8 triangle block, bb10 preheader of the edge loop, bb27 block at 0x47c, bb28 and bb29 the arms of the width, bb30 the length test, bb31 the block behind it, bb48 the latch of the triangle loop).
- The block at 0x47c needs 0.54 or more of the scan entry (now 0.512), with the scan entry below 129.6 (the arms of the edge loop must stay at 8).
- Do not repeat: any spelling of the arms for cause (a) (all give X first), the scan helper of forms 97 and 98, `infos` behind the turn.

Attempts: 2 in round 64 (forms 99 and 100; 4 of the 6 allowed were not used, because no further form had a calculation behind it), 100 in total. The unit source and the configuration are unchanged; no linked run of the unit, because no form matched.

Inferred statements in form 100: `const float firstY = first.Y;` (new, steering), and those of form 94: `cornerPosition`, `bodyVelocity`, the temporary `x` of the quarter turn, the flag `found` with the `do ... while` scan and its two unused labels `nextBody` and `nextInfo`.

Dumps kept: `build/r41/r100` (form 100), `build/r41/r94`, `build/r41/r86`. Deleted: `build/r41/r99` and `build/r41/r99.ira` (source `build/r64/body99.txt`).

## Round 65, 2026-12-26 (r65-w1)

Form 100 is the base; its dumps (`build/r41/r100`) were read, not rebuilt. Bodies of this round: `build/r65`. The coordinator's idea for this visit: calls that stand in an arm at the profile pass and are gone later (GCC's call estimate: 29 percent for an edge into a block that the test dominates, that does not postdominate it and that holds a call with side effects).

### (1) Every callee of form 100, from `r100.cpp.028t.einline2` and `r100.cpp.045i.inline`

| Callee | Insns | Taken | At the profile pass | Real declaration and whether it can be late |
|---|---|---|---|---|
| `vector3d::dotProduct` (three uses) | 5 | early | no call | `T dotProduct(const vector3d<T>&) const`, one line. Early as long as the caller does not grow; it would need 17 insns or more. By value, a cast or a template result add no insn. Cannot be late. |
| `vector3d::operator-` (four uses) | 9 with the constructor | early | no call | cannot be late |
| `vector3d::crossProduct` | 28, 15 after the early passes | **late** (growth +1) | a call in the triangle block | already late |
| `packedVertex` (three, one through `cornerPosition`) | growth 2, 2, 10 | **late** | three calls in the triangle block | already late |
| `vector3d::normalize` (two) | not inlinable (declared only) | never | a call, also in retail | stays |
| `cornerPosition`, `bodyVelocity` (`GetLinearVelocity`), `GetXForm`, `minReference`, `maxReference`, constructors of `vector3d`, `b2Vec2`, `b2BodyDef`, `b2PolygonDef`, `operator=`, placement `new` | below the cost of a call | early | no call | all below 17 insns; a division counts 10, none of them holds one |
| `CustomAlloc`, `Box2DUserInfo::Box2DUserInfo`, `b2World::CreateBody`, `b2Body::CreateShape` | external | never | calls behind the last test | the last test is a loop exit (first match), a call there changes nothing |

So the function already holds late calls at the profile pass (cross product, three vertices), but they stand in the triangle block, which no test guards. None of the small Glitch or Box2D functions can be late: the early inliner takes every callee that does not make the caller larger, and the real one-line bodies are far below the cost of a call.

### (2) What a call in each arm would do (rule read from the profile dump of form 100; the estimate looks at the first block of the arm only)

- Triangle side. Blocks: test of the facing product (bb13), `continue` (bb14, empty), body test (bb15), velocity (bb16; the second product stands behind the constructor's label in bb17), `continue` (bb18), preheader (bb67). A late `dotProduct` or `operator-` stands in the block of its own test: no change. A late velocity accessor stands in bb16: the pointer estimate and the call estimate combine to 0.698, the share that reaches the edge loop rises to 0.3255, the triangle block falls to 30. Wrong direction.
- With P1 (facing test passes), Pb (body present), P2 (second test passes) each 0.5/0.85/0.5, 0.29 or 0.71 (a call in one arm) and 0.698 or 0.933 for the body, the share P1 x (1 - Pb + Pb x P2) is in the window only for 0.29 x 0.7535 = 0.2185, 0.29 x 0.798 = 0.231 and 0.71 x 0.337 = 0.239, each with two or three calls.
- The block order (replayed with `build/r41/bbro_zero.py` on the dumps of form 100, base reproduced): P1 = 0.29 moves the latch of the triangle loop behind the triangle block; any change of Pb moves the preheader to the end. Only P1 0.5 or 0.71 and P2 0.29, 0.5 or 0.71 with Pb 0.85 keep retail's order, and their shares are 0.2875, 0.198, 0.377, 0.408, 0.2815, 0.535: none gives a triangle block of 40 to 43 (34, 49.2, 25.9, 23.9, 34.6, 18.2 with E 9.75).
- Edge loop. The two arms hang on a `switch` (no estimate is used for more than two edges); the neighbour tests lead to the join or to `continue`; nothing to gain.
- Scan. Both ways out of the loop over `i` are loop exits (first match, 9 percent shared by two exits), so the block at 0x47c is 0.045 / (0.045 + 0.955 x 0.045) = 0.5115 of the scan entry whatever stands in the arms; `normalize()` stands behind the constructor's label and the test of `found` is the loop exit. A test of `found` behind the loop gives 0.5 (63.4), with a call in the `continue` arm 0.71 (90), with `== 1` 0.72 (91); with a call on the other side 0.29. 70 to 89 is not reachable with the scan entry at 127.
- Length test. A call in the block behind it gives 0.29: 64.9 x 0.29 = 18.8. The products of the last test are a `dotProduct` (5 insns, early), so no natural callee stands there.
- The limit "E of 9.5 or more for PRE" of rounds 58, 62 and 63 does not hold for this form: at PRE the loop head has two entry edges (3 and 7) and PRE's own preheader gets the frequency of the head minus the latch edge (176 - 149 = 27; the latch lost 25 when `dom1` threaded the neighbour tests). So a lower E does not stop the PHIs of `first`.

### (3) and (4)

- A length function of its own (`LengthSquared`, `getLengthSQ`) stands in the block of the length test itself and holds no division (retail divides the sum by 10000 once), so it is early and changes nothing. The product in a local in front of the test would move the record address behind the products; retail has the address first (0x4e0 to 0x4ec).
- No callee can be late, so no late function moves the names; `firstY` stays.

### What is left as a tool: the unit's empty late call

`trace(PhysicTrace<int>::event)` (defined in this unit for `CappingCollisionManager::arrange` and `SetHeightAttributes`; `extern template`, inlined late, leaves no code) is exactly a call that is there at the profile pass and gone later. It is inferred and steering. Windows with it, all slots of round 64 taken as they stand:

- behind the length test: C = 18.8 (one unit), E = 8.29 + 0.85 = 9.14, T = 31.8. By round 64's sums this gives `second.Y`, slots 112 and 116 and the last two blocks, and breaks `normal` in slots 92 to 108 (2 x 3 + 1 + 1 = 8 against 10) unless the triangle block counts 4.
- the triangle block at 4 with retail's block order needs P2 = 0.29 (a call behind the second test, inside the body arm): T = 9.14 / 0.198 = 46.2 (above the 43 of round 60's model: the head of the triangle loop then counts 6).
- `width`: `if (m_infoCount > 1) { trace; 300 } else 200` gives 0.525 and 0.475 (34 and 31: 3 + 3 units, as form 86).

### Prediction for form 101 (written before the compile)

Form 101 is form 100 with one change: `trace(PhysicTrace<int>::event);` as the first statement behind the length test, in front of `PhysicInfo& info = infos[slot];` (source `build/r65/body101.txt`). Inferred and steering.
Prediction: the profile dump has "call heuristics" 29 percent at the length test; the block behind it 19, the edge loop entry 9, the triangle block 32, the head of the triangle loop 44, the search loop 84 and 80, the block that stores the body 0; scan entry 127, edge loop body 176, 65 behind the scan unchanged. The PHIs of `first` are still made (PRE's preheader stays 27) with the names of form 100 (the call's virtual names are released before the alias pass and taken again by it; the list at PRE keeps its order).
Code: the last two blocks in retail's order, slots 112 and 116 as retail, `second.Y` in r9 and `third.Y` spilled as retail; `width` still in sl; slots 92 to 108 may go wrong (`normal` 8 against 10). Risk: the block order of the edge loop (the block behind the length test is now rarer than `continue`).

### Form 101 (attempt 101) and what it changes in the windows

Form 101: 1,884 bytes, 592 different, 775 of 835 lines equal (dumps `build/r41/r101`, source `build/r65/body101.txt`). The prediction held in every point:

- Profile: 19 behind the length test, edge loop entry 9, triangle block 32, head of the triangle loop 44, search loop 84 and 80; 127, 176 and 65 unchanged.
- The PHIs of `first` are made with E at 9 and with the names of form 100 (Y 521 and 519, X 517 and 5). So the limit "E of 9.5 or more" is refuted, and an empty late call does not move the names.
- Slots 112 and 116, `second.Y` in r9 (0x100 to 0x1fa) and the last two blocks (0x718 to 0x732) are retail's. The sums of round 64 and `psim.py` are confirmed by a compile.
- `normal` lost slots 92 to 100 (8 against 10), as calculated. `width` is unchanged (sl).
- New: slots 44, 60 and 64 and with them 24, 28 and 36 moved. The copy of `m_infos` (r148: the way around the scan 1, the scan entry twice 24, the block behind the length test) has 26 in place of 28 and falls behind `pointB$x` and `pointB$y` (r166, r167: 6 + 16 + 6 = 28). So the block behind the length test must count 3 (30 or more) as long as the block at 0x47c counts 6; round 64's window of 20 to 29 is wrong.

The conditions, all confirmed by forms 100 and 101 (u = frequency / 10, rounded down, at least 1; T triangle block, L = T / 0.72 the latch of the triangle loop, V the velocity block, C behind the length test, A the block at 0x47c, preheader 27, arms 88):

1. slots 112 and 116: 2 + u(L) >= 1 + u(T) + u(C)
2. `second.Y`: T at 40 or more, or T below 30, or C below 30, or the preheader at 30 or more (`build/r65/scan1.py` runs `psim.py` over every block)
3. `normal`: 2 u(T) + u(V) + u(C) >= 10
4. the copy of `m_infos`: u(C) >= u(A) - 3
5. the last two blocks: C below 31.7
6. `width`: the two arms count 6 together
7. the block order (replayed with `bbro_zero.py`): the facing test and the second test must not pass with less than 0.5; the body estimate is free

With 4, 5 and 6 the block at 0x47c is 60 to 69 and C is 30 to 31.7: that is the scan with the result tested behind it at 50 percent (63.35 and 31.67, forms 95 and 97), not a call. With C at 3, condition 1 leaves T from 36 to 39.9 or from 43.2 to 49.9, and condition 2 then asks for 43.2 to 49.9, which is a share of 0.194 to 0.225 of the triangle block reaching the edge loop. With both tests passing at 0.5 or more the share cannot fall below 0.25 (0.267 with a call in an `else` arm of the body test). So conditions 2 and 7 exclude each other for every estimate GCC has; `second.Y` is not reachable through frequencies with this block order. Either retail's allocation order at 0x13e has another cause, or the block order of the triangle side has.

### Prediction for form 102 (written before the compile)

Form 102 is form 100 with two changes, both inferred and steering empty late calls (source `build/r65/body102.txt`): `else { trace(PhysicTrace<int>::event); }` behind the body test, and the width as `float width; if (m_infoCount > 1) width = 300.0f; else { trace(PhysicTrace<int>::event); width = 200.0f; }`. It tests conditions 1 and 6 where the block order is safe.
Prediction: the body test is 93.3 percent (pointer and call combined), the share 0.267, the triangle block 36.5 (36 or 37), the head and latch of the triangle loop 51, the search loop 96 and 92, 18 and 17 behind the facing test; the width test 86.9 percent, arms 56 and 8 (5 + 1 units); E 10, A 65, C 32 unchanged. Names unchanged.
Code: slots 112 and 116 as retail (7 against 7); `width` in r4 inside the edge loop and with it 0x404 to 0x410, 0x4b4 to 0x528 and 0x70c; `second.Y` (0x100 to 0x1fa) and the last two blocks stay wrong. About 28 lines different in place of 43.

### Form 102 (attempt 102) and the state at the end of round 65

Form 102: 1,884 bytes, 668 different, 779 of 835 lines equal (source `build/r65/body102.txt`, saved as `PhysicAttributesAddCollisionShapes-form102.patch`). The prediction held:

- Profile: body test 93.3 percent, triangle block 37, head and latch of the triangle loop 51, search loop 97 and 92, 18 and 17 behind the facing test, the rarer arm of the width 8; E 10, 65 and 32 unchanged. Names unchanged (Y 520 and 518, X 516 and 5: PHI of X low, of Y high).
- Slots 112 and 116 are retail's (condition 1 at T 36 to 39.9). `width` is in r4 inside the edge loop; 0x4b4 to 0x528 and 0x70c are retail's (condition 6 with 5 + 1 units).
- `second.Y` (0x100 to 0x1fa) and the last two blocks are wrong, as predicted.
- Not predicted: the reload registers at 0x3f8 to 0x40e, 0x636 to 0x65c, 0x6b2 to 0x6c2 and 0x6e2 to 0x6f8 are one step off. In form 100 the extra reload of `width` hid this; the step comes from `second.Y` (one reload less in front of them than retail) and goes when `second.Y` is right. That is why the byte count is higher than form 100's with fewer causes left.

Forms compiled in round 65 (base form 100, nothing else changed):

| Form | Change | Bytes | Different | Lines equal of 835 |
| --- | --- | --- | --- | --- |
| 101 | an empty late call (`trace`) behind the length test | 1,884 | 592 | 775 |
| 102 | an empty late call in an `else` arm of the body test, and in the rarer arm of the width written as `if`/`else` | 1,884 | 668 | 779 |

Form 100 stays the base (792 lines). Forms 101 and 102 are saved as patches because each has points of cause (b) right that no form without a static had: 101 `second.Y`, slots 112 and 116 and the last two blocks; 102 slots 112 and 116 and `width`.

Settled in round 65:

1. **No callee of this function can be inlined late in a natural spelling.** `dotProduct` has 5 insns, `operator-` 9; the early inliner takes everything that does not make the caller larger (17 insns or more would be needed, a division counts 10). The cross product and the three vertices are already late and stand in the triangle block, which no test guards.
2. **The call estimate works as calculated, and the sums of round 64 are right.** An empty late call gives 29 percent to its arm, leaves no code and does not move the names of PRE.
3. **The limit "E of 9.5 or more" is wrong.** PRE's preheader has the head minus the latch (27), not E.
4. **The window of round 64 for the block behind the length test (20 to 29) is wrong**: the copy of `m_infos` needs it at 30 or more (condition 4). With conditions 5 and 6 the block at 0x47c is 60 to 69 and C 30 to 31.7: the scan's result tested behind the loop at 50 percent (forms 95 and 97 have these numbers).
5. **`second.Y` is one pseudo's cost.** Replayed with `psim.py`: the push order turns when the cost of r217 (the value of `(corner + 2) % 3`: two references in the triangle block, one in the preheader of the edge loop; 8 x (2 x 3 + 2) = 64) is 80 or more (`psim.py r100 r217=16`). Retail has the same three references (0x15e, 0x162, 0x302), so retail needs 2 u(T) + u(preheader) >= 10: the triangle block at 40 with the preheader at 20, or the preheader at 40 with the triangle block at 30. The second breaks `normal` (condition 3: 10 against 5 + 8).
6. **The triangle block at 40 and retail's block order exclude each other for every estimate** (conditions 2 and 7): with both tests passing at 0.5 or more the share is 0.25 at least, T = E / share is 39 at most (36.5 with the `else` call).

Next visit (base form 100; forms 101 and 102 for the single points):

- The open point is one: the triangle block at 40 to 49.9 with the latch of the triangle loop behind the edge loop (0x6ec). Look at the block order, not at the estimates: with the second test passing at 0.29 (`bbro_zero.py ... '11>10=29'`) the trace takes the latch behind the velocity block. A source form in which the `continue` of the second test does not lead straight to the latch (so that the rarer way cannot be taken as the next block) would allow T = 9.72 / 0.198 = 49.1 with one empty call behind the second test; then conditions 1 (8 against 8), 2 and 3 hold with C at 3.
- Then the scan with its result tested behind the loop at 50 percent in this function (A 63.35, C 31.67) for the last two blocks; forms 95 and 97 show that the names move, so calculate them first (`build/r61/nm.py`, `rel.py`).
- `width` then needs 6 units in its two arms: the empty call in the arm of 200 (form 102).
- Tools of this round: `build/r65/scan1.py` (every block one unit up and down through `psim.py`), `build/r65/pord.py` (the push order as a list), `psim.py r100 rN=<cost change>`.
- Do not repeat: an empty call behind the length test (form 101), a late spelling of any Glitch or Box2D callee, a call in the first block behind the facing test or behind the second test without solving the block order first.

Attempts: 2 in round 65 (forms 101 and 102; 4 of the 6 allowed were not used, because conditions 2 and 7 exclude each other for every form that could be calculated), 102 in total. The unit source and the configuration are unchanged; no linked run of the unit, because no form matched.

Inferred statements: form 101 has the empty call behind the length test; form 102 the empty call in the `else` arm of the body test and in the arm of 200; both on top of form 100's (`firstY`, `cornerPosition`, `bodyVelocity`, the temporary `x`, `found` with the `do ... while` scan and its two labels).

Dumps kept: `build/r41/r100`. Deleted: `build/r41/r101`, `build/r41/r102` (sources `build/r41/r101.cpp`, `r102.cpp`, bodies in `build/r65`).


## Round 66, 2026-12-26 (r66-w1)

Form 100 is the base; its dumps (`build/r41/r100`) were read, not rebuilt. No form was compiled in this visit (0 attempts, 102 in total): no combination satisfies the seven conditions of round 65 in the model, and the one part that could be compiled alone has a calculated fault in the names. Script of this round: `build/r66/cscan.py`.

### (1) The latch of the triangle loop: what the block order pass does (replayed with `build/r41/bbro_zero.py` on the dumps of form 100)

RTL blocks: bb8 the triangle block with the facing test, bb9 the body test, bb11 the velocity test, bb10 the preheader of the edge loop (0x302), bb48 the latch of the triangle loop (0x6ec), bb7 the latch of the corner search.

- The first trace is 2, 3, 4, 5, 6, 7 and ends at the latch of the corner search (the edge back to bb6 has less than 4/5 of bb6, so the loop is not rotated). The next trace starts at bb8, which has the priority of a block behind the end of a trace. bb48 has no predecessor that ends a trace and no back edge into it, so it never starts a trace in front of bb8.
- In bb11 the pass takes the successor with the higher probability. Two edges count as equal only when the second is within a tenth of the first; then the successor with the lower frequency wins (the preheader). Replayed: `11>10=48` keeps retail's order, `11>10=47` puts bb48 and bb49 directly behind bb11. The same border holds for the facing test (`8>9=48` keeps the order, `8>9=47` does not). So both tests must pass with 47.4 percent or more **at the time of the block order pass**; 29 percent can never give retail's order.
- The three rules of the pass that could keep bb48 out were checked, and none applies:
  1. A destination that is already in another trace is skipped. bb48 is not, for the reason above.
  2. A destination with two or more predecessors that is not longer than a jump is not added to a trace. bb48 has 18 bytes.
  3. The triangle rule (A, B, C: the other successor B is taken if it has one predecessor, one successor, and that successor is the best destination). B would be the preheader, whose successor is the head of the edge loop, not bb48.
- The source forms that the coordinator named, each against this:
  - `goto nextTriangle;` with the label at the end of the body: the label stands at the start of the block that holds `++t`. The front end puts a user label and the loop's own `continue` label into one block (a label only starts a block when the statement in front of it is not a label), so the edges are those of `continue`. `goto` has no estimate and `continue` has 50 percent, which is no estimate either. No change of the graph or of a probability.
  - A statement at the end of the loop body: retail has no code between the edge loop and 0x6ec, and every `continue` and the `break` of the edge loop land on 0x6ec. A statement without code would stand in bb48 itself.
  - `while (count--)` or a pointer into the triangle map: retail's latch counts `t` up by 1 and the byte offset by 2 and compares `count` with `t` (0x6ec to 0x6fc); that is the `for` over `t`. The form of the latch does not change which successor bb11 takes.
  - The null triangle test or the `break` of the edge loop sharing the way out: they already do (0x9a, 0x402 and the fall from 0x6ea all reach 0x6ec). More predecessors of bb48 do not make it ineligible.
  - A block that starts with a user label is kept apart only in the tree passes (it keeps its own frequency there); it holds no insn, so the RTL cleanup forwards its edges and it is gone before the block order pass.
- The only mechanism that separates the estimate at the profile pass from the probability at the block order pass is jump threading: when an edge with a known result is threaded through a test, the probability of that way out is lowered for the rest ((p - x) / (1 - x) for a share x of the block). The velocity test would need 39 to 45 percent of its entries to come over an edge on which the result is known to be true. That needs a PHI in front of the test, that is a joined condition (`||`, `&&`) or a flag. Retail has one comparison in the body arm (0x2c6 to 0x2fe), and a flag that joins the two ways into the edge loop makes the count of the edge loop known again (round 61). No natural form has this. A second test of the same flag is a condition that is never true and was not compiled.

Result of (1): no natural form, and no form with empty calls only, has the triangle block at 40 or more together with retail's block order. With both tests at 47.4 percent or more the share that reaches the edge loop is at least 0.25, so T is at most 38.9 with E at 9.72. Conditions 2 and 7 exclude each other for the block order pass as well as for the estimates.

### (2) Where the unit's empty late call stands

`CappingCollisionManager::arrange` (two calls), `ManagedBroadPhasePair::isIntersectingZ` (two) and `GetHeight` (two; the list of the coordinator names `SetHeightAttributes`, the calls stand in `GetHeight`) hold it. In all six places it is the first statement of an arm behind a test: in front of a `return` (arrange), in front of the statements of an `else` arm (arrange), behind an early return and in front of the calculation of the result (isIntersectingZ), first in an `if` arm (GetHeight, twice). One habit explains all six: the call is the first statement of the block that the test guards.

Placed by that habit in this function, each place and its calculated effect (P1 facing test passes, Pb body present, P2 velocity test passes, share q = P1 x (1 - Pb + Pb x P2), T = 9.72 / q):

| Place | Estimates | q | T | Verdict |
|---|---|---|---|---|
| first in the body arm (`if (m_body) { trace; ...`) | Pb 0.698 | 0.3255 | 29.9 | wrong direction (round 65) |
| first behind the facing test (pass arm) | P1 0.29 | 0.167 | 58 | block order: bb48 behind bb8 |
| first in the `continue` arm of the facing test | P1 0.71 | 0.408 | 23.8 | wrong direction |
| first behind the velocity test (pass arm) | P2 0.29 | 0.198 | 49.1 | block order: bb48 behind bb11 |
| first in the `continue` arm of the velocity test | P2 0.71 | 0.377 | 25.8 | wrong direction |
| `else` arm of the body test (form 102) | Pb 0.933 | 0.267 | 36.4 | conditions 2 and 3 fail |
| first behind the length test (form 101) | C 18.8 | | 31.8 | conditions 3 and 4 fail |
| first in the arm of 200 (form 102) | arms 0.525 / 0.475 | | | condition 6 holds |

Pairs and triples of these: every one with T at 40 or more holds P1 0.29 or P2 0.29 (round 65 listed 0.2185, 0.231, 0.239), so the block order fails. With the edge loop left by one exit (`edge = 2`, E 17.4) and the call in the `continue` arm of the velocity test T is 46.2 and the block order holds, but the test in front of the created shape is then no loop exit and the block that creates the body has 9 to 16 (form 88): conditions 4 and 5 and the names fail.

Result of (2): one rule applied evenly gives no place on the triangle side. Only the arm of 200 is left.

### (3) The scan result tested behind the loop at 50 percent, with the call in the arm of 200

- The natural spelling is the one of form 78: `int i; for (i = 0; i < m_infoCount; ++i) { ... if (found) break; }` and `if (i < m_infoCount) continue;` behind it. Two variables compared have no estimate. The whole scan entry (126.7) reaches the test; `vrp1` threads all three ways. Calculated, and seen in form 78 on the old base: 65 at 0x47c, 63.35 in the blocks behind it, C = 31.67, the block that stores the body 0.4997. With the call in the arm of 200 the arms are 33.3 and 30.1 (3 + 3 units).
- The seven conditions for this combination: E 9.72, T 33.8, L 46.9, V 14.4, preheader 27, A 65, C 31.67.

| Condition | Value | Holds |
|---|---|---|
| 1 slots 112 and 116 | 2 + 4 against 1 + 3 + 3 | no |
| 2 `second.Y` | T 33.8, C 31.67, preheader 27 | no |
| 3 `normal` | 6 + 1 + 3 = 10 | yes |
| 4 copy of `m_infos` | 3 against 6 - 3 | yes |
| 5 last two blocks | C 31.67 | yes |
| 6 `width` | 3 + 3 | yes |
| 7 block order | 0.5 and 0.5 | yes |

- The names of (a). Form 100's list from the end of the chain is 526, 524, 522, 520, 518, 525, 523, then 521, 519 (Y), 517, 5 (X), 8, 185, 188, 240, 459, 458. With s names more on top, Y and X move s places up the list. Only s = 0 and s = -1 (Y 519 and 517, X 5 and 8) keep the PHI of `first.Y` high and that of `first.X` below 304. The same source change on the old base (form 77 to form 78) put two names in front of the pair of X (445 and 447). With s = 2 on today's list Y gets 525 and 523 and X 521 and 519: both PHIs high, the fault of forms 91 and 97. Form 100 has no pair written out again that could be taken back to remove two names (`delta` and `position` are used again already).
- Without `firstY` (point 4) the order is X, Y, and s = 2 gives X 525 and 523: high as well. X low and Y high without `firstY` needs five or six names fewer in front (round 62). So `firstY` stays, and it does not help here.
- The other spellings with 50 percent behind the scan are closed: the late static function (forms 97, 98: both PHIs high), `&& !found` in the head (form 95: another frame), `found` declared in front of the loop and tested again (form 74: 59 at 0x47c, three PHIs more released).

Result of (3): conditions 4 to 7 hold in the model, 1 and 2 do not, and the names are calculated as wrong by two places. The combination was not compiled: it cannot match, and its expected result is worse than form 100 by the registers of the triangle loop.

### What decides `second.Y` besides the frequencies (`build/r66/cscan.py r100`)

The script changes the spill cost of one allocno of loop 1 at a time and replays the pushes (`ira1.py`). `third.Y` (r155) is pushed in front of `second.Y` (r159), as retail needs, for each of these single changes:

- r217 (the value of `(corner + 2) % 3`) 16 or more up; r211 and r591 (the offsets and the table address moved to the preheader: one reference in bb10, one in each arm) 8 or more up, which is the preheader at 30;
- r590 and r592 (the addresses of `third` and `second`) 16 or more down; r588 24 or more down; r200 (`triangle`) 48 down;
- r159 8 up; r163 to r165 24 up; r335 8 up; r340 16 up;
- r154 to r156, r158, r160, r331, r333, r336 8 or more down; r161 and r337 24 or more down.

Each of these pseudos has in form 100 exactly the references that retail's listing shows (the three stores through each vector address at 0x150 to 0x154 and 0x196 to 0x19e, the four uses of each component of `second`, three of `third`). A change of 8 in a pseudo whose references all stand in the triangle block is not a reference more or less (that is 24), so these are the same statement as before: the triangle block counts 4, or the preheader counts 3. The preheader is the head of the edge loop less its latch (176 - 149); it rises to 30 only if 3 more of the flow leaves the edge loop without passing its latch. With the preheader at 3, `normal` (condition 3) needs the velocity block at 20 or the triangle block at 40 again.

### `this` at a triangle block of 40 (correction of round 64)

Round 64 wrote that `this` needs the block at 0x47c at 70 once the triangle block counts 4. `python build/r64/refs.py r100 222`: `this` has one reference in bb8 and one in bb9 (the body test). With T at 40 or more and the facing test at 50 percent bb9 is 20 or more, so `this` rises by 2 units and the addresses of `second` and `third` by 1 (39 against 38). The window of round 65 for the block at 0x47c (60 to 69) is right; no further condition comes from `this`.

### State and next visit

- Open is one thing: a triangle block of 43.2 or more (40 to 43.1 fails condition 1, because the latch then still counts 5) with both tests at 47.4 percent or more in the block order pass. In the model this needs the entry of the edge loop at 12.4 or more with the plain tests (11.5 with the call in the `else` arm), now 9.72. E is 0.045 x 184.3 for the head test plus 0.045 x C for the `break`; no natural spelling moves either term (round 60), and the listing excludes the joined last tests (E 11.2).
- So the model has no solution left that the rules of this round allow. What would still give one, and is not allowed: a second test of the velocity flag (q 0.181, T 53.6, block order kept; a condition that is never true), or a threaded constant edge into the velocity test.
- Before the next visit decides anything, it is worth checking the model itself at T of 40 or more: it was confirmed by forms 100, 101 and 102, which have T at 34, 32 and 37. `python build/r64/psim.py r100 8=47 5=47 4=65 48=65 6=124 7=119 9=23 11=20 27=65 30=63 31=31 w=159,155` pushes r155 in front of r159, but the slots of the edge loop and the registers of loop 1 at that T were only replayed, never compiled.
- `refs.py` prints the reference of `count` (r202) in the latch as bb49 with frequency 8: the block numbers of the asmcons dump and of the bbro dump differ by one from the latch on. Condition 1 was confirmed by forms 101 and 102, so the rule holds, but sums for blocks behind bb47 that come from `refs.py` or `psim.py` should be checked by hand.
- Do not repeat: any label, `goto` or loop form for the latch (the block order pass does not see them); an empty call in the pass arm of either test; the scan test behind the loop on today's base without a calculated way to take two names off the top of the list.

Attempts: 0 in round 66 (6 allowed), 102 in total. The unit source and the configuration are unchanged; no linked run of the unit, because nothing was compiled. Inferred statements: none new. Dumps: none made; `build/r41/r100` kept.

Source of the statements in (1): the replays are runs of `bbro_zero.py` on form 100's dumps. The three rules of the pass and the rule for labels at the start of a block are taken from GCC 4.4's source as remembered (`bb-reorder.c`, `tree-cfg.c`), not from a dump of a form with such a label; no such form was compiled.

## Round 67, 2026-12-26 (r67-w1)

Form 100 is the base; its dumps (`build/r41/r100`) were read, not rebuilt. The coordinator's idea for this visit: the function is divided in another way than any form so far, so that the entry of the edge loop (E) itself rises. Script of this round: `build/r67/div.py` (output of all rows in `build/r67/div.out`); bodies in `build/r67`.

### (1) The possible divisions and what each does to the estimates (calculated, `build/r67/div.py`)

Rules used (all from the rounds above and the findings): a `static` function with one caller and 36 insns or more is inlined after the profile pass of both functions, and the frequencies are then rebuilt from the edge probabilities of both; a bool result tested in the caller has no estimate (50 percent) unless the test leaves a loop (4.5 percent with two exits, first match); inside a late function a `return false` or `return true` that is not the last one gives its test 39 percent, a nested `if` 50 percent, and a test that leaves a loop keeps the loop exit estimate; a call counts for the call estimate only in the first block of an arm (the first block of the wall's creation holds the stores of the definition's constructor, no call). S is the scan entry, H = S / 0.72 the body of the edge loop, E = 0.0471 H + d with d the flow that leaves through the `break`, T = E / 0.2875, L = T / 0.72, preheader of the edge loop at PRE = E + 17.

| Division | What the caller sees | d | E | T | Verdict |
|---|---|---|---|---|---|
| none (form 100) | | 0.045 C = 1.46 | 9.75 | 33.9 | base |
| the scan alone (forms 97, 98) | `if (hasShapeAt(...)) continue;` 50 percent | 1.43 | 9.72 | 33.8 | compiled in round 63 |
| scan to length test (`if (!edgeIsFree(...)) continue;`) | the result at 50 percent of S, the last product stays a loop exit | 0.045 x 0.5 S = 2.85 | 11.1 | 38.7 | C is 63: conditions 1, 4 and 5 fail; T below 40 |
| quarter turn to store (`if (createWall(...)) break;`), scan in the caller | the result is the loop exit: 4.5 percent of the block behind the scan | 0.045 A = 2.92 | 11.2 | 39.0 | T below 40 (the number of the joined last tests) |
| **the whole edge, scan to store (`if (addWall(...)) break;`)** | the result is the loop exit: 4.5 percent of everything that passes the neighbour tests | 0.045 S = 5.70 | **13.99** | **48.7** | T in the window of 43.2 to 49.9; conditions 1 to 4 and 7 hold |
| the whole edge without a result | one exit of 9 percent | 0 | 17.4 | 60.5 | retail has the `break` (0x6ea); T above the model |
| facing and velocity tests as one bool function (with or without the cross product) | one way into the edge loop: the count is known again (round 61) | | H / 2 | 179 | excluded (form 87's regime) |
| the edge loop as a function | the function entry is the only way into the loop: count known | | H / 2 | 311 | excluded |
| the whole triangle, one call per triangle | the tests in front of the loop as `return`: share 0.2875 (no estimate), 0.334, 0.351 or 0.408 (39 percent per early return) | as base | 9.75 | 33.9 to 23.9 | wrong direction alone; with the whole edge inside as a second function T is 48.7, 41.9, 39.9, 34.3 |

Spellings inside the function of the whole edge (the scan left by `return false` out of the loop over `i` keeps its loop exits, so S and A stay 126.7 and 65 with form 100's scan):

- the last two tests nested as in form 100: C = 0.5 A = 32.4, the block that creates the wall 0.5 C = 16.2 (now 1.46);
- as two `return false`: C = 0.61 A = 39.6, creation 24;
- the scan in a second late function inside: A = 0.5 S = 63.4 (nested) or 0.61 S = 77 (`return false`).

Seven conditions for the whole edge with form 100's statements (S 126.7, H 176, E 13.99, T 48.7, L 67.6, V 20.7, A 64.9, C 32.4, preheader 31.3):

| Condition | Value | Holds |
|---|---|---|
| 1 slots 112 and 116 | 2 + 6 against 1 + 4 + 3 | yes (tie, `count` has the lower number) |
| 2 `second.Y` | T 48.7 | yes |
| 3 `normal` | 8 + 2 + 3 = 13 against 8 + 3 (the preheader now counts 3) | yes |
| 4 copy of `m_infos` | 3 against 6 - 3 | yes |
| 5 last two blocks | not defined: the last product is no loop exit any more, the creation has 16 and the block that stores the body about 6; the order must be read from a compile | open |
| 6 `width` | arms 47 and 18: 4 + 1 | no (as form 100) |
| 7 block order of the triangle side | both tests at 50 percent | yes |

Of 392 combinations of division, scan, result test and inner tests no row meets every defined condition: condition 6 fails wherever conditions 1 to 4 hold (it needs the block of the quarter turn at 68.5 to 69.9 with the arms at 73 and 27 percent, and no spelling of the scan gives 0.54 to 0.55 of S). The whole edge is the only division that puts T into the window with both tests at 50 percent. Not in the model: the names (a late function moves the scan's names behind the PHIs of `vrp1`, forms 97 and 98), the block order inside the edge loop with a creation block of 16, and every sum that holds a block of the creation (16 counts 1 unit as 1.46 does; 24 counts 2).

### Prediction for form 103 (written before the compile)

Form 103 is form 100 with one change, the division: everything from `position` to the store of the created body stands in `static bool addWall(PhysicAttributes* attributes, int slot, float normalX, float normalY, float normalZ, const vector3df& first, const vector3df& second, const vector3df& third, vector3df& direction, float ax, float ay, float bx, float by)`, with `return false` where form 100 has `goto nextEdge`, the last two tests nested as before, `return true` behind the loop that stores the body and `return false` at the end; the caller has `if (addWall(...)) break;` behind the switch (source `build/r67/body103.txt`). The two points and the normal go in as floats (form 98: an aggregate by reference empties the free list); the four vectors that live in memory anyway go in by reference. The function and its signature are inferred; the form is compiled as a test of the division, not as a proposal.
Prediction: the inliner lists `addWall` under "functions called once" (far above 36 insns). Profile after inlining (`055t.ccp2`): scan entry 127, loop over `i` 1,440 and 1,375, edge loop body 176, head 184, **edge loop entry 14, triangle block 49**, latch of the triangle loop 68 (head 74 or 75), 24 and 24 behind the facing test, velocity block 21, search loop 129 and 123; 65 behind the scan, arms of the width 47 and 18, 32 behind the length test, creation 16, the loop that stores the body about 100 at its head.
Code: `second.Y` in r9 and `third.Y` spilled (0x100 to 0x1fa) and slots 112 and 116 as retail if the allocation order of loop 1 is as replayed for T at 47; `width` still in sl. Not calculable: the names of `first.X` and `first.Y` (forms 97 and 98 had both PHIs high with a late scan; then the registers of the triangle loop are wrong and the bytes say little), the place of the creation block (it may leave its place at the end of the edge loop because it is 11 times as frequent), the size.

### Form 103 (attempt 103) and the prediction for form 104

Form 103: 1,880 bytes (retail 1,884), 906 different, 546 of 835 lines equal (dumps `build/r41/r103`, source `build/r67/body103.txt`).

- The inliner: `addWall` is inlined late ("functions called once"). The profile after inlining (`055t.ccp2`) is the calculated one: scan entry 127, loop over `i` 1,440 and 1,375, edge loop body 176, head 184, **edge loop entry 14, triangle block 49**, latch of the triangle loop 68, head 74, 24 behind the facing test, velocity block 21, search loop 129 and 123, 65 behind the scan, arms of the width 47 and 17; the preheader of the edge loop in the RTL is 31 (E + 17, as assumed). So the rule holds: a bool result that leaves the caller's loop takes 4.5 percent of everything that reaches the call.
- One point of the prediction was wrong: the two nested tests in the function do not have 50 percent but 61 (early return). The false edge of each test goes straight to the function's return block (the last `return false` holds no statement of its own, its value is an argument of the PHI in the return block), and GCC 4.4 gives the early return estimate to every edge into the return block whose source is not the block in front of it. So in a late bool function only the last test can have 50 percent; nested and `return false` are the same. The block behind the length test has 40, the creation 24, the loop that stores the body 204.
- **`second.Y` is in r9 and `third.Y` is spilled (0x13e), as retail**, for the first time without a steering statement: condition 2 at T 49, as replayed.
- The names: PRE gives `first.Y` 383 and 138, `first.X` 43 and 137 (list at that place: 98, 97, 629, 631, 383, 138, 43, 137, 477, 475, 473); the load of `second.X` is 206, so both PHIs are low. That is the reason for the registers of the triangle loop (triangle r6, corner r4; retail r7 and r5).
- **The address of the record (`infos + slot * 208`, retail 0x4e0 to 0x4ec, between the length test and the last product) is gone from its place**: ours computes it in front of the loop that stores the body (0x6c4), and that loop then has no pointer of its own. Cause, read from `089t.sink` of forms 100 and 103: the sink pass moves the statement ("Sinking info_394 = infos_379 + D.14543_58 from bb 34 to bb 50"). In form 100 it cannot: `vrp1` first puts the function into loop-closed form, and because the creation of the wall stands behind a `break` (outside the edge loop) the address gets a PHI of its own at the loop exit (`info_113 = PHI <info_179(33)>`), which is the only use of the statement and stands in the next block. In form 103 the creation runs on to the test of the result (`if (addWall(...)) break;`), so at `vrp1` it is inside the edge loop, no PHI is made, and after threading the statement is free to sink.
  **So retail's 0x4e0 shows that the creation of the wall stood directly in front of a `break` of the edge loop when `vrp1` ran**: the creation is in the caller (or in a function that holds the edge loop), and the result of a function for the whole edge cannot be what leaves the loop. This excludes the division "the whole edge, scan to store" in every spelling.
- The creation is hot in form 103 (24; blocks below 10 of 10,000 are optimised for size): `width` is spilled across the calls of the creation, retail keeps it in sl (0x528). In retail the creation is a block of one unit.

What follows for E: with the creation directly in front of the `break`, the flow through the `break` is the frequency K of the creation, E = 0.0471 H + K, and T in the window of 43.2 to 49.9 needs K from 4.1 to 6.1. K is 4.5 percent (loop exit, first match) of the block that holds the test in front of the creation at the profile pass; so that block has 91 to 135 there, which is the scan entry (127) and nothing else. That is: at the profile pass the test in front of the creation is reached by everything that passes the neighbour tests. The division that gives this: **scan, quarter turn, width, length test and last product in one late bool function, the creation in the caller**: `if (wallFaces(...)) { creation; store; break; }`. The function's result is the loop exit (4.5 percent of S = 5.70), the creation is outside the loop at `vrp1`, and inside the function the estimates are those of form 103. The width (retail 0x4ae, in front of the length test) and the address of the record (0x4e0, between the two tests) are computed inside the function and used by the creation, so they leave the function through reference parameters; this is the part of the division that is least natural and is inferred.
`build/r67/div.py` was extended by this division (rows "scan to last product").

Form 104 is form 103 with the division moved: `static bool wallFaces(PhysicAttributes* attributes, int slot, float normalX, float normalY, float normalZ, vector3df& direction, float ax, float ay, float bx, float by, float& width, PhysicInfo*& info)` holds the scan (unchanged), `infos`, the quarter turn, `normalize()`, the choice of the width, the length test as `if (!(... > 0.0004f)) return false;`, `info = &infos[slot];` and `return normal.dotProduct(direction) > 0.0f;`. The caller computes `position` in front of the call (passes `pointA` and `pointB` as floats), writes `delta` again from the points, and has `if (wallFaces(...)) { definition ... store; break; }` (source `build/r67/body104.txt`).
Prediction: late; profile after inlining: 127, 176, 184, edge loop entry 14, triangle block 49, 68, 74, 24, 21, 129 and 123 as form 103; 65 behind the scan, arms 47 and 17, 40 behind the length test (early return, 61 percent), the last product without an estimate inside the function (it is the last statement), **creation 6** (4.5 percent of 127), the loop that stores the body about 47 at its head. The creation is outside the edge loop at `vrp1`: the address of the record stays at 0x4e0 and the loop that stores the body reads through a pointer; `width` chosen at 0x4ae; `second.Y` in r9. Not calculable: the names (the two reference parameters are scalars, so the late SRA pass has nothing to split; but `width` and `info` get their names late), slots 112 and 116 and the slots of the edge loop with C at 40, `width` in r4 or sl inside the edge loop, the last two blocks, the size.

### Form 104 (attempt 104) and the prediction for form 105

Form 104: **1,884 bytes** (retail's size), 863 different, 657 of 835 lines equal (dumps `build/r41/r104`, source `build/r67/body104.txt`). The prediction held in every calculated point:

- Late; profile after inlining: 127, 176, 184, edge loop entry 14, triangle block 49, latch 68, head 74, 24, 21, search loop 129 and 123, 65 behind the scan, arms 47 and 17, 40 behind the length test, **creation 6**, the loop that stores the body 48 at its head.
- **The address of the record stands at retail's place** (0x4de to 0x4e6; retail 0x4e0 to 0x4ec), the loop that stores the body reads through a pointer, the width is chosen at 0x4aa, `second.Y` is in r9. So the creation stands in the caller in front of the `break`, and a late function ends at the last product: this division has retail's statement order where form 103 did not.
- The names: PRE gives `first.Y` 99 and 98 and `first.X` 510 and 330; the load of `second.X` is 270. So with `firstY` the PHI of `first.Y` is low and that of `first.X` high: **exactly the reverse of what retail needs, and exactly what the order X, Y (without the inferred local `firstY`) would give** if the list keeps its order (X 99 and 98, Y 510 and 330).
- Slots, with the sums read from `build/r64/refs.py r104` (the creation block counted as 1; `refs.py` gives it the frequency of the store loop):
  - `this` (r222) has 39, the addresses of `second` and `third` (r592, r590) 40 each, so `this` gets slot 56 and the two addresses 48 and 52 (retail: `this` 48). Sums: `this` = 1 + u(T) + u(T / 2) + u(S) + 1 + u(0.955 S) + u(A) + 1, an address = 3 + 3 u(T) + 3 u(arm) + 1. Round 66's correction ("`this` rises by 2 units and the addresses by 1 at T of 40") was wrong: each address has three stores in the triangle block and rises by 3. With S 126.7 and T from 40 to 49.9 `this` needs the block of the quarter turn at 70 or more, as round 64 wrote.
  - slots 112 and 116 exchanged: C is 40 (0.61 x 64.87 = 39.57, rounded up), so the slot offset has 1 + 4 + 4 against 2 + 6 for `count`. C at 39 or less would hold.
  - slot 44 (copy of `m_infos`) is right (1 + 24 + 4 against 16 + 12); slots 60 and 64 are exchanged.

`build/r67/win.py` writes these sums as inequalities and searches S, T, A and C (E = 0.2875 T): `this` against the addresses, the copy of `m_infos` against `pointB` (1 + 2 u(S) + u(C) >= 2 u(arm) + 2 u(A)), `count` against the slot offset, `second.Y` (2 u(T) + u(preheader) >= 10), `normal` (2 u(T) + u(V) + u(C) >= u(preheader) + u(arm)), the arms of the width 6 units or more. With S below 136 there is no solution at all: `this` needs A at 70, then the copy of `m_infos` needs C at 50, then `count` loses. The only window near the forms is **S from 140 to 143.9, T from 43.2 to 49.9, A from 70 to 80 (0.49 to 0.57 of S), C from 30 to 39.9**; it is the window of round 58 ("A = 0.512 S, C from 0.27 S to 0.39 S: S from 140 to 143.75") found again from sums that forms 100 to 104 confirmed. In it E is 12.4 to 14.3 with H = S / 0.72 = 194 to 200, so the flow through the `break` is 3.1 to 5.1: 4.5 percent of 69 to 112. That is the block of the quarter turn (0.045 x 0.512 S = 3.3, T 43.7), not the scan entry (6.4, T 54.5).
So the model now asks for: (i) the scan entry at 140 to 143.9, which the known spellings give only with five exits in the inner loop (`do ... while`, 0.0921 x 1,545 = 142.3), with four exits and a loop over `i` that has one exit (0.0989 x 1,438 = 142.2), or with five exits, `for` and `&& !found` (143.5); none of them is a natural scan; (ii) the late function from the quarter turn to the last product with the scan in the caller (0.512 S behind the scan); (iii) the length test in that function at 50 percent, which a late bool function gives only to its last test.

Form 105 is form 104 with one change: the inferred, steering local `firstY` is taken out (`pointA = b2Vec2(first.X, first.Y);` in the arm of `case 1`, as form 94; source `build/r67/body105.txt`).
Prediction: the profile of form 104 unchanged. The leaders in the arm of `case 1` are again the loads of `operator-` (X first), PRE inserts `first.X` first: X 99 and 98 (PHI low), Y 510 and 330 (PHI above the load of `second.X`), and the registers of the triangle loop from 0x88 to 0x260 and of the arms are retail's (triangle r7, corner r5). The list may move by one name, as in round 64 (FRE keeps another name); then both PHIs change and the form says nothing. What stays wrong by the sums above: `this` in slot 56 and the two addresses, slots 112 and 116, slots 60 and 64, and what hangs on them.

### Form 105 (attempt 105) and the prediction for form 106

Form 105: 1,884 bytes, 948 different, 573 of 835 lines equal (dumps deleted at the end of the visit; source `build/r67/body105.txt`). The profile is that of form 104. The first half of the prediction held: without `firstY` PRE inserts `first.X` first, with 99 and 98 (PHI low). The second half failed in the way the prediction named as its risk: the list moved behind that place (form 104: 99, 98, 510, 330, 286, 204; form 105: 99, 98, 510, 199, 85, 205), so `first.Y` gets 510 and 199 and its PHI is low as well (the load of `second.X` is 270). Both PHIs low is the fault of form 103; the registers of the triangle loop are wrong again. So in this division the order X, Y is the right one and one name is in the way (199 in place of 330); `firstY` is not needed for the order, but the form does not have retail's names without it either.

What the three forms settle about the division, and what follows:

1. The creation of the wall stands in the function that holds the edge loop, directly in front of the `break` (form 103 against form 104: the place of the record's address at 0x4e0 and the pointer of the store loop).
2. Then E = 0.0471 H + K, and K is 4.5 percent of the block that holds the last test at the profile pass. The sums (`build/r67/win.py`) leave one window: S 140 to 143.9, A 0.49 to 0.57 S, C 30 to 39.9, T 43.2 to 49.9, and in it K is 4.5 percent of the block of the quarter turn (A), with the block behind the length test at half of A.
3. A test whose result leaves the loop at 4.5 percent of A while the block behind the length test keeps 0.5 A is what GCC makes of the two last tests when they are one condition at the profile pass: `if (length test && product) { creation; break; }`. The condition holds an inlined call (`dotProduct`), so it is stored in a flag; the test of the flag is the loop exit, the length test inside has no estimate (50 percent), and `vrp1` threads the flag away. A late function is not needed for it, and a late bool function cannot give it (its length test has 61 percent, form 104). An inline bool function for the two tests (below 36 insns, inlined early) is the same thing.
4. Round 61 excluded the joined tests because retail computes the address of the record between the two tests (0x4e0). The dumps of forms 100 and 103 show that this place is not evidence of a statement between two `if`s: the address has one use, the PHI that `vrp1` makes for it at the exit of the edge loop, and the sink pass moves a statement with one use in a PHI to the start of the block that the PHI's edge comes from, which is the block of the last product. So `PhysicInfo& info = infos[slot];` in front of the joined condition would be moved to 0x4e0. This was never compiled.
5. With S at 126.7 the joined tests give E 11.2 and T 38.99, the triangle block of form 86 (39), which has every slot right and lacks `second.Y` by one unit. S at 140 to 143.9 with the same statements gives T 43.1 to 44.2. So the whole open part is the scan entry: 10.5 to 13.5 percent more than any natural scan gives, as round 58 found.

Form 106 is form 100 with one change and no late function: `PhysicInfo& info = infos[slot];` stands behind the choice of the width, and the two last tests are one condition, `if ((delta.x * delta.x + delta.y * delta.y) / 10000.0f > 0.0004f && normal.dotProduct(direction) > 0.0f) { creation; store; break; }` (source `build/r67/body106.txt`). It keeps `firstY`.
Prediction: profile: 65 at the quarter turn and at the length test, 32 behind the length test (no estimate), the flag's test "loop exit 4.5%" on 65, creation 3, **edge loop entry 11, triangle block 39**, latch of the triangle loop 54, head 59 or 60, 19 or 20 and 17 behind the facing test, search loop 103 and 98; scan entry 127, edge loop body 176, arms of the width 47 and 18.
Code: the address of the record at 0x4e0 (moved by the sink pass; if the PHI at the loop exit gets two arguments it stays in front of the length test and the exclusion of round 61 stands); slots 112 and 116 as retail (`count` 2 + 5 against 1 + 3 + 3, a tie that `count` wins); `this` in slot 48 (31 against 31); slot 44 right; `second.Y` spilled and `width` in sl as form 100 (T counts 3, arms 4 + 1). The last two blocks: the block that stores the body has 2.9 x 0.38 = 1.1 and rounds to 1, so they stay in form 100's order. The names cannot be calculated: the flag gives `vrp1` names that `dce1` releases (round 61: two more with the flag `movesAway`); if they are taken in front of 5, the PHI of `first.X` is high and the triangle loop has other registers.

### Form 106 (attempt 106) and the prediction for form 107

Form 106: 1,884 bytes, 1,061 different, 630 of 835 lines equal (dumps `build/r41/r106`, source `build/r67/body106.txt`). No late function; one natural change against form 100.

- Profile as calculated: 65, 65, 32 behind the length test, the flag's test a loop exit of 4.5 percent on 65, creation 3, **edge loop entry 11, triangle block 39**, latch 54, head 59, 19 and 17 behind the facing test, search loop 103 and 98.
- **The sink pass moves the address of the record to the block of the last product** ("Sinking info_171 = infos_155 + D.14431_65 from bb 32 to bb 33"), and the code has it at 0x4e0 as retail. So the exclusion of round 61 ("the joined last tests are excluded by the listing") is refuted by a compile: retail's 0x4e0 does not need a statement between two `if`s.
- **Slots 112 and 116 are retail's** (`count` 7 against 7), `this` is in slot 48, slot 44 is right: the first 0x90 bytes differ from retail in one store (0x54). **The last two blocks are in retail's order** (0x71a the address for the minimum, 0x726 the store of the body); the prediction had them wrong. Both without a steering statement or a late function.
- `second.Y` spilled and `width` in sl, as predicted (T counts 3, arms 4 + 1).
- The names, the cause of nearly all different bytes: PRE gives `first.Y` 527 and 525, `first.X` 523 and 521, `first.Z` 10 and 5. Against form 100 two names more stand in front: `vrp1` makes one name more (48 against 47) and `dce1` releases two more (70 against 68): 674, the PHI of the copy that `vrp1` makes of the flag's block when it threads the two constant ways (taken among the representatives), and 10, the PHI that is left of the flag (`retval.515_10 = PHI <1(39)>`; taken directly in front of 5). The list from the end of the chain reads 529, then 527, 525, 523, 521, 10, 5, 8, 189.
  With `firstY` (order Y, X) retail's names need one or two names fewer in front: one fewer gives Y 525 and 523, X 521 and 10 (PHI low); two fewer give Y 523 and 521, X 10 and 5. Without `firstY` X would get 527 and 525.

One name fewer on top, calculated: `dse1` releases one name for each dead store (8 in forms 94 to 106: `position` twice, `type`, `density`, `categoryBits`, `maskBits`, `groupIndex`, `vertexCount` of the two constructors, each written again by the function). `shape.filter.maskBits = 0xffff;` writes the value that the constructor of `b2ShapeDef` has just stored. Without that statement the constructor's store is live, `dse1` releases 7, and every name that PRE takes moves one place down the list. Retail's code has one store of the mask (0x634), early, among the constructor's stores; the statement is not shown by the listing either way (West Coast Hustle's source has it).

Form 107 is form 106 without `shape.filter.maskBits = 0xffff;` (source `build/r67/body107.txt`).
Prediction: the profile of form 106 unchanged. `dse1` releases 7 names; PRE gives `first.Y` the two names in front of the last of the ten `vrp1` names and `first.X` that last name and `retval`'s name (10 or 9 after the renumbering): PHI of Y high, PHI of X low. Then the registers of the triangle loop and of the arms are retail's (triangle r7, corner r5), with slots 112 and 116, `this`, slot 44 and the last two blocks as in form 106. Left by the sums: `second.Y` (0x100 to 0x1fa, slots 24 and 28) and `width` in sl (0x4b4 to 0x528 and the reload registers behind it). Risk: the store of the mask moves in the creation block (the constructor's store stands in front of the vertices in tree order as well, so it should not); the numbering of all later names moves by one, which keeps the order.

### Form 107 (attempt 107)

Form 107: 1,884 bytes, 1,061 different, 630 of 835 lines equal: the same code as form 106, byte for byte in the function. The prediction was wrong in its premise: `dse1` still releases 8 names. The 8 dead stores are `definition.position.y` and `.x` of the constructor, the two stores of the table pointer of `b2ShapeDef` and (in the destructor) of `b2PolygonDef`, `type = -1`, `density = 0`, `categoryBits = 1` and `vertexCount = 0`. The constructor's store of the mask was never among them: a store of the value that the field already holds is removed early (before `vrp1`), and the constructor's store stays. So `shape.filter.maskBits = 0xffff;` has no effect on the code or on the names, and the listing cannot show whether the source had it. It stays in the forms (West Coast Hustle has it).

The extra name of form 106, located exactly (release list of `dce1` in forms 100 and 106 side by side): `retval.515_434 = PHI <0(39), 0(38)>`, the block in which the two false ways of the joined condition meet before `goto nextEdge`. It stands in the part of the list that the passes between `dce1` and PRE consume, so every name that PRE takes moves by one: `(int) triangle` takes the last name of that part, and the PHI of `first.X` gets the fifth odd name (521) in place of the first name of the next part. The second extra name (`retval.515_10 = PHI <1(39)>`) stands behind the place of `first.X` and would be its PHI (10, low) if the first were not there. A joined condition always has that meeting block, so the joined form needs one name fewer from another natural cause in front of it (in the release order of `dce1`: the threading copies and the exit PHIs of `vrp1` for `found`, `b`, `edge`, `t`, the three corners and the two partitions). None could be calculated in this visit; the sixth attempt was not used.

### State at the end of round 67

| form | change | bytes | different | lines equal of 835 | kept |
| --- | --- | --- | --- | --- | --- |
| 103 | whole edge (position to store) in a late bool function `addWall`, `if (addWall(...)) break;` | 1,880 | 906 | 546 | source `build/r67/body103.txt` |
| 104 | scan to last product in a late bool function `wallFaces`, creation in the caller in front of `break` | 1,884 | 863 | 657 | `-form104.patch` |
| 105 | form 104 without `firstY` | 1,884 | 948 | 573 | source `build/r67/body105.txt` |
| 106 | form 100 with the two last tests joined by `&&`, the record's address in front of them; no late function | 1,884 | 1,061 | 630 | `-form106.patch`, dumps `build/r41/r106` |
| 107 | form 106 without `shape.filter.maskBits = 0xffff;` | 1,884 | 1,061 | 630 | source `build/r67/body107.txt` |

Form 100 stays the base (618 different, 792 lines). The unit source was not changed. Attempts: 5 in this visit (103 to 107; one compile of form 104 that stopped at a declaration error is not counted), 107 in total.

Inferred in the forms of this round, all marked in the patches: the functions `addWall` and `wallFaces` with their signatures (reference parameters `width` and `info`), the joined condition of form 106, and form 100's `cornerPosition`, `bodyVelocity`, the temporary `x`, the scan with `found` and its two unused labels, `firstY`.

Settled in this round:

1. **A late function is not the cause of the edge loop's entry.** The three divisions that keep the scan natural give E 14 and T 49 (a result test that leaves the loop from the scan entry) with the wrong slots; in a late bool function every test in front of the last has 61 percent, not 50. The enumeration (`build/r67/div.py`, output `div.out`) has no row that meets every condition, and the sums (`build/r67/win.py`) leave only round 58's window: S 140 to 143.9, T 43.2 to 49.9, A 0.49 to 0.57 S, C 30 to 39.9.
2. **The creation stood in the function of the edge loop, in front of a `break`** (place of the record's address, forms 103 and 104).
3. **The joined last tests are not excluded** (form 106): the sink pass moves the record's address to 0x4e0 by itself, slots 112, 116, 48 and 44 and the last two blocks are retail's with no steering statement. In the window the joined tests are the spelling the sums ask for: at S 142 they give E 12.6, T 43.7, C 36. With the natural scan (S 126.7) they give T 39, one unit short for `second.Y`, and `width` in sl.
4. The sum for the slot of `this` is 1 + u(T) + u(T / 2) + u(S) + 1 + u(0.955 S) + u(A) + 1 against 3 + 3 u(T) + 3 u(arm) + 1 for an address (confirmed in forms 100 to 106).

Next visit:

- Work on form 106, not on a late function. Two things are open and independent: (a) the scan entry, 142 in place of 126.7 (unchanged since round 58: the known spellings reach it only with one exit more in the inner loop); (b) one name fewer in front of `retval`'s meeting block, or a spelling of the joined test whose false ways do not meet (an early-inlined bool function for the two tests was not compiled; its result PHI would take the place of `retval`, so by itself it should not help).
- A different scan changes the list of (b) as well (`found`'s copies), so calculate (a) first and read the release list of `dce1` of that form before touching `firstY`.
- Do not repeat: any late bool function around the edge or a part of it (forms 103 to 105), removing `maskBits` (107), `firstY` out of a late division (105).

## Round 68 (r68-w1): the scan enumerated with a predictor model, the name stack, forms 108 and later

Scripts of this round are in `build/r68` (not committed): `pred.py` (a model of GCC 4.4.0's branch prediction for a small CFG: loop exits 9 percent divided by the number of exits with the floor of 2, 1/12 or 1/13 for the counted latch, 86 percent for a latch test, the skipped `continue` blocks, first match against the combined estimate, frequencies scaled to the hottest block), `scans.py` and `scans2.py` (enumerations of scan spellings over the model), `cond.py S A C [P]` (the six slot sums of `build/r67/win.py` for one point) and `free.py` (the points that satisfy all six sums). `pred.py` gives form 106's profile dump exactly (scan entry 126.7, 1440, 1375, 1313, block at 0x47c 64.8).

### (1) The scan entry: no natural scan is in the window

2,558 spellings were calculated (inner loop `for` or `do`, the null test in the body or in the condition, the result as a direct `goto`, a bool flag with or without `break`, an int flag, the flag in the inner and outer conditions in either order, the test behind the scan as `if (found)`, `goto` or `continue`). S is the scan entry, A the block at 0x47c:

| scan | exits inner, outer | S | A / S |
| --- | --- | --- | --- |
| `for` over `b`, flag and `break`, flag tested in the loop over `i` | 3, 2 | 121.1 | 0.50 to 0.51 |
| form 106 (`do`, flag and `break`, flag tested in the loop over `i`) | 3, 2 | 126.7 | 0.51 |
| `for`, flag in both conditions (`i < count && found == 0` in one block), no `break` | 3, 1 | 130.0 | 0.50 |
| `do`, flag and `break`, `&& !found` in the outer condition | 3, 2 | 132.6 | 0.50 |
| `do`, int flag and `break`, `i < count && found == 0` in one block (form 109, compiled: exact) | 3, 1 | 136.0 | 0.50 |
| `do ... while (found == 0 && ++b < 12)` without `break`, outer condition in one block (form 108, compiled; the model said 136.0, see below) | 2, 1 | 177.0 | 0.50 |
| the same with a `break` behind the flag as well (a test that is never true at the latch) | 4, 2 | 138.7 | 0.50 |
| a fifth exit, or four exits and the single outer exit (only with a redundant flag test) | 5 or 4, 1 | 142.2 to 143.5 | 0.50 |
| West Coast Hustle's direct `goto nextEdge` | 3, 2 | 330.6 to 355.8 | 0.18 |

A natural scan has at most three different reasons to leave the inner loop (no body, the position found, twelve bodies), so three exits; a fourth exit exists only as a second test of the flag, and the fifth is not natural in any spelling. `free.py`: the six sums have solutions only at S 142.2 with an outer entry share of 0.955 and at S 143.5 with 0.912 (T 43.5 to 49.5, A 70 to 79, C 30 to 39); with the single-block outer condition (share 0.91) S must be at least 142.86. So the window of round 67 stands, and (a) stays open: below the window the natural maximum is 136.0, and the next natural value is 164.7 (form 108's inner loop with a two-block outer condition), above it.

### (2) The name

Release stack of `dce1` in form 106 near the place of the corner values, top first: 435, 434 (`retval.515 = PHI <0, 0>`, the meeting block of the joined test), 73 (`found = PHI <1>`), 431 (`retval.512 = PHI <0, 0>` of the scan comparison), 530, 528, 526, 524, 522, 529, 527, 525, 523, 521, 10 (`retval.515 = PHI <1>`), 5 (`found = PHI <0, 0>`), 8, 189. PRE takes 5 names for the preheader PHIs (the names `dce2` released: 1, 673, 671, 132, 459), 57 representatives (432, the 8 names of `dse1`, 9 of `phicprop1`, then `dce1`'s), 11 names for the chain, then `first.Y` (527, PHI 525), `first.X` (523, PHI 521), `first.Z` (10, 5). With `firstY`, one name fewer in front gives Y 525/523 and X 521/10, two fewer give Y 523/521 and X 10/5; both fit retail's order (PHI of X low, PHI of Y high). Without `firstY` no small shift fits (about nine fewer are needed).

Levers examined and closed by calculation:

- `dse1`'s 8 dead stores: `definition.position.y/.x`, the two table pointer stores, `type = -1`, `density = 0`, `categoryBits = 1`, `vertexCount = 0`. `groupIndex = 0` is not dead because the load of `m_poolId` stands in front of its second store. A statement order that puts a load of a member between a constructor store and its second store would keep that store for `dse1` (one name fewer each), but retail's order (0x2ad196 to 0x2ad1b0: `vertexCount`, `density`, `categoryBits`, then the load of `m_poolId` and `groupIndex`) is the source order of form 106, and `width` is computed in front of the tests. No natural reordering is left there.
- `dce2`'s 6 names (two copies of the height map pointer, the copy of the count from the copied loop header, two copies of `second.Z` from `min`/`max`, the second `edge + 1`) follow from the inlined helpers and from the loop header copy.
- An early-return helper for either `&&` keeps the same number of threading copies.

The names that a different scan changes are 73, 431 and 5 (`found`'s PHIs and the comparison's `retval`): they sit directly at the place in question, so the scan decides the shift.

### Forms compiled in round 68

**Form 108 (attempt 108), prediction written before the compile.** Form 106 with the scan as an int flag in both loop conditions and no `break` behind the flag, no labels (`build/r68/body108.txt`):

    int found = 0;
    for (int i = 0; i < m_infoCount && found == 0; ++i) {
        ... do { body = info->bodies[b]; if (!body) break; if (x == ... && y == ...) found = 1; } while (found == 0 && ++b < 12);
    }
    if (found != 0) goto nextEdge;

This is no promise of a match; it decides two model questions: whether `pred.py` holds for a new loop shape, and whether `i < m_infoCount && found == 0` becomes one block with one exit (the count is a member load). Predicted: scan entry 136.0 if the outer condition is one block (132.6 if it is two), block at 0x47c 68.0; `cond.py 136 68 35 0.91` says the slot of `this`, the count slots and `width` fail, so the result should be worse than form 106 in bytes. The names: `found` has no `PHI <1>` any more (no `break`), so one name fewer in front is possible; read with `build/r61/nm.py`.

Form 108: 1,920 bytes, 1,411 different, 558 of 835 lines equal. The prediction of the scan entry was wrong (177, not 136.0); the reason is new. The outer condition is one block with one exit of 9 percent, as predicted (the member load does not prevent it). But `while (found == 0 && ++b < 12)` is not two exit tests: its right side has a side effect, so the condition goes through a bool temporary, the two tests inside get 50 percent each, and the latch's test of the temporary gets the loop branch prediction, 86 to 14, not an exit share. With the null test (4.5 percent, two exits) the loop leaves at 17.87 percent per pass. The row for this spelling in the table above is corrected by this: 177.0, and 164.7 with the two-block outer condition; a latch that is one joined condition gives 14 percent whatever the number of tests in it.

**Form 109 (attempt 109), prediction written before the compile.** Form 106 with only the flag changed: `int found = 0;` in front of the loop over the records, `i < m_infoCount && found == 0` as its condition, `found = 1; break;` in the scan, `if (found != 0) goto nextEdge;` behind the loop; both labels kept so that only one thing changes (`build/r68/body109.txt`). Predicted: scan entry 136.0 (1375 x 0.09 / 0.91), block at 0x47c 68.0; three of the six sums fail (`this`, the count slots, `width`), so no match and probably more different bytes than form 106. It is compiled for the names: `found`'s PHIs change (`PHI <1>` for the break stays, the test in the loop goes), read with `nm.py`.

Form 109: 1,900 bytes, 1,410 different, 419 of 835 lines equal. The prediction was exact: scan entry 136, block at 0x47c 68 (inner loop entered 1375, outer condition one block with 91 to 9). The corner values get low names in the wrong order (`first.Y` 11 with PHI 9, `first.X` 192 with PHI 195, `first.Z` 248 with PHI 247; PRE creates 61 representatives, not 57), and the frame and block order are far from retail, as the three failing sums said. An int flag in the outer condition is therefore not retail's scan.

### State at the end of round 68

| form | change against form 106 | bytes | different | lines equal of 835 | scan entry, 0x47c | kept |
| --- | --- | --- | --- | --- | --- | --- |
| 108 | int flag in both loop conditions, no `break` behind the flag, no labels | 1,920 | 1,411 | 558 | 177, 88 | source `build/r68/body108.txt` |
| 109 | int flag, `break` kept, flag in the outer condition, both labels | 1,900 | 1,410 | 419 | 136, 68 | source `build/r68/body109.txt` |

Form 100 stays the best by bytes and form 106 the base for the frequencies; no new patch. The unit source was not changed. Attempts: 2 in this visit (108 and 109), 109 in total. The dumps of both forms were deleted; `build/r41/r106` is kept.

Inferred in forms 108 and 109, marked in the sources: the int flag `found` in the loop conditions (both forms are rejected, so nothing of them goes into a patch).

Settled in this round:

1. **`a && b` in a loop condition is one block with one exit when `b` compares a local int with a constant, also when `a` loads a member** (`i < m_infoCount && found == 0`: 91 to 9, forms 108 and 109).
2. **A latch condition whose right side has a side effect (`found == 0 && ++b < 12`) is no pair of exits.** It goes through a bool temporary; the tests inside get 50 percent and the latch gets the loop branch prediction (86 to 14), and the counted-loop prediction (1/12) is lost (form 108). A single joined latch gives the inner loop a leave rate of 14 percent, with a null `break` in front 17.87.
3. **The scan entry of the window is not reachable by a natural scan** (table in (1)): the natural values jump from 136.0 to 164.7. Values in the window need a fourth exit edge of the inner loop together with the one-block outer condition (142.2) or a fifth exit; the only fourth exit found is a second test of the flag, which is never true where it stands.
4. **`dse1`'s dead stores cannot be changed by a natural statement order** (retail's store order at 0x2ad196 to 0x2ad1b0 is form 106's source order).

Next visit:

- The scan is closed as the cause of the entry: do not enumerate scan spellings again (rounds 58 and 68 agree, now with an exact model). If the window of round 67 is right, the missing factor is not in the scan's exits. Check the window itself: the six sums assume the joined last tests and form 106's blocks in front of the scan; `free.py` shows which sums bind (the slot of `this` and the count slots need S; `width` needs A). A different natural spelling of what stands between the edge `switch` and the scan (the `continue` tests of the two arms, 72 percent each into the scan entry) changes S without touching the scan: S is the scan entry, and its predecessors are the two arms. That side was not enumerated in this visit.
- For the name: the three names that the scan owns (`found = PHI <1>`, the comparison's `retval`, `found = PHI <0, 0>`) sit at the place in question; any change of the scan moves them, so fix the frequencies first.
- Do not repeat: an int flag in the loop conditions (108, 109), a joined latch condition (108), a reordering of the shape's fields.

## Round 69 (r69-w2): the neighbour tests and the head of the edge loop set free

Form 106 was rebuilt unchanged with dumps: 1,884 bytes, 1,061 different, 630 of 835 lines equal, the profile of `build/r41/r106` to the number (no attempt; the second copy of the dumps was deleted). Scripts of this round are in `build/r69` (not committed): `model.py` (the whole function as a graph for `build/r68/pred.py`; it gives every block of form 106's profile dump: 9, 54, 39, 19, 17, 176, 88, 127, 1375, 65, 17, 32, 65, 3, 137, 103), `sums.py` (all combinations against the sums), `free.py` (the sums with the blocks free), `allrefs.py` (references of every pseudo per block with its disposition).

### (1) Where the 72 percent come from, and what a natural spelling can make of them

Profile dump of form 106, blocks 22 and 26 (the two arms): "opcode values nonequal (on trees) 28%" and "continue 50%", combined by DS theory to 28 percent for the `continue` edge. No first match estimate applies (the test is no loop exit: at the profile pass the counter is unknown, so the `continue` of edge 1 is an ordinary way to the latch). `continue` is neutral (hit rate 50), so the 72 percent are the "not equal" estimate alone: GCC 4.4 gives it to every `==` or `!=` of two integer values unless one side is the constant 0 or the operands are floats or pointers.

| Spelling | Estimate | Why |
|---|---|---|
| `if (CLIFF == x >> 13) continue;` (forms so far), the sides exchanged | 72 | not equal |
| `if (CLIFF != region) { rest }`, `if (...) goto nextEdge;`, `if (!cliff) break; continue;` | 72 | the same two edges; GCC 4.4 has no `goto` estimate in this build (block 36 of the dump, the `goto nextEdge` of the scan, lists the loop exit only) |
| the region as a bit field, an `unsigned short` shifted, an `int`, an enum compared with the static | 72 | the type does not matter for `==`; only a constant 0 or a float removes the estimate, and retail compares two loaded values (0x372: `cmp r3, r2`, r3 the static `MATERIAL_TYPE_CLIFF`) |
| a local for the neighbour, the neighbour index or the edge index stored first | 72 | no new edge |
| an inline accessor that returns the region, or a bool function with one `return a == b;` | 72 | inlined early; `forwprop1` runs in front of the profile pass and puts the comparison back into the `if` (the profile dump of the whole unit has no `x = a == b; if (x != 0)` with `==` at all) |
| a bool function with two returns (`if (...) return true; return false;`), or a bool local set in an `if` | 50 | the result reaches the test through a PHI; the test is `retval != 0`, a comparison with 0, so it has no estimate. Seen in this unit: `isWallCandidate` in `AddCollisionForTri` (profile dump, block 4: no "not equal", only the caller's call and early return estimates). The comparison inside keeps its 28 to 72 but both ways meet again |
| the test in a function that is inlined late, `return false` | 80 | rounds 51 and 52 (forms 57, 61, 62): not equal with early return; needs 36 insns, so the whole choice of the points in the function (excluded by round 51: block order and the age of the corner offsets) |
| one variable set in both arms and one test behind the switch | 72 for one test | excluded by retail's listing: each arm has its own loads and its own `cmp` (0x372, 0x462), and the arm of edge 1 jumps straight to the loop exit (0x466 `b 0x6ec`). That jump is threaded from `edge == 1`, which is known only in a block that the arm of edge 1 dominates. A common test block behind the join cannot be copied by the threader (its condition is not known on either entry edge), and a bool set in both arms would leave the `cmp` with a stored flag |
| the arm of edge 1 leaves the loop itself (a `break` where the arms are `if`/`else`) | 97 (loop exit, first match, three exits) | calculated only; `if (edge == 1)` gives the arms 28 and 72 percent (retail compares with 1, so `edge == 0` or `if (edge)` is not it), which the slots exclude (below) |

So the tests in the arms have 72 or 50 percent each, nothing else, and 50 only through a bool function with two returns (or the 80 of a late function, which is closed).

### (2) Which requirement on H comes from retail

Not from retail: "edge loop body 176", "H = S / 0.72", "E = 0.0471 H + K", "T = E / 0.2875" and the window "S 140 to 143.9" are relations of the forms. From retail come only the orders of the stack slots and the registers, and they bound the blocks one by one. Read from `ira.txt` of form 106 (the list "Slot n (freq,size)" and the lines "Assigning"): IRA joins spilled pseudos that do not overlap (each one into the first earlier set, in falling order of frequency), sorts the sets by their summed frequency (ties by the lower pseudo number) and gives the slots in that order, sp + 24 + 4 x number. With the references of form 106's RTL (`allrefs.py r106`; one unit = 10 of 10,000):

| Condition | Sum (units; t triangle block, h block of the `m_body` test, s scan entry, s2 its loop entry, a block at 0x47c, c block behind the length test, m0 and m1 the arms, b15 the block behind the test of arm 0, l latch of the triangle loop, v velocity block, p preheader of the edge loop) | From |
|---|---|---|
| 1 `this` in slot 48 | 1 + t + h + s + 1 + s2 + a + 1 >= 3 + 3 t + 3 m0 + 1 and the same with m1 (the addresses of `second` and `third`: three loads in their arm) | retail: `this` 48, `third` 52, `second` 56 |
| 2 the copy of `m_infos` in slot 44 | 1 + 2 s2 + c >= b15 + 2 m1 + a (`pointB`: one reference behind the test of arm 0, two in arm 1, one at 0x47c). If `pointB` is ahead, the three values of the triangle block join its slot and 44, 60 and 64 change | retail: 0x3a6 |
| 3 slots 112 and 116 | 2 + l >= 1 + t + c | retail |
| 4 `second.Y` in r9 | 2 t + p >= 10 (push order of loop 1) | retail 0x100 to 0x1fa |
| 5 `normal` | 2 t + v + c >= p + m0 and p + m1 | retail: slots 92 to 108 |
| 6 `width` | the two arms of the choice 6 units: A >= 68.5 | retail 0x4b4 to 0x528 |

So H enters only through the arms (m0 = m1 = H / 2: retail has the statements of each arm in front of its test, 0x32a to 0x374 and 0x416 to 0x462, so the arms are not thinned by the tests) and always on the losing side: conditions 1, 2 and 5 are upper bounds on the arms. Round 67's sum for condition 2 had `2 m + 2 a` for `pointB`; the true third term is b15, the flow of arm 0 into the position block, which is the one place where the two neighbour tests count separately.

`free.py` (S 126.7 and its loop entry 121 fixed by the scan of form 106; H, b15, A, C, T free; L = T / 0.72, E = 0.2875 T): all six hold for
- arms at 80 to 89 (H 160 to 178, form 106's 176 included): T 43.5 to 49.5 with c up to 3, or T 40 to 43 with c up to 2; A 70 or more; **b15 below 60** (form 106: 63); the flow through the `break` K = E - 0.0471 H = 4.1 to 6.7 (form 106: 2.9);
- arms at 70 to 79 (H 140 to 158): the same T, A 68.5 or more, b15 below 80 (T 40 to 43) or 90, K 4.1 to 7.6;
- arms at 60 to 69: K 5 to 8.6.
- arms at 90 or more (H from 180): nothing. **So retail bounds H from above: H below 180 at S 126.7.** A rarer pass of the neighbour tests (50 percent: H 253) is on the wrong side.

With H = 176 the window therefore is not "S 140": it is S 126.7, A 70 to 99, T 43.5 to 49.5, K 4.1 to 6.7 and the block behind the test of arm 0 below 60, the one behind arm 1 above 67 (the two add up to S). That asks for unequal tests (about 0.68 or less against 0.76 or more), or for arms below 80.

`sums.py`: all natural combinations (each neighbour test direct, through a bool, or as a loop exit for edge 1; the arms by `switch`, `if (edge == 1)`, `if (edge != 1)`; the last tests joined, nested or as two `continue`; scan of form 106), with the profile of each calculated by `pred.py`:

| Combination | H | arms | E | T | fails |
|---|---|---|---|---|---|
| direct, direct, switch, joined (form 106) | 176 | 88, 88 | 11.2 | 39.0 | `second.Y`, `width` |
| direct, direct, switch, nested (form 100) | 176 | 88, 88 | 9.75 | 33.9 | `second.Y`, `width` |
| bool, bool, switch, joined | 253 | 127, 127 | 14.85 | 51.7 | `this` (41 against 55), copy of `m_infos` (28 against 36), `width` |
| bool, direct (or the reverse), switch, joined | 208 | 104, 104 | 12.7 | 44.2 | `this`, copy of `m_infos`, `normal`, `width` |
| direct, exit, switch, joined | 150 | 75, 75 | 8.8 | 30.7 | `second.Y`, `width` (three exits of 3 percent) |
| bool, exit, switch, joined | 172 | 86, 86 | 9.9 | 34.3 | `second.Y`, `width` |
| any with `if (edge == 1)` or `!= 1` | | 72 and 28 percent of H | | | `this` (the address of `second` gets 3 x 12 or more), `normal` |
| the last tests as two `continue` | 176 | 88, 88 | 24.5 | 85.2 | `width` only by the sums, but the test in front of the creation is then no loop exit (a block with a `continue` is skipped), the creation has 16 (retail's is cold: `width` stays in sl over its calls, the arm for 200 stands at the end) and T above 79 doubles the corner code (form 93) |

No natural combination meets all six. `width` fails in every row because A / S is the scan's (0.512). The block order was not replayed for the rows, because none passes the sums.

### (3) The names

Not calculable without a compile: a bool function adds one PHI of `retval` per arm, which `vrp1` threads and `dce1` releases; where they land in the release stack (in front of or behind 434, the meeting block of the joined test) decides whether the corner values move up or down. Read from the dumps of form 110.

### Prediction for form 110 (written before the compile)

Form 110 is form 106 with one change: both neighbour tests go through `static inline bool isCliffEdge(int edge, unsigned short face)` with two returns (`if (CLIFF == s_neighbors[CLIFF][edge][face] >> 13) return true; return false;`; source `build/r69/body110.txt`). The function is inferred. It is no promise of a match: by the sums above it must be worse. It decides (a) whether a bool PHI gives the arms' tests 50 percent, (b) whether the sums hold for another H (the first form of this regime with H other than 176), (c) the fit "preheader = E + 0.096 H", (d) what the two PHIs do to the names.
Prediction: inlined early; at the profile pass each arm has the comparison (28 to 72) into a block with `retval = PHI <1, 0>` and a test of it with "continue 50%" only. Profile: scan entry 127, **edge loop body 253, arms 127 each, head 265, edge loop entry 15 (14.85), triangle block 52 (51.7)**, latch of the triangle loop 72, 26 and 22 behind the facing test, search loop 137 and 131 times 51.7 / 39; 65 behind the scan, 32, creation 3. Code: the same instructions as form 106 in the arms (the PHI test is threaded away); `second.Y` in a register (t 5, preheader about 39); `this` loses slot 48 to the two addresses (41 against 55); the values of the triangle block leave slot 44 (`pointB` 36 against 28); so far more different bytes than form 106.

### Form 110 (attempt 110) and the prediction for form 111

Form 110: 1,884 bytes, 1,081 different, 562 of 835 lines equal (dumps `build/r41/r110`, source `build/r69/body110.txt`). The prediction held in every calculated point:

- Profile: each arm has the comparison at 28 to 72 and then a test of the PHI with "continue 50%" only; scan entry 127, **edge loop body 253, arms 127, head 265, edge loop entry 15, triangle block 52**, latch 72, 26 and 22 behind the facing test, search loop 137 and 130. So a bool that reaches the test through a PHI has no estimate, and S stays where the scan puts it.
- RTL: the preheader of the edge loop has 39 (E + 0.096 H = 39.2: the fit holds for another H). **The blocks behind the two neighbour tests have 91 each, 0.72 of the arm, not 0.5**: `vrp1` threads the PHI test away and the block behind it takes the probability of the comparison. So b15 is 0.72 m0 for every spelling with a direct comparison in the arm, and the free number of (2) is gone: b15 below 60 means arms below 83.3, **H below 166.7**.
- Slots, as the sums said: `this` has 40 against 55 for each address and falls to slot 68 (set 11); `pointB.x` (39) is ahead of the copy of `m_infos` (28) and the values of the triangle block join its slot. `second.Y` has a register and `third.Y` is spilled (T counts 5).
- Names: PRE gives `first.Y` 527 and 534, `first.X` 532 and 530, `first.Z` 528 and 526: three names more in front than in form 106 (the two PHIs of `retval` and one threading copy). All PHIs high; the wrong direction.

So the sums are confirmed at a second H, and the result for the coordinator's idea is: a rarer pass of the neighbour tests raises E and T (15 and 52) but the arms rise with H and take slot 48 from `this` and slot 44 from the copy of `m_infos`. Retail needs the opposite: with S at 126.7, **H at 166 or less, a mean pass of 0.76 or more** (round 51 found "a mean of 0.76" on the old base; this is the same number from the sums of forms 100 to 110), and with it K at 4.1 to 7.6 and A at 68.5 or more. The spellings of (1) give 0.72 or 0.5 only. No natural combination is left on the side of the neighbour tests.

One statement of the model is still unproved and decides what the last two tests can be: rule "a block with a `continue` gets no loop exit estimate" (round 58, `pred.py`) against round 60 and round 62 ("the last two tests as `continue` or nested: the same edges; the test in front of the created shape is a loop exit either way"). No form since round 41 has a `continue` in a block that also leaves the loop. By `pred.py` the natural pair of `continue` gives the last test 50 percent, the creation 16, E 24.5 and T 85.

Form 111 is form 100 (the base with retail's names) with one change: `if (!(length > 0.0004f)) continue;`, the reference `info`, `if (!(product > 0.0f)) continue;`, then the creation and `break` (source `build/r69/body111.txt`). It decides the rule; it is no proposal.
Prediction if `pred.py` is right: the last test has "continue 50%" and no "loop exit" line; 65 at 0x47c, 32 behind the length test, **creation 16, edge loop entry 24 or 25, triangle block 85**, latch 118, 43 and 36 behind the facing test, search loop 225 and 215, the loop that stores the body about 136 at its head. Code: the `break` edge of the corner search has 10, so PRE doubles the corner code as in form 93; the creation is hot; the size is not 1,884 and far more bytes differ than in form 100. If round 60 is right instead: the profile and the code of form 100 (618 different), byte for byte.

### Form 111 (attempt 111)

Form 111: 1,868 bytes (retail 1,884), 1,373 different, 489 of 835 lines equal (dumps deleted; source `build/r69/body111.txt`). The prediction of `pred.py` held to the number:

- The last test (block 45 of the profile dump) has "continue 50%" and nothing else; the length test (block 43) the same. No "loop exit" line: **a block with a `continue` edge gets no loop exit estimate, also when its other edge leaves the loop.** Round 58's rule and `pred.py` are right; the statements of round 60 and round 62 ("the same edges, a loop exit either way") are wrong.
- Profile: 65, 32, **creation 16, edge loop entry 24, triangle block 85**, latch 118, 43 and 36, search loop 225 and 215, store loop 137.
- Code: PRE inserts the index load of the corner search on the other exit (the `break` edge has 10), the function is 16 bytes shorter, and the frame differs from 0xc on. So the two last tests of retail are not two `continue`: the test in front of the creation is a loop exit at the profile pass (nested `if`, or the joined condition).
- Names, for the record: `first.Y` 523 and 521, `first.X` 519 and 5 (Y high, X low).

### State at the end of round 69

| form | change | bytes | different | lines equal of 835 | kept |
| --- | --- | --- | --- | --- | --- |
| 110 | form 106 with both neighbour tests through an inline bool function with two returns | 1,884 | 1,081 | 562 | source `build/r69/body110.txt` |
| 111 | form 100 with the two last tests as `continue` | 1,868 | 1,373 | 489 | source `build/r69/body111.txt` |

Form 100 stays the best by bytes (618) and form 106 the base for the frequencies; no new patch. The unit source and the configuration were not changed. Attempts: 2 in this visit (110 and 111; 4 of the 6 allowed were not used, because no further form has a calculation behind it), 111 in total. The dumps of forms 110 and 111 and the second copy of form 106 were deleted; `build/r41/r106` and `build/r41/r100` are kept.

Inferred in forms 110 and 111, marked in the sources: the function `isCliffEdge`, the spelling of the last tests as `continue`. Both forms are rejected, so nothing of them goes into a patch.

Settled in this round:

1. **The 72 percent of the neighbour tests are the "not equal" estimate alone**, and every direct spelling has it (table in (1)). Only a bool that reaches the test through a PHI gives something else (50), and the late function of rounds 49 to 52 gave 80.
2. **A bool function with two returns gives 50 percent, and S stays** (form 110: H 253, E 15, T 52). The block behind the test still has 0.72 of its arm after `vrp1`.
3. **Retail bounds H from above, not from below.** The arms (H / 2 each) stand against `this` (slot 48), against the copy of `m_infos` (slot 44) and against `normal`. With S at 126.7 the six sums need H at 166 or less (a mean pass of 0.76 or more), K = E - 0.0471 H at 4.1 to 7.6 and A at 68.5 or more; with H at 176 they have no solution because conditions 2 and 3 need c at 4 and at 3. Round 67's window "S 140 to 143.9" is the same requirement seen from the other side (S / H of 0.76 to 0.8 with H = S / 0.72 would need S itself higher); neither side has a natural spelling.
4. **Condition 2 of round 67 was written with the wrong term**: `pointB` has b15 + 2 m1 + a (one reference behind the test of arm 0), not 2 m + 2 a.
5. **A block with a `continue` gets no loop exit estimate** (form 111). The natural pair of `continue` in front of the creation is excluded for retail: creation 16, T 85, corner code doubled.
6. The preheader of the edge loop in the RTL is E + 0.096 H (forms 91, 103, 106, 110).
7. IRA's slot order, read from the dump: sets of joined spilled pseudos in falling order of their summed frequency, ties by pseudo number, sp + 24 + 4 x place. The lines "Slot n (freq,size)" of `ira.txt` give the frequencies IRA uses; `refs.py` and `allrefs.py` are one block off from about bb32 on (bb48 and bb49 of the asmcons dump are 148 and 54).

Next visit:

- The neighbour tests are closed: 72 or 50, and 50 is on the wrong side. Do not compile a bool helper, a flag or a late function for them again.
- The menu of K (the flow through the `break`, also the frequency of the creation) with A at 64.8: 1.46 (nested), 2.92 (joined), 16.2 (two `continue`), 32.4 (joined with `continue`). The sums ask for 4.1 to 7.6 with H at 166 or less, or 4.1 to 6.7 with H at 176 and b15 below 60 (not reachable: b15 is 0.72 of the arm). So the missing piece is one of: a loop exit test that is reached by 91 to 149 (the scan entry and nothing else), or a mean pass of the neighbour tests of 0.76 or more with K at 4.1 or more. Both were open before this round; what is new is that the sums are now confirmed at H 176 and 253 and at T 34 to 85, so the fault is not in the sums.
- Rule 5 is a tool that was not enumerated for the other loops of the function: a `continue` in a block that also leaves a loop removes the exit estimate of that block and leaves the share of the other exits as it is (the number of exits still counts it). `build/r68/scans.py` has it for the scan (`cont1`, `cont2`); the corner search (`if (index != vertex) continue; break;`: the search loop falls from 2.64 T to about 2.2 T) and the loop that stores the body were not calculated against the push order of loop 1 (`psim.py r106 6=.. 7=..`). Neither spelling is natural, so this is a last resort.
- For the names on form 106 nothing was found: every 72 percent spelling of the arms leaves the release stack of `dce1` as it is (they differ only in names made before the profile pass, which keeps the order), and a bool PHI adds three names in front.

## Round 70 (r70-w1): the arm of edge 1 as a literal exit of the edge loop

Lead of the coordinator: retail's `b 0x6ec` at 0x466 (arm of edge 1, neighbour is a cliff) is not a threaded `continue` but a literal `goto` to a label behind the edge loop. Scripts of this round are in `build/r70` (not committed): `all.py` (the graph of `build/r69/model.py` with the scan as a black box of entry S, pass share a and loop-entry share P; options for both neighbour tests, the last tests and the loop form; the six sums of `build/r69/sums.py`).

### (1) and (2) Calculated before any compile (`python build/r70/all.py`)

Rule that decides the lead: `predict_loops` divides the 9 percent by the number of exit edges of the loop. With the arm of edge 1 leaving the loop the edge loop has three exit edges (head test, arm 1, the test in front of the creation), so each has 3 percent, the head test included. E is then 0.03 x (H / 0.97 + H / 2 + X), X the block of the last test, not 0.0471 H + K: the head's share falls from 8.29 to 4.64 and the new exit adds only 2.25.

| form | exits | pass | H | head | arms | into the scan from arm 0, arm 1 | E | T | L | A | C | creation | flow out other than the head | fails |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| 106 (joined), `continue` in both arms | 2 | 0.72 | 176.0 | 184.3 | 88, 88 | 63, 63 | 11.21 | 39.0 | 54.2 | 64.9 | 32.4 | 2.92 | 2.92 | `second.Y`, `width` |
| 106 with `goto nextTriangle` in arm 1 | 3 | 0.845 | 149.9 | 154.6 | 75, 75 | 54, 73 | 8.83 | 30.7 | 42.7 | 64.9 | 32.4 | 1.95 | 4.20 | `second.Y`, `width` |
| 100 (nested), `continue` in both arms | 2 | 0.72 | 176.0 | 184.3 | 88, 88 | 63, 63 | 9.75 | 33.9 | 47.1 | 64.9 | 32.4 | 1.46 | 1.46 | `second.Y`, `width` |
| 100 with `goto nextTriangle` in arm 1 | 3 | 0.845 | 149.9 | 154.6 | 75, 75 | 54, 73 | 7.86 | 27.3 | 38.0 | 64.9 | 32.4 | 0.97 | 3.22 | `second.Y`, `normal`, `width` |

- H 150 and the mean pass 0.845 are as the coordinator's rough calculation said, and b15 (54) is below 60. But round 69's requirement "K 4.1 to 7.6" was written for E = 0.0471 H + K; what retail needs is T at 40 or more (E at 11.5 or more), and with three exits E is 8.83 or 7.86. Round 69's table has this row already ("direct, exit, switch, joined": H 150, E 8.8, T 30.7).
- `goto nextEdge` in the arm of edge 0 in place of `continue`: the same two edges; the block loses the "continue" line, which is neutral, and it is no exit, so every number is that of the `continue` row (rows `nb0=goto` of `all.py` are equal to `nb0=cont` to the last digit).
- `goto nextEdge` in the arm of edge 1 (no exit): the same as `continue`.
- The `break` behind the creation as `goto nextTriangle`: the same exit edge (the creation is outside the loop either way); no row changes.
- The scan's exit as a `goto` out of the edge loop is excluded by the listing: 0x3f6 falls into 0x3f8, the block that counts `edge`.
- The edge loop as `do ... while (++edge < 2)` with the exit in arm 1 (latch test 86 to 14): E 24.6, T 85.6; the corner code doubles above T 79.
- All natural scans of round 68 (S 121.1, 126.7, 130.0, 132.6, 136.0, and 164.7 and 177.0 of form 108's inner loop) times the two spellings of arm 0, three of arm 1, joined or nested last tests, `for` or `do`: 168 rows, **none meets the six sums**. A is 0.50 to 0.512 of S in every row (61.2 to 68.0 for S up to 136), so `width` fails wherever S is natural and below 137. With the exit in arm 1 the best rows are S 126.7 to 136.0 joined: two fail (`second.Y`, `width`), as form 106. The only rows with one failure have S 164.7 or 177.0: form 108's scan with the exit in arm 1, joined, `for`: H 209.5, E 12.28, T 42.7, A 88.5, C 44.3; only slots 112 and 116 fail (8 against 9; T at 43.2 or C below 40 would hold). Form 108 itself was far off (1,920 bytes), and the sums were fitted at S 126.7, so this row is a pointer, not a prediction.
- Block order and the count of the edge loop: not calculable from the model alone; read from the dumps of form 112 (below).

So by the model the lead does not give retail's frequencies: T falls (30.7) where it must rise (40). What the model cannot say is (3), the names: with a literal exit `vrp1` has no `continue` of edge 1 to thread through the latch and the head, so it makes fewer copies and PHIs, and form 106 needs exactly one or two names fewer in front. That is the reason to compile it.

### Prediction for form 112 (written before the compile)

Form 112 is form 106 with one change: in the arm of `case 1` the statement behind the neighbour test is `goto nextTriangle;` in place of `continue;`, and the label `nextTriangle:;` stands directly behind the edge loop, at the end of the triangle loop's body (source `build/r70/body112.txt`). Inferred.
Profile: the block of arm 1 has "loop exit heuristics 3.0%" as first match (the "not equal" line ignored); the head test and the flag's test have 3.0 percent as well; arm 0 keeps 28 percent with "continue 50%". The loop head keeps its preheader with `PHI <0, 0>` (the two entries from the body test are untouched), so the count stays unknown. Blocks: scan entry 127, edge loop body 150, head 155, arms 75 and 75, **edge loop entry 9 (8.83), triangle block 31 (30.7)**, latch of the triangle loop 43, 15 and 13 behind the facing test, search loop 108 and 81, 65 at the quarter turn, 32 behind the length test, creation 2.
Code: by the sums the same verdicts as form 106 (`this` 37 against 34, copy of `m_infos` 28 against 25, slots 112 and 116 at 7 against 7, `second.Y` spilled, `width` in sl). PRE makes the PHIs of `first` at an entry of 9 (round 65); 8.83 is below every entry seen so far, so this is a risk. Names: not calculable; if the literal exit removes one or two of the names in front (the copies of the threaded `continue`), `first.Y` gets a high PHI and `first.X` 10 or 5, and the triangle loop has retail's registers; then far fewer bytes differ than in form 106 (1,061). If the list moves by more, the form says nothing about the frequencies.

### Form 112 (attempt 112)

Form 112: 1,876 bytes (retail 1,884), 1,093 different, 548 of 835 lines equal (dumps deleted; source `build/r70/body112.txt`, `build/r41/r112.cpp`).

- Profile, as predicted to the number: the block of arm 1 has "loop exit heuristics 3.0%" as first match and "opcode values nonequal" ignored; arm 0 keeps 28 percent with "continue 50%"; the head test, the flag's test and arm 1 have 3.0 percent each. Scan entry 127, edge loop body 150, head 155, arms 75 and 75, **edge loop entry 9, triangle block 31**, latch 43, 15 and 13 behind the facing test, search loop 108 and 81, 65 at the quarter turn, 32, creation 2. The loop head keeps `edge_198 = PHI <0(17), 0(15)>`: the count stays unknown.
- **PRE does not make the PHIs of `first`** (the risk the prediction named; no "Found partial redundancy" for `first.Y`, `first.X`, `first.Z`). Cause, from GCC 4.4's `do_regular_insertion`: a partial redundancy is inserted only if an edge on which the value is available is optimised for speed, that is has a frequency of 10 or more of 10,000. The value is available on the entry edge of the edge loop. With the literal exit nothing of the edge loop is threaded, so the frequencies at PRE are consistent and the entry is the head less the latch, 150 - 0.968 x 146 = 9. In forms 100, 101 and 106 the same edge has 27 or 28 only because `vrp1` and `dom1` thread the `continue` of arm 1 out of the loop without lowering the head (the "preheader = E + 0.096 H" of round 69 is exactly that flow; round 65's "the limit of E does not hold" is true only for the threaded forms). Retail has the PHIs: 0x404 to 0x410 reloads `first.X`, `first.Y`, `first.Z` behind the count of `edge`, which is PRE's insertion on the latch edge.
  **So a literal exit in arm 1 needs an edge loop entry of 9.5 or more by its own exits**, 0.03 x (H / 0.97 + H / 2 + X): with the joined tests that is a scan entry of 137 or more, with nested tests 153 or more. No natural scan of round 68 has it (136.0 gives 9.43).
- The code without the PHIs: each arm loads `first` itself, the block at 0x404 (reload and the copy of the `switch` test) does not exist, `bne` at the count of `edge` goes back to the head, and the latch of the triangle loop and the return follow the count of `edge` directly (ours 0x3fe to 0x41e; retail has them at 0x6ec). `build/r41/bbro_zero.py` reproduces form 112's order (45 of 45 blocks): trace 3 ends with the count of `edge` (146), and the latch (43) and the return (7) are its next two traces. The frame differs from 0xc on.
- (3) The names: the free list at PRE is the same as form 106's. The chain of the index table takes the same eleven names (91, 435, 434, 73, 431, 530, 528, 526, 524, 522, 529), and the names that follow are 527, 525, 523, 521, 10, 5, which the scan's record address takes in form 112 and `first.Y`, `first.X`, `first.Z` take in form 106. **A literal exit does not move the names**: the PHIs that `vrp1` makes for the threaded `continue` of arm 1 are not among the names in front. Form 106 would still have one name too many.

So the lead is refuted by a compile on both counts: the exit lowers the entry of the edge loop below PRE's limit, and it leaves the names as they are. The same form on form 100 (nested, E 7.86) and with `goto nextEdge` in arm 0 was not compiled: both have an entry below 9.5 by calculation, and `goto nextEdge` changes no edge.

### Corrections to the sums, found while checking them against `ira.txt` of forms 100 and 106

`build/r69/sums.py` has two wrong terms; `build/r70/all.py` and `free70.py` have them corrected.

1. Slots 112 and 116 are r202 against r215 (lines "Slot 23" and "Slot 24": 7 and 7 in form 106, 6 and 7 in form 100), that is 2 + u(L) against 1 + u(T) + u(C), as rounds 65 to 67 wrote. `sums.py` used r141 (3 + u(L)), which is slot 15.
2. `this` (r222) has 37 in form 106, not 38: its last reference stands in the creation block (one unit), not in the head of the store loop.
3. `second.Y` also holds when C is below 30 (round 65, confirmed by form 101); `sums.py` has only 2 u(T) + u(preheader) >= 10.

With these, at S 126.7 and arms of 88: `this` is 31 + u(T / 2) + u(A) against 16 + 3 u(T) + 24, so **from T 40 on `this` loses slot 48 unless A is 70 or more or the arms are below 80**; and slots 112 and 116 need T at 43.2 or more once T counts 4 (or C below 30). Rows that round 69 counted as passing with T 40 to 43 do not pass. In particular form 106 with the unit's empty late call in an `else` arm of the body test (T 42.0) fails `this` and the count slots, and form 106 with the empty call in the arm of 200 alone fails only `second.Y` (T 38.99).

### What the corrected sums leave (`python build/r70/free70.py`, `scans3.py`)

`free70.py` runs the six sums over a free scan entry S for both regimes (arm 1 `continue`: pass 0.72, two exits; arm 1 literal exit: pass 0.845, three exits and the entry at 9.5 or more), joined or nested last tests, the plain body test or the empty call in its `else` arm (q 0.2875 or 0.267), the plain width or the empty call in the arm of 200, and pass shares a = A / S of 0.512, 0.50, 0.4665, 0.28, 0.27, 0.236, 0.187.

- Arm 1 `continue`, joined, no empty call: **S 157.1 to 158.3 with a at 0.50 or 0.4665** and 0.955 of S entering the loop over `i` (H 218 to 220, E 13.8 to 13.9, T 48.0 to 48.4, A 73 to 79, C below 40). Nothing at a 0.512, nothing at any S below 157. This is round 58's window (157.25 to 158.25, found then with the old joint model) from sums that forms 100 to 112 confirmed, so it has two independent derivations. The same S with nested tests needs the empty call in the `else` arm.
- Arm 1 literal exit: nothing below S 213; windows from S 231 (a 0.27 or 0.28, with the empty call in the arm of 200) and from S 244.7 to 253.4 (a 0.28, joined or nested, no empty call). These are far from every compiled form (the sums were confirmed at S 121 to 136 only; form 93 at S 331 lost `this` to a register, which no sum describes), so they are pointers.
- `scans3.py` (the enumeration of round 68 with the joined latch of form 108 added as one block with the loop branch estimate): 3,110 scans, **none with S in 157.1 to 158.3**; the nearest are 164.3 and 164.6 (form 108's inner loop with the flag tested in the loop over `i`), where `this`, the copy of `m_infos` and the count slots fail. The inner loop must be left with 17.1 percent per turn (S / 0.0921); 13.75 (form 106), 14.4, 15.45 and 17.87 are what the spellings give, and 17.1 is the six exits of form 85.
- The rows of `scans3.py` with S 229 to 244 come from a latch written `++b < 12 && found == 0` taken as two exit tests; by round 68's rule 1 that condition is one block (one test with the loop branch estimate), so those rows are not real.

### State at the end of round 70

| form | change against form 106 | bytes | different | lines equal of 835 | kept |
| --- | --- | --- | --- | --- | --- |
| 112 | `goto nextTriangle;` in the arm of edge 1 in place of `continue;`, label behind the edge loop | 1,876 | 1,093 | 548 | source `build/r70/body112.txt` |

Form 100 stays the best by bytes (618) and form 106 the base for the frequencies; no new patch. The unit source and the configuration were not changed; no linked run of the unit, because no form matched. Attempts: 1 in this visit (form 112; 5 of the 6 allowed were not used, because every further form of the lead has an entry below PRE's limit by calculation and no natural scan reaches the window), 112 in total. The dumps of form 112 were deleted; `build/r41/r106` and `build/r41/r100` are kept.

Inferred in form 112, marked in the source: `goto nextTriangle;` and its label. The form is rejected, so nothing of it goes into a patch.

Settled in this round:

1. **The arm of edge 1 does not leave the edge loop by a literal `goto` or `break`** in any form with a natural scan: three exit edges give each 3 percent, the entry falls to 8.83 (joined) or 7.86 (nested), and PRE then does not make the PHIs of `first` that retail's 0x404 to 0x410 shows. Retail's `b 0x6ec` at 0x466 is the threaded `continue`.
2. **PRE's condition, exactly**: the edge on which the value is available must have a frequency of 10 or more at PRE. For the corner values that edge is the entry of the edge loop; the threaded `continue` of arm 1 is what lifts it to 27 in the forms so far.
3. A literal exit of the edge loop does not change the names that PRE takes.
4. `goto nextEdge` in place of `continue` in an arm changes no estimate (the "continue" line is neutral and the block is no exit).
5. The sums of round 69 had two wrong terms (above). Corrected, the one window without any empty call is S 157.1 to 158.3 with a pass share of 0.50 or 0.4665 behind the scan, joined last tests, plain body test and plain width.

Next visit:

- Do not repeat: any literal exit of the edge loop from an arm (form 112), `goto nextEdge` in an arm, form 106 with the empty call in the `else` arm of the body test (fails `this` and the count slots by the corrected sums).
- The target is now one number with two derivations: a scan entered with 157.1 to 158.3 whose pass share is 0.50 or less, with everything else as form 106. That is an inner loop left with 17.1 percent per turn and a flag tested again behind the loops (or `&& !found` in the outer head). `scans3.py` has no natural spelling for it; what was not enumerated is an inner loop whose exits are not all loop exits of the same loop (a body test that leaves both scan loops at once together with a flag for the equal case), and a scan whose loop over `i` is the `do` form.
- The names of form 106 are untouched by everything tried in rounds 68 to 70; a scan that reaches the window changes `found`'s three names anyway, so read the list after that.
- Use `build/r70/free70.py` for sums, not `build/r69/sums.py`.

## Round 71 (r71-w1): second tests of a known condition at a join

Scripts of this round are in `build/r71` (`free71.py`, `cand.py`, `cand2.py`, `menu.py`, `grid.py`, `calls.py`). The results of the calculation are written below the forms.

### Prediction for form 113 (written before the compile)

Form 113 is form 106 with one change: the `switch (edge)` is replaced by two statements in a row, `if (edge == 1) { arm of edge 1 }` and `if (edge == 0) { arm of edge 0 }`. It is compiled to decide the mechanism and is not expected to match. The second test is known on both ways in (the range of `edge` is 0 to 1), so it should be threaded away and leave no code.

Predicted (`python build/r71/cand.py 3`, row `S 126.7 two10 goto joined`, in units where form 106 has the edge loop body at 176 and each arm at 88):

- The arm of edge 1 gets 28 percent of the body of the edge loop (45 of 160). The join behind it gets 72 percent of the body plus 72 percent of the arm, and the profile pass gives the arm of edge 0 half of that (74), although every pass of edge 0 reaches it (115). Threading leaves the block at 74.
- No code for the second test: one `cmp` with 1 per entry of the edge loop body, as in form 106.
- The sums: `this` 37 to 34 holds, `m_infos` 28 to 19 holds, count 7 to 7 holds, `second.Y` 7 to 10 fails, normal 10 to 8 holds, width 5 to 6 fails. The address of `second` (used in the arm of edge 0, the heavier arm) is ahead of the address of `third` in the slot order, the reverse of retail (52 `third`, 56 `second`).
- More differing bytes than form 106 (1061).

### Form 113 (attempt 113)

Form 113: 1,884 bytes, 1,021 different, 553 of 835 lines equal (`build/r41/r113.cpp`). The prediction for the frequencies held to the unit: in the final tree dump the body of the edge loop has 160, the arm of edge 1 has 45 and the arm of edge 0 has 74, the block in front of the edge loop 15, the triangle block 36. The second test left no code. So the lead holds in this function: a test that is known on every way in at a join is threaded away, and the block behind it keeps the share that the profile pass gave it. The model of `build/r71` predicts it.

### Prediction for form 114 (written before the compile)

With the mechanism confirmed, `build/r71/menu.py` was run over joins at the triangle level. One combination meets five of the six sums on form 100 (nested last tests) and leaves only the width:

- the facing test through an inline function that returns an `int` constant (1 for the back, 0 for the front) and `if (... == 1) continue;` behind it. The comparison of an `int` with a constant other than 0 gets "opcode values nonequal": 28 percent for the `continue`, where the float comparison itself has no estimate (50 percent);
- the body and velocity test through an inline function that returns 1 unless the body exists and moves along the normal, and `if (... != 1) continue;` behind it: 72 percent for the `continue`, 28 percent pass, in place of 57.5.

Both tests are known on every way into their join, so they should leave no code. Form 114 is form 100 with these two changes together (each alone makes the sums worse: the facing test alone gives the triangle block 23.6, the velocity test alone 69.7; they are one fact about the triangle level). Both functions are inferred and marked.

Predicted (form 100's units; form 100 has E 9.75, T 33.9, block of the body test 17.0): E 9.75 unchanged, the triangle block 48.4, the block of the body test 34.8, the velocity block 29.6, the latch of the triangle loop 67.2. Sums: `this` 40 to 40 holds, `m_infos` 28 to 28, count 8 to 8 (fails in form 100), `second.Y` 10 to 10 (fails in form 100: `second.Y` should get r9 and `third.Y` slot 28), normal 14 to 10, width 5 to 6 fails. Fewer differing bytes than form 100 (618) if the model is right; the width (r4 and the code from 0x4ae on) stays wrong.

### Form 114 (attempt 114) and the prediction for form 115

Form 114: 1,872 bytes, 1,384 different (`build/r41/r114.cpp`). The prediction failed for a reason the model did not hold: with one test behind a join in front of the `for`, the head of the edge loop has one entry edge, GCC knows the count at the profile pass (round 61) and the body of the edge loop is twice its entry. The triangle block came to 443 where the body of the edge loop has 176. The two tests themselves were threaded away and left no code of their own; the function is 12 bytes shorter because the edge loop changed.

Rule: no join may stand between the body test and the edge loop. The null edge and the edge of the velocity test must both enter the loop head.

Form 115 is form 106 (joined last tests) with two changes that keep the two entry edges:

- the facing test as `if (cliffSide(normal, offset) < 0) continue;`, where the inferred inline function returns -1 behind the face and 1 in front of it. A comparison of an `int` with 0 by `<` gets "opcode values positive": 27 percent for the `continue`;
- the velocity test inside `if (m_body)` as `if (cliffDrift(normal, velocity) > 0) continue;`, the function returning 1 or 0: 73 percent for the `continue`. The join is inside the arm of `m_body`, so the loop head keeps both entry edges.

Predicted (`build/r71/menu.py`, row `joined tri 0.28 w0 0.27 face .27 vel .73`; form 106 has T 39.0, the block of the body test 19.5, the velocity block 16.6, the latch of the triangle loop 54.2): the edge loop unchanged (E 11.2, body 176, arms 88), T 40.5, the block of the body test 29.5, the velocity block 25.1, the latch 56.2. Sums: `this` 40 to 40 holds, `m_infos` 28 to 28, `second.Y` 10 to 10 holds (it fails in form 106: `second.Y` should now be in r9 and `third.Y` in slot 28), normal 13 to 10, count 7 to 8 fails (slots of the count pseudo and its neighbour exchanged), width 5 to 6 fails. The block of the body test is at the edge of its unit (29.5); if the dump has 29, `this` fails by one. No more code than form 106 (1,884 bytes).

### Form 115 (attempt 115)

Form 115: 1,884 bytes, 1,104 different, 581 of 835 lines equal (`-form115.patch`, dumps `build/r41/r115`). No extra code; both tests of the sign were threaded away.

What held: the edge loop is unchanged with its two entry edges (body 176, arms 88, the block in front 28), the triangle block has 40 (39 in form 106), the velocity block 25, and `second.Y` is in r9 (0x144 `mov r9, r0`, as retail's 0x13e) for the first time without a steering statement.

What failed: the block of the body test has 20, not 29.5. Traced through the dumps: it has 30 up to `mergephi2`; in `vrp1` the threader copies the join for the way of the pass (the copy gets the frequency of that way, 50 percent of the triangle block, the float comparison's share), and the block of the body test, whose only predecessor is now that copy, is merged into it and takes the copy's frequency. So `this` fails by one (38 to 39), the count and the width fail as predicted, and three failing sums cost more bytes than the two of form 106.

### What round 71 calculated

(1) Second tests per condition, from retail's listing:

- `edge`: retail has the statements of each arm in front of its neighbour test and nothing that depends on `edge` behind the join of the arms. A second `switch` splits 50 to 50 and changes nothing. Two statements in a row (form 113) change the arms, but every spelling makes the arms unequal or changes the body: `if (edge == 1)` first gives 45 and 74, `if (edge)` first 86 and 74, `if (edge > 0)` first 73 percent. `build/r71/cand.py` and `cand2.py` (462 rows with all scans and last tests): two rows meet the six sums (`edge == 1` first, form 109's scan, the creation behind a flag), and both have the arm of edge 0 heavier, which puts the address of `second` in front of the address of `third` in the slots. Retail has `third` at 52 and `second` at 56 and their pseudos in that order, so the arm of edge 1 is at least as heavy as the arm of edge 0. This condition is new; the six sums do not contain it.
- the result of the scan: a flag tested behind the scan gives the quarter turn half of the scan entry (already in the enumerations of round 68); joining the creation flag with it breaks `this` or the copy of `m_infos` by one unit.
- the body pointer: inside the edge loop a second test stands in the loop and is not threaded; in front of the loop it gives the head one entry edge (form 114).
- the corner search: retail falls into the corner code when no corner matches; a second test of the search result would leave code.
- Retail has no duplicated blocks other than the two copies of the comparison of `edge` with 1 (0x31c, 0x404) that the block reordering makes.

(2) Model. `build/r71/cand.py check` reproduces forms 100, 106 and 109 (the sums with integer block frequencies; units are the integer frequency divided by 10, at least 1). Corrections: the width needs the quarter turn at 68 or more as an integer (67.5), not 68.5; the block in front of the edge loop is the body minus the latch flow that stays in the loop (27.6 in form 106), the formula does not hold for form 112. `build/r71/menu.py` sets every decision of the triangle level, the width and the length test to each value GCC can give and keeps form 106's scan and edge loop: 80,000 rows, 6 hold, all with the facing test passing 71 to 73 percent, the velocity test leaving with 73, the triangle test at 50 and the width at 50. `grid.py` gives the regions. `calls.py`: with the empty late call it takes four calls.

(3) Names were not reached: no candidate passed the sums and the block order together.

### Findings of round 71

1. A second test of a known condition at a join is threaded away without code, and the blocks behind keep the profile pass's share, as long as the block behind the test has another predecessor or is reached through a forwarder (form 113: 45 and 74 as calculated).
2. Where the block behind the threaded test has no other predecessor, it is merged into the threader's copy of the join and takes the frequency of the way in, so the estimate of the second test is lost for that block and survives only further down (form 115: 20 in place of 29.5, the velocity block keeps 25). A model of such joins must give the first block behind the join the frequency of the way in.
3. A join between the body test and the `for` gives the head of the edge loop one entry edge and a known count (form 114), as a statement there does (round 61).
4. An `int` returned by an inline function and compared with 0 or with a constant gets the integer estimates (27, 73, 28, 72) where the float comparison in the function has 50. It moves the triangle block without code: 40 in form 115, which is what `second.Y` needs.
5. All six sums of form 106 are ties or one unit off; every sum has to be calculated with integer frequencies.

### State at the end of round 71 and next visit

Not matched, 115 attempts in total (3 in this round: 113, 114, 115). Best by bytes is still form 100 (618). The unit's source is unchanged.

After form 115 three sums are open on the base of form 106 with the sign functions: `this` (38 to 39), count (7 to 8) and width (5 to 6).

- `this` needs the block of the body test at 29.5 or more with the triangle block at 40 to 49. By finding 2 that block has the share of the way in, so the first comparison on that way must pass with 60 percent or more; a float comparison cannot. Open: a spelling in which the block of the body test keeps a second predecessor (then it keeps 73 percent of the triangle block), for example a body test that is also reached from the corner search.
- The count needs the latch of the triangle loop at 59.5 or more: the triangle test at 50 percent (a bool function with two returns), not compiled.
- The width needs 50 to 50 or the quarter turn at 67.5 or more. A join does not help (finding 2: the arms merge with the copies and get 27 and 73 again).
- Do not repeat: two `if` statements for the arms in any order (form 113 and `cand2.py`), a function for the whole body test in front of the `for` (form 114), the sign functions as they are (form 115).

## Round 72 (r72-w1): the empty late call decided by calculation and compile

Scripts of this round are in `build/r72` (not committed): `calls2.py` (the corrected `build/r71/calls.py`, output `calls2.out`), `order.py` (the frequencies and probabilities of a call set put on the RTL graph of form 106 or, with `BASE=r100`, form 100, and replayed with `build/r41/bbro_zero.py`).

### (1) `build/r71/calls.py` run again and corrected

Run unchanged it prints six rows that hold, the smallest with four calls: joined last tests, a call in front of the `continue` of the facing test, in an `else` arm of the body test, behind the velocity test (pass arm) and in an arm of the width. That row is the "four calls" of round 71. It does not survive the corrections:

- **Block order.** The row has the velocity test passing at 29 percent. `python build/r72/order.py pface=0.29 pb=0.067 pvel=0.71 w0=0.131` (the row's frequencies on form 106's graph; the base order is reproduced) puts the latch of the triangle loop and the return directly behind the velocity block (`... 9, 11, 48, 49, 10, 13 ...`), as round 66 found for single changes. The choice in the velocity block is local (the more probable successor, the latch is in no earlier trace), so every set with a call in the pass arm of the facing test or of the velocity test fails. Left for those two tests: plain (50) or a call in front of the `continue` (pass 71).
- **Missing places.** `calls.py` had no call at the neighbour tests. A call in front of the `continue` of a neighbour test combines "not equal" 28 with the call's 29: the `continue` has 13.7 percent, the pass 86.3 (round 69 asked for a mean pass of 0.76 or more). `calls2.py` has both arms separately (`menu.build` with a pair of pass shares), all five natural scans, joined and nested last tests, and the places: no triangle, back face, behind the facing test, `else` arm of the body test, first in the body arm, moving away, behind the velocity test, each neighbour test, each arm of the width, behind the length test, in front of a reject of the length test.
- **Conditions added:** the block order as above; the block in front of the edge loop at 10 or more (PRE); `second.Y` also holds with the triangle block below 29.5 (round 65, condition 2; `python build/r64/psim.py r100 8=29 5=29 4=40 48=40 6=77 7=73 9=15 11=12 10=12 13=147 14=73 16=73 46=136 47=136 28=9 29=56 w=159,155` pushes r155 in front of r159); for the nested form the last two blocks need the creation below form 100's 1.46 (round 65, condition 5). The arms of the `switch` are equal in every row, so slots 52 and 56 stay as in form 106. No statement or join stands between the body test and the `for` in any place of the list (a call in an `else` arm keeps the two entry edges, form 102).
- A call in the found branch of the scan, in the creation block or in the block that stores the body stands behind a loop exit test (first match) and changes no frequency.

Result (`python build/r72/calls2.py 1 8`, 12,960 rows): **no set of calls meets everything with the scan of form 106 (S 126.7), joined or nested, with up to eight calls.** Sets that hold in the model exist only with other scans:

| scan | last tests | calls |
|---|---|---|
| plain `for` loops, flag and `break` (S 121.1) | joined | 4: first in the body arm, both neighbour tests, arm of 200 |
| form 109's (S 136.0) | joined | 3: back face, `else` arm, neighbour test of arm 1 |
| form 109's | nested | 4: `else` arm, both neighbour tests, behind the length test |
| `do`, flag and `break`, `&& !found` in the outer head (S 132.6) | nested | 5: `else` arm, both neighbour tests, arm of the width, behind the length test |

The joined rows have form 106's names (one too many in front; round 65 showed that an empty call does not move them) and the rows on form 109's scan have that form's names and frame, so none of them can match as it stands.

Nearest with the scan of form 106, where the names are known to be right (nested, form 100): **three calls, each the first statement of a guarded block: in front of the `continue` of the neighbour test in both arms, and in the arm of 200.** Model: body of the edge loop 146.8, arms 73.4, 63 behind each neighbour test, edge loop entry 8.4, block in front of the edge loop 11.5, triangle block 29.1, body test 14.6, velocity block 12.4, latch of the triangle loop 40.5, 64.9 at the quarter turn, arms of the width 56 and 8.5, 32.4 behind the length test, creation 1.46. Sums: `this` 36 to 31, `m_infos` 28 to 26, count 6 to 6, `second.Y` through the triangle block at 2 units, normal 8 to 8, width 6. Only the last two blocks fail (creation as form 100).

### (2) Names

The calls stand in front of the profile pass and are gone at `045i.inline`; forms 101 and 102 kept the names of form 100 to the number with one and two calls. Expected for three calls: PRE's names unchanged (`first.Y` high PHI, `first.X` low PHI with `firstY`). Read from the dumps of the compile.

### Prediction for form 116 (written before the compile)

Form 116 is form 100 with three empty late calls, all inferred: `trace(PhysicTrace<int>::event);` as the first statement of the block in front of `continue` in the neighbour test of `default:` and of `case 1:`, and the width as `float width; if (m_infoCount > 1) width = 300.0f; else { trace(PhysicTrace<int>::event); width = 200.0f; }` (as form 102).
Profile: both neighbour tests 13.7 percent to the `continue` (DS of 28, 29 and the neutral `continue`); edge loop body 147, arms 73, 63 and 63 behind the tests, scan entry 127, edge loop entry 8, triangle block 29, body test 15, velocity 12, latch of the triangle loop 40 or 41, head 45, search loop 77 and 73, 65 at the quarter turn, arms of the width 56 and 8 or 9, 32 behind the length test, creation 1. The block in front of the edge loop 11 or 12 at PRE, so PRE still makes the PHIs of `first` (limit 10; this is the main risk).
Code: 1,884 bytes; `second.Y` in r9 and `third.Y` in slot 28; slots 112 and 116 as retail; `width` in r4 in the edge loop; names as form 100; the last two blocks in form 100's order (wrong). Far fewer different bytes than form 100 (618).

### Form 116 (attempt 116)

Form 116: 1,884 bytes, 979 different, 716 of 835 lines equal (786 of the same shape; dumps `build/r41/r116`, source `build/r41/r116.cpp`).

- Profile and RTL frequencies as predicted to the number: edge loop body 147, arms 73 and 73, 63 and 63 behind the neighbour tests (13.71 percent to the `continue`), block in front of the edge loop 12, triangle block 29, body test 15, velocity 12, latch 40, search loop 77 and 74, 65, arms of the width 56 and 9, 32, creation 1. So a call in front of the `continue` of a neighbour test combines to 13.7 percent, and `build/r72/order.py` and the model hold for unequal estimates in the arms.
- PRE makes the PHIs of `first` with the block in front of the edge loop at 12, and the names are those of form 100 and 102 (`first.Y` 520 and 518, `first.X` 516 and 5, `first.Z` 9 and 184). Three more empty calls do not move the names.
- Right as predicted: `width` in r4 and the code from 0x412 to 0x4b2, slots 112 and 116, slot 48, slot 44, `second.Y` in r9 (0x13e).
- Wrong, and not predicted: **`second.Z` is spilled (slot 24) and `third.Y` has r6**; retail keeps all of `second` in registers and spills `third.Y` (slot 28). With the triangle block at 2 units the components of `second` cost 64 and `second.Z` (r158) is pushed at priority 1 with 28 conflicts left, long before `third.Y` (r155). Round 65's clause "or the triangle block below 30" was read from a replay that watched r155 and r159 only. It is wrong: **the triangle block must count 3 or more**, and r155 must be pushed in front of r158, r159 and r160.
- The last two blocks are in form 100's order, as predicted. The rest of the different bytes are the two-byte shift from 0x148 on and the reload registers that follow from the spill.

`build/r72/calls3.py` replaces the `second.Y` clause by the replay itself (`ira1.py` on form 100's dump with the row's block frequencies; it reproduces forms 100, 101, 102 and 116: r159 early, right, r159 early, r158 early). With it, nested, 864 rows per scan (`SCAN=n python build/r72/calls3.py 0`):

| scan | sets that meet everything |
|---|---|
| form 106's (126.7), plain `for` loops (121.1), `for` with the flag in both conditions (130.0) | none |
| `do`, flag and `break`, `&& !found` in the outer head (132.6) | 5 calls: `else` arm of the body test, both neighbour tests, arm of 200, behind the length test (6 with "no triangle") |
| form 109's (136.0) | 4 calls: `else` arm of the body test, both neighbour tests, behind the length test |

On form 106's scan the same five calls miss by one number: triangle block 29.07 where 29.5 is needed (normal 6 to 8).

### Prediction for form 117 (written before the compile)

Form 117 is form 100 with the scan of 132.6 and the five calls. Scan: `bool found = false;` in front of the loop over the records, `for (int i = 0; i < m_infoCount && !found; ++i)`, the `do ... while (++b < 12)` with `found = true; break;` and the label `nextBody` unchanged, no test and no label inside the loop over `i`, `if (found) goto nextEdge;` behind it. Calls, all inferred, each the first statement of a guarded block: `else { trace }` of the body test (form 102), in front of the `continue` of both neighbour tests (form 116), in the arm of 200 (form 102), behind the length test in front of `PhysicInfo& info` (form 101). Form 109's scan was not taken although its set has four calls: its names were five places off on form 106.
Profile (model): scan entry 133, loop over `i` entered with 127, 66 behind the scan (flag test 50), arms of the width 58 and 9, 19 behind the length test, creation 1 (0.87), edge loop body 154, arms 77, 66 behind each neighbour test, edge loop entry 8, block in front of the edge loop 11, triangle block 30 (30.4; 29.5 is the limit), body test 15, velocity 14, latch 42.
Code if the names hold: `second` in sl, r9, r6 and `third.Y` in slot 28 (replay: r154, r155, r156, r158, r159, r160 pushed in this order, as form 115), slots 112 and 116 (count 6 to 5), slot 48 (38 to 34), slot 44 (26 to 26, a tie), normal (8 to 8, a tie), `width` in r4, the last two blocks in retail's order (creation below 1.3). Then few bytes differ.
Names: not calculable. `found` now has a PHI at the head of the loop over `i` and one at its exit; if `dce1` releases them on top of the stack, both PHIs of `first` go high (the fault of forms 91, 95 and 97) and the registers of the triangle loop are wrong; one name more consumed in front gives `first.Y` 519 and 517 and `first.X` 5 and 8, which still fits. Read from the dumps (`nm.py`, `rel.py`).

### Form 117 (attempt 117)

Form 117: 1,892 bytes (retail 1,884), 1,398 different, 365 of 835 lines equal (source `build/r41/r117.cpp`, body `build/r72/body117.txt`; dumps deleted).

- The scan is not the one of the model. With `bool found` declared in front of the loop over the records and `&& !found` in its head, the flag is not threaded away: the final tree keeps `found = 0;`, `found = 1;`, `if (found == 0)` and `if (found != 0)`, the scan has three blocks more, the frame is 4 bytes larger and the function 8 bytes longer. Retail has no code for the flag (0x39e to 0x47a). Round 68's row "`do`, flag and `break`, `&& !found` in the outer condition, 132.6" was calculated only; compiled, the scan entry is 136 and the block behind the scan 68.
- The other frequencies came as the model has them for S 136: edge loop body 158, arms 79, 68 behind each neighbour test, triangle block 31, body test 16, block in front of the edge loop 15, 20 behind the length test, latch 43.
- Names: `first.Y` 526 and 524, `first.X` 522 and 520, `first.Z` 10 and 11. Both PHIs high, the fault of forms 91, 95 and 97: the flag's PHIs are released on top.

So the only scan besides form 109's for which a set of calls meets the model is excluded by its own code, and form 109's scan (an `int` flag in a one-block head) has names five places off and a frame of its own (round 68). No further form was compiled: no row of the enumeration is left that the dumps justify.

### State at the end of round 72

| form | change | bytes | different | lines equal of 835 | kept |
| --- | --- | --- | --- | --- | --- |
| 116 | form 100 with three empty late calls: in front of the `continue` of both neighbour tests, in the arm of 200 | 1,884 | 979 | 716 | `-form116.patch`, `build/r41/r116.cpp` |
| 117 | form 100 with `bool found` in front of the loop over the records, `&& !found` in its head, and five empty late calls (`else` arm of the body test, both neighbour tests, arm of 200, behind the length test) | 1,892 | 1,398 | 365 | `build/r41/r117.cpp`, `build/r72/body117.txt` |

Form 100 stays the best by bytes (618) and form 106 the base for the frequencies. The unit source and the configuration were not changed; no linked run of the unit, because no form matched, and no removal tests. Attempts: 2 in this visit (116 and 117; 4 of the 6 allowed were not used), 117 in total. Dumps deleted: `build/r41/r115`, `build/r41/r116`, `build/r41/r117`; `build/r41/r100` and `build/r41/r106` are kept.

Inferred in forms 116 and 117, all marked in the sources: every `trace(PhysicTrace<int>::event);`, the width written as `if`/`else`, the scan of form 117, on top of form 100's inferred statements (`firstY`, `cornerPosition`, `bodyVelocity`, the temporary `x`, the scan with its two labels).

Settled in this round:

1. **The "four calls" of round 71 do not hold.** The row needs the velocity test passing at 29 percent, and the block order pass then puts the latch of the triangle loop behind the velocity block (replayed on form 106's graph with all of the row's frequencies). With the corrections (block order, PRE, neighbour tests as places, the push replay, the last two blocks) **no set of empty calls, with up to eight calls, meets everything on the scan of form 106, joined or nested.**
2. **A call in front of the `continue` of a neighbour test gives 13.7 percent** (28 and 29 combined), a pass of 86.3; both arms together bring the body of the edge loop to 147 and the arms to 73 (form 116). This is the first natural lever on the arms; it was missing in every enumeration before.
3. **The triangle block must count 3 units or more.** At 2 units `second.Z` is spilled in place of `third.Y` (form 116). Round 65's clause "or the triangle block below 30" is withdrawn. The full condition is the push order of loop 1: r155 in front of r158, r159 and r160; `build/r72/calls3.py` replays it per row and reproduces forms 100, 101, 102 and 116.
4. Three to five more empty calls do not move PRE's names (forms 116 and 117 against 100 and 102), so a call cannot give form 106 the one name fewer it needs, and cannot replace `firstY`.
5. PRE makes the PHIs of `first` with the block in front of the edge loop at 12 (form 116).
6. `bool found` tested in the head of the loop over the records leaves code for the flag (form 117).

Next visit:

- Do not repeat: any set of empty calls on form 100 or form 106 (enumerated completely; the nearest, five calls on form 100's scan, has the triangle block at 29.07 where 29.5 is needed), `&& !found` in the outer head (117), three calls with the triangle block below 29.5 (116).
- What form 116 has right without a steering static (`width` in r4, slots 112, 116, 48 and 44, `second.Y` in r9) it has through arms of 73. The numbers that would complete it on form 100: arms of 70 to 79 with the triangle block at 29.5 to 39.4, the block in front of the edge loop at 10 to 19, 19.5 or less behind the length test, and the creation below 1.3. With S 126.7 that is a mean pass of the neighbour tests of 0.80 to 0.90 together with an edge loop entry of 7.9 or more at a share of 0.267, or a scan entered with 131.5 to 136 that leaves no code for its flag and keeps form 100's three names of `found`.
- Tools: `python build/r72/calls2.py 1 8` (all scans, both forms of the last tests), `SCAN=n python build/r72/calls3.py 1` (nested, with the push replay), `python build/r72/one.py scan=n key=value ...` (one row: sums, block order, pushes), `BASE=r100 python build/r72/order.py key=value ...` (block order).

## Round 73 (r73-w1): bools that reach their test through a PHI, as places in the enumeration

Lead of the coordinator: West Coast Hustle's matched source writes two conditions through a bool with `if`/`else` (the velocity test, the comparison of the scan). Scripts of this round are in `build/r73` (not committed): `calls4.py` (the enumeration of `build/r72/calls3.py` with the new places and the join rules, output `calls4.out`).

### (1) Which of these forms the earlier enumerations held

| Form | Where it was | Result |
|---|---|---|
| scan: comparison through a bool in one expression (`a && b` with the call of `GetXForm()`) | every form since 91; `eq='bool'` in `build/r68/scans.py` and `build/r70/scans3.py` | the profile pass has `retval = PHI`, one test of it, loop exit 3 percent (first match): this is form 100's scan |
| scan: an inline bool function with two returns, or an `operator==` | `eq='ret2'` in `scans.py`, noted as "same as bool" | the same graph at the profile pass (comparison x, comparison y, PHI, one test); the test is a loop exit, so the missing estimate of the PHI changes nothing |
| scan: `bool same = ...; if (same) goto nextEdge;` out of the inner loop (West Coast Hustle) | `found='goto'`; form 93 | S 331; refuted by a compile |
| velocity test with a flag inside `if (m_body)` | not enumerated | calculated now: the inner comparison is a float comparison (50), the test of the PHI has "continue" only (50), and the block behind it (the block in front of the edge loop) has a second way in (no body), so it keeps the profile pass's frequency. No frequency moves, with or without a call in an arm of the `if`/`else` that sets the flag (the arms are empty after threading). Only the names can move |
| velocity test in one condition with `m_body` | round 61 (flag `movesAway`), form 114 | one way into the `for`: the count is known. Excluded |
| a bool PHI at the neighbour tests | form 110 (`model.py` `nb='bool'`) | 50 percent, H 253, wrong side; with a call in front of the `continue` 71 percent: not enumerated |
| a bool PHI at the triangle test | `menu.py` had the value 0.5 for `ptri` without the join rule; rounds 68, 71 and 72 never combined it with calls | **missing** |
| the scan result tested again behind the loop over the records | round 66 (3) calculated it without the calls at the neighbour tests; `menu.py` (`post='flag'`) without the join rule; `calls2.py` and `calls3.py` had `post='goto'` only | **missing** |

### (2) `build/r73/calls4.py`

Places added to `calls3.py` (nested last tests, form 100's RTL graph, push replay of loop 1, block order replay):

- a bool PHI at the triangle test and at each neighbour test: 50 percent at the profile pass, 29 for the `continue` with an empty call in front of it. Join rule (FINDINGS69, FINDINGS71): the first block behind the threaded test takes the frequency of its way in (0.72 of the block of the comparison); everything further down keeps the profile pass's frequency; the comparison has 28:72 at the block order pass; the flow of arm 1 that is threaded out of the edge loop is 0.28 of the arm (form 110: block in front of the edge loop 39).
- the scan result tested again behind the loop over the records: `i78` (`if (i < m_infoCount) continue;`, form 78: first block 0.512 S, the blocks behind it 0.5 S) and `f74` (`found` declared in front, form 74: first block 0.4665 S, the rest 0.5 S). The RTL graph is form 100's (the test leaves no code).
- no place between the body test and the `for`. A flag inside `if (m_body)` is no place (no frequency moves).
- Scans: the two that leave no code for the flag and whose names are near form 100's: plain `for` loops with flag and `break` (S 121.1) and form 100's (126.7).
- The limit for the last two blocks is written as creation x 0.3507 < 0.5 (the block that stores the body rounds to 0): creation below 1.4257. Form 100 has 1.460.

The model reproduces forms 100 (count, width, `second`, last two blocks), 116 (`second`, last two blocks) and the five calls of round 72 (normal, `second`).

`python build/r73/calls4.py 1 5` (31,584 rows, zero to five calls): 20 rows meet everything (sums, slots 52/56 through equal arms, push order, block order, last two blocks, PRE's limit). **Every one has the bool PHI at the triangle test**: the latch of the triangle loop is then twice the triangle block (60 to 65), and `count` wins slot 112 (8 to 7). The rows, fewest calls first:

| scan | calls | bool PHIs | E | T | latch | creation | block in front of the edge loop |
|---|---|---|---|---|---|---|---|
| plain `for`, flag, `break` (121.1) | 2: one neighbour test, arm of 200 | triangle | 8.59 | 29.86 | 59.7 | 1.376 | 22.8 (call in arm 0) or 11.9 (arm 1) |
| the same | 3: + `else` arm of the body test | triangle | 8.59 | 32.18 | 64.4 | 1.376 | 22.8 or 11.9 |
| the same | 4: `else` arm, both neighbour tests, arm of 200 | triangle | 7.99 | 29.94 | 59.9 | 1.376 | 11.0 |
| form 100's (126.7), result tested again (`i78` or `f74`) | 4: `else` arm, both neighbour tests, arm of 200 | triangle | 8.34 | 31.27 | 62.5 | 1.425 | 11.5 |
| the 121.1 rows again with `i78`, or with the other neighbour test through a bool PHI and a call | 2 to 4 | 2 or 3 | 8.57 to 8.63 | 29.8 to 32.3 | | 1.362 | |

What moves which number:

- **The latch of the triangle loop** (slots 112/116): only the triangle test. 28 percent (not equal) gives latch = T / 0.72; a bool PHI gives 2 T. `count` needs the latch at 49.5 or more while T counts 3.
- **The scan entry's share at the loop over the records**: nothing new; the test again behind the loop moves only the blocks behind the first one (0.5 S in place of 0.512 S), which is what brings the creation from 1.460 to 1.425, below the limit.
- **The entry of the edge loop**: E = 0.0471 H + creation; H through the calls at the neighbour tests (0.863) and the bool PHI with a call (0.71); nothing else.
- **The share of the body block**: the call in the `else` arm (0.267) as before; a flag does not move it.
- **The creation**: 0.045 of the block behind the length test; 1.460 (form 100's scan), 1.425 (tested again), 1.376 (plain `for` scan), 0.85 (call behind the length test, then T falls below 29.5).

Form 100's scan with the bool PHI at the triangle test and the four calls but without the second test of the scan result fails the last two blocks only (creation 1.460).

### (3) Names (calculated as far as possible)

PRE takes its names from the stack that `dce1` leaves (form 100, from the place of the corner values: 521, 519 for `first.Y`, 517, 5 for `first.X`, then 8, 185, 188, 240, 459, 458). 5 and 8 are the scan's PHIs (`found`, the comparison's `retval`), released early by `dce1`; the names behind them come from blocks in front of the scan. A PHI of a bool at the triangle test stands in the first block of the triangle loop; if `dce1` releases dead PHIs in block order it lands deeper than 5 and nothing moves, if `vrp1` makes a copy with a new PHI it lands among the high names and both PHIs of `first` go high (form 110: three names more for two bools in the arms). Not decidable without a compile. With the order X, Y (no `firstY`) the place must be five or six names later, or one low name must land between the two pairs.

### Prediction for form 118 (written before the compile)

Form 118 is form 116 (three calls) with two changes: the triangle test through the inferred `static inline bool isCliffTriangle(unsigned short)` with two returns (`if (!isCliffTriangle(triangle)) continue;`), and the empty call in the `else` arm of the body test (form 102; known not to move names). It is the row of the model in which only the last two blocks fail; it decides whether the lever exists and where the PHI's name lands.
Profile: the comparison 28:72 into a block with `retval = PHI`, its test with "continue 50%" only; blocks of the triangle test 63, triangle block 31 (31.4), latch of the triangle loop 63, head 69, function entry 10 (form 100: 8), search loop 83 and 79, body test 16, velocity 15, edge loop entry 8, body 147, arms 73, 63 and 63, scan 127, 65, arms of the width 56 and 9, 32, creation 1. RTL: the block in front of the corner search 45 (0.72 of 63), block in front of the edge loop 12.
Code: slots 112 and 116 as retail (8 to 7), slot 48 (37 to 34), slot 44 (28 to 26), `second.Y` in r9 and `third.Y` in slot 28 (replay: r155 pushed in front of r158, r159, r160), `width` in r4, block order as form 100; the last two blocks in form 100's order (wrong). If the names hold, about 50 bytes differ (form 86 had 54 with the same single fault). Risks: the names (above); the entry block at 10 is no longer optimised for size.

### Form 118 (attempt 118): 1,884 bytes, 1,141 different, 619 of 835 lines equal

The profile is the predicted one to the unit (comparison 63 with 28:72, block behind it 45, join 63, triangle block 31, body test 16, velocity 15, edge loop body 147, arms 73, scan 127 and 65, arm of 200 at 8, 32, creation 1, latch 63, head 69, entry 10). The test leaves no code. IRA: `count` r202 has 8 against `width` r215 7 (slots 112/116 as retail), `this` 37 against 34.

Two things fail, and both come from the bool PHI itself:

1. **Names.** `vrp1` threads the test; the duplicate keeps a one-argument PHI (`D.27474_432 = PHI <1(7)>`) that `dce1` releases on top of the free list. PRE then gives `first.Y` 526/524 (PHI high, right) and `first.X` 522/520 (PHI high, **wrong**; retail needs it low). One name too many in front; `third.Y` no longer is the spilled value, `edge` and the two positions are, and most of the body differs.
2. **Slot 76** (found afterwards with `build/r73/slots73.py`, which rebuilds every "Slot n" sum of the IRA dump from the asmcons RTL and the bbro frequencies; all 26 sums of form 100 agree). `m_shapeCount`'s copy r142 and the loop count r201 have their references in the latch of the triangle loop (r142: blocks 3, 4 and twice the latch; r201: block 3 and three times the latch). Retail's order from sp+72 is r211, r591, r142, r201, r224, so r591 (blocks 10, 14, 16: block in front of the edge loop and the two neighbour tests) must stay above r142. With the latch at 63, r142 has 19 against r591's 15: slots 76 to 88 would be wrong even with the names right. **A latch of twice the triangle block is out.** `count` in slot 112 needs the latch at 50 or more; r142 below r591 needs 1 + u(head) + 2 u(latch) < u(block in front of the edge loop) + u(test 0) + u(test 1).

`calls4.py` now checks the whole slot order (the sets of retail's 26 slots, sums from form 100's reference counts by block), not only the six sums of earlier rounds. With that, `python build/r73/calls4.py 1 5` has **no row that meets everything** (31,584 rows; output `build/r73/calls4b.out`, not kept). One fault left:

| row | fault |
|---|---|
| form 100's scan tested again (`i78`), calls in the `else` arm of the body test and the arm of 200 (form 102 + `i78`; latch 50.6, T 36.4, H 176, creation 1.425) | push order (`second.Y`) |
| plain `for` scan (121.1), calls: `else` arm, neighbour 1, arm of 200 (latch 44.7, T 32.2, creation 1.376) | slot 112 (`count` 6 to 7) |
| the same with a call behind the length test (creation 0.80, T 30.0) | `m_infos` against the address (24 to 25) |
| form 100's scan tested again, calls: `else` arm, both neighbours, arm of 200 (latch 43.4) | slot 112 |

### The whole space again with the complete slot order

- `build/r73/sweep.py` (the same checks over a grid of free probabilities, 57,600 points): places where everything holds exist, all with the call behind the length test (creation 0.79 to 0.85) and the triangle block at 29.5 to 31.7. On form 100's scan with the five calls of round 72 (`else` arm of the body test, both neighbour tests, arm of 200, behind the length test; T 29.10) one number is missing: T at 29.5. It is reached with the `else` arm of the body test at 5.3 percent or less (pointer and call give 6.7), or with the edge loop body at 148.8 to 158.4 (146.8 with both neighbour calls, 160.1 with one: the two pass shares must add up to 1.60 to 1.70, and 0.72 + 0.863 and 0.863 + 0.863 lie on either side). No statement gives either.
- A new place, the call behind the velocity test inside the body arm (71 percent for the `continue`), is in `calls4.py` now: 44,928 rows with up to five calls, none holds; six and seven calls without bool forms (3,120 rows): none.
- `build/r73/allscans.py`: all 3,110 scan spellings of `scans3.py` through the complete checks. Rows hold only for scans that are already excluded by their code: the comparison without a call in the condition (S 114.4 to 117.8, three calls; excluded since round 62 by the block order of the two comparisons, 0x3f6), a fourth exit as a second test of the flag (132.5; the flag is a constant there and the test is gone before the profile pass), form 117's scan (132.6, the flag leaves code) and form 109's (136.0, its own frame). On the two scans that leave no code (121.1 and 126.7) no row holds.

So with the whole slot order in the check **no set of empty calls, bool forms and scans that the dumps allow meets retail's frequencies**. The numbers that would: T 29.5 to 31.7, latch 40 to 49, edge loop body 147 to 158, creation below 1.43 (0.79 to 0.89 in every place found), block in front of the edge loop 10.9 to 16.7.

### Prediction for form 119 (written before the compile)

A names question that is open since round 62 (the note of that round: "not tried: `normal` as in West Coast Hustle, which declares it in front"). Form 119 is form 100 with one change: `vector3df normal;` declared in front of the triangle loop behind `first, second, third, direction` and assigned in the loop (`normal = edge2.crossProduct(edge1).normalize();`), as West Coast Hustle's Android source has it. No promise of a match: it decides whether the declaration moves the free names in front of the corner values (form 100: `first.Y` 521/519, `first.X` 517/5 with the steering local `firstY`), and with that whether `firstY` can go (without it PRE takes X first; X then needs a low name for its PHI and Y a high one, so exactly one low name must come between the two pairs).

Predicted: profile and frequencies as form 100 (no condition changes). `normal` gets three PHIs at the head of the triangle loop whose values are dead; if they are released on top of the list the corner values move three places up (`first.Y` and `first.X` both high, about 1,100 bytes different, as form 118), if they are released early (deep) nothing moves and the form is form 100 (618). I expect the first. The frame may move as in form 96 if `normal` no longer is scalarised completely.

### Form 119 (attempt 119): 1,880 bytes, 1,184 different, 722 of 833 lines equal

The profile is form 100's, as predicted. The names did not move in relation to each other (`first.Y` 522/520, `first.X` 518/5, `first.Z` 8/185: every name of the high group is one higher, the PHI of Y high and that of X low as in form 100), so the first reading of the prediction was wrong and the second half right. What changed is elsewhere: the function is 4 bytes shorter, the frame has one slot fewer from sp+36 on (retail sp+40, ours sp+36 at 0x14), and the cross product keeps other values in registers (0xea to 0x1c8: `third.Y`'s partner r156 is spilled, the products are ordered differently). **`normal` is declared inside the loop in retail**, unlike West Coast Hustle's Android source. `firstY` cannot go through this declaration: without it PRE still takes X first and gives X the two high names.

`triangle` declared in front and the difference vector of the facing test built by hand were not compiled: West Coast Hustle's hand-built vector has 0 for Z, retail's facing test uses Z (0x252 to 0x2b0 are equal in form 100 with `lastPosition - first`), and written with all three members in the order X, Y, Z it gives the loads the same order as the inlined `operator-`; only another order would move the names, and that would be steering.

### The windows of the scan entry (`build/r73/swindow.py`)

With the scan entry S set free on form 100's graph (0.955 of S entering the loop over the records, pass share 0.512, `goto` from the loop over the records), every check holds in these places only:

| calls | S | T | edge loop body | creation |
|---|---|---|---|---|
| both neighbour tests, arm of 200 (form 116's three) | 111.5 to 115.0 | 25.6 to 26.5 | 129 to 133 | 1.28 to 1.32 |
| the same and the `else` arm of the body test | 111.5 to 114.5 | 27.6 to 28.4 | 129 to 133 | 1.28 to 1.32 |
| `else` arm, one neighbour test, arm of 200 | 115.0 | 30.6 | 145 | 1.32 |
| `else` arm, neighbour test of arm 1, arm of 200, behind the length test | 125.2 to 125.8 (123.5 to 125.8 with `found` declared in front and tested again, form 74's spelling) | 31.0 to 31.2 | 158 to 159 | 0.82 to 0.84 |
| `else` arm, both neighbour tests, behind the length test (with or without the arm of 200) | 128.5 to 135.5 | 29.5 to 31.1 | 149 to 157 | 0.86 to 0.91 |

Form 100's scan has 126.7 and the scan of plain `for` loops 121.1; both lie between the windows. The fourth row misses by 0.7 percent: at 126.7 the arms of the edge loop have 80.04, which rounds to 8 units where 7 are needed (79.5), and that one unit fails `m_infos` against the first position, slot 100 and the push order together. The inner loop is left with 13.75 percent per turn in form 100 (`do`), 13.15 as `for`; the windows ask for 12.1 to 12.5, 13.6 to 13.66 (13.4 with form 74's spelling) or 13.95 to 14.7. The only spellings inside a window are excluded by their code (the comparison without a call at 114.4, form 117's flag at 132.6, a dead second test of the flag at 132.5).

### State at the end of round 73

| form | change | bytes | different | lines equal | kept |
| --- | --- | --- | --- | --- | --- |
| 118 | form 116 with the triangle test through the inferred `static inline bool isCliffTriangle(unsigned short)` (two returns) and the empty call in the `else` arm of the body test | 1,884 | 1,141 | 619 of 835 | `build/r41/r118.cpp` |
| 119 | form 100 with `vector3df normal;` declared in front of the triangle loop and assigned in it | 1,880 | 1,184 | 722 of 833 | `build/r41/r119.cpp` |

Form 100 stays the best by bytes (618) and form 106 the base for the frequencies; no new patch, because neither form is better in bytes or in frequencies (form 118 has slots 112/116 right and slots 76 to 88 wrong). The unit source and the configuration were not changed; no linked run of the unit and no removal tests, because no form matched. Attempts: 2 in this visit (118 and 119; 4 of the 6 allowed were not used, because no row of the enumeration is left that the checks allow), 119 in total. Dumps deleted: `build/r41/r118`, `build/r41/r119`; `build/r41/r100` and `build/r41/r106` are kept.

Inferred in form 118, marked in the source: `isCliffTriangle`, every `trace(PhysicTrace<int>::event);`, on top of form 100's inferred statements. Form 119 adds none.

Settled in this round:

1. **A bool that reaches the triangle test through a PHI is not retail's.** It gives the test 50 percent and no code, and the latch of the triangle loop twice the triangle block; that wins slot 112 for `count` but puts `m_shapeCount`'s copy and the loop count (two and three references in the latch) above the values of the edge loop: slots 76 to 88 wrong (form 118, read from the IRA dump). The threading duplicate also leaves one PHI on top of `dce1`'s release list, which makes the PHI of `first.X` high.
2. **The earlier enumerations checked six sums; the whole slot order has more conditions.** `build/r73/slots73.py` rebuilds every slot sum of an IRA dump from the references by block (exact for all 26 slots of form 100); `calls4.py` checks retail's 26 slot sets in order, the two joins (`m_infos` against the first position, `width`), the push order, the block order, PRE's limit and the last two blocks. The 20 rows that met the six sums with the bool PHI all fail slot 76.
3. With that check **no row holds**: 44,928 rows with up to five calls and all bool forms on the two scans without flag code, 3,120 rows with six and seven calls, all 3,110 scan spellings with the calls. The frequencies exist (57,600 free points: 39 hold), every one with the call behind the length test.
4. The scan bools of the task (one expression, two returns, an inline `operator==`) are one graph at the profile pass, form 100's; a flag for the velocity test inside `if (m_body)` moves no frequency; the velocity test in one condition with `m_body` was excluded in round 61.
5. `normal` is declared inside the triangle loop (form 119).

Next visit:

- Do not repeat: a bool PHI at the triangle test or at a neighbour test (118, 110), `normal` in front (119), any set of empty calls on the scans of 121.1 and 126.7 (complete with the whole slot order).
- The target is the table of windows above. The nearest is 0.7 percent: four calls (`else` arm of the body test, neighbour test of arm 1, arm of 200, behind the length test) on a scan entered with 125.2 to 125.8, or 123.5 to 125.8 if `found` is declared in front of the loop over the records and tested again behind it; that row also has the last two blocks right (creation 0.83). Equivalent on form 100's scan: the two pass shares of the neighbour tests adding up to 1.60 to 1.70 (now 1.583 or 1.726), or the arms of the edge loop below 79.5 with one neighbour call. What is not enumerated: an inner loop left with 13.4 to 13.66 percent per turn (a count that the loop pass estimates differently from 1/12 and 1/13, for example a bound that is not the literal 12), and unequal arms of the `switch`.
- Tools: `python build/r73/calls4.py [max bad] [max calls]` (`SCANS=0,1`), `python build/r73/slots73.py r100` (slot sums of a dump), `python build/r73/sweep.py`, `python build/r73/allscans.py`, `python build/r73/swindow.py`. They read `build/r41/r100` (kept).

## Round 74 (r74-w1): unequal arms through a range rewrite, pass shares of 80 percent, the count of the inner loop

Three leads of the coordinator, all calculated on form 100's graph with the whole slot order before any compile. Scripts of this round are in `build/r74` (not committed): `arms.py` (`build/r73/calls4.py` with the share of arm 1 at the test of `edge` free, `PSW`, and more estimates for one neighbour test, `NBSET`), `win1.py` (one estimate varied at a time around the nearest rows), outputs `a73.out`, `a27.out`, `late.out`, `p80.out`, `win1.out`. One snippet that only measures GCC was used (`build/r74/sn/a.cpp`, no statement of this function).

### (a) Unequal arms with the test of `edge` in another spelling

- Source of GCC 4.4.0 (`tree-vrp.c`, `simplify_cond_using_ranges`, `test_for_singularity`) and the snippet agree: with the range 0 to 1, `edge > 0` (and `edge >= 1`, which the front end folds to it) becomes `edge == 1`, one `cmp #1` per entry of the loop body, and the profile pass has seen "opcode values positive" 73 percent for the arm of edge 1. `edge <= 0` and `edge < 1` become `edge == 0` (the range is cut to the single value 0 before the inverted test is tried), so they give `cmp #0`, not retail's `cmp #1` (read from the source, not compiled). `edge == 0` and `!edge` have no estimate and `cmp #0`. `edge == 1` and `edge != 1` have 28 to 72 with arm 0 heavy.
- The comparison is not threaded for the entry of the loop (the snippet tests `cmp #1` on every pass), as with the `switch`.
- A fact that the model did not hold: in form 100 the `switch` reaches the block order pass with 29 percent for arm 1 and 71 for arm 0 (the jump has no probability at expand and gets the RTL guess), while the frequencies of the arms are 88 and 88. That is what lays arm 0 directly behind the test (retail 0x30e, 0x32a). An `if` keeps the tree's probability: 73 percent for arm 1 puts arm 1 behind the test (seen in the snippet: the arm of `e > 0` in line, the other arm at the end).
- `PSW=0.73 python build/r74/arms.py 5 5` (if/else with arm 1 at 73 percent; 5,616 rows with zero to five calls, both scans without flag code, the three spellings of the test behind the scan, nested last tests): **no row holds; the best have five faults**, always the same: `m_infos` against the first position, slot 48 (`this` 37 against 49 for the address of `third`), slot 56, slot 100 and the block order. With 72 percent the same.
- Arm 0 heavy (`PSW=0.27` and `0.28`, `edge == 1` or `edge != 1` written out): no row holds; the best have two faults, slots 52/56 (the address of `second` in front of the address of `third`, as round 71 found) and slot 104.
- A late call in the first block of one arm only (PRED_CALL on one edge of the test) gives 71 to 29, the same two cases.

So unequal arms are excluded in both directions with the whole slot order as well: retail's arms are equal at the profile pass and arm 0 has the higher probability at the block order pass, which is the `switch`.

### Prediction for form 120 (written before the compile)

Form 120 is form 100 with one change: `if (edge > 0) { arm of edge 1 } else { arm of edge 0 }` in place of the `switch`. It is compiled to check the model in a regime it has not seen (unequal arms through a range rewrite); by the calculation it cannot match.
Profile: the test "opcode values positive 73%"; arms 128 (edge 1) and 48 (edge 0) of the body's 176, 92 and 34 behind the neighbour tests, scan entry 127, edge loop entry 10, triangle block 34, block in front of the edge loop 37, creation 1. `vrp1` rewrites the test to `edge == 1`; the code has `cmp #1` once per pass and no second test.
Code: arm 1 directly behind the test and arm 0 out of line (wrong order); `this` loses slot 48 to the address of `third` (37 against 49), slots 56, 100 and 112 wrong; far more than 618 different bytes. Names: not calculated.

### Form 120 (attempt 120): 1,884 bytes, 1,094 different, 564 of 835 lines equal

Source `build/r41/r120.cpp`; dumps deleted. The prediction held in every point:

- Profile: the test `edge_3 > 0` with "opcode values positive 73%"; arms 128 and 47, 36 and 13 to the `continue`, scan entry 127, body 176, triangle block 34.
- The final tree has `if (edge == 1)`; the code has `cmp r0, #1` at 0x326 and at 0x40e (the copy that the block order pass makes) and no other test of `edge` in the body.
- Block order: 0x326 `bne` to arm 0 at 0x412, arm 1 in line at 0x32a (retail: `beq` to arm 1 at 0x416, arm 0 in line at 0x32a). Wrong, as calculated.
- Slots: the address of `third` (r590) has 49 and takes slot 48, `this` (r222) has 37 and falls to slot 56, r592 has 25; `build/r73/slots73.py r120` rebuilds all 26 sums of the IRA dump exactly, so the slot model holds for unequal arms too.
- Names, for the record: PRE gives `first.X` 517 and 519, `first.Y` 8 and 5, `first.Z` 188 and 185 (X high, Y low: the reverse of form 100, because the arm with `firstY` now stands first in the source).

### (b) Pass shares of 80 percent at the neighbour tests

What rounds 51 and 52 saw: the 80 percent ("not equal" 72 combined with "early return" 61) stood on the comparison inside a helper that was inlined late and held the `switch`, both tests and `return false`. The caller tested the helper's result with no estimate (50 percent), so the profile had the body of the edge loop at twice the scan entry (253); the 80 percent showed only in the first block behind the threaded test (203 = 0.80 x 253). They closed it because the corner offsets computed in a late function are newer names than the parts of the normal (slots 92 to 108) and because of the block order. Both reasons still hold for a helper that holds the choice of the points. For a helper that holds only the test they do not apply, but then:

- "early return" (`predict.c`, `tree_estimate_probability`) is given only to an edge that goes straight to the block of the `return`. In `AddCollisionShapes` itself the only such edges are `count == 0` and the exit of the triangle loop. A neighbour test can have it only inside another function, and the test of that function's result in the caller is then a comparison of a bool with 0: 50 percent, or 71 with a call in front of the `continue`.
- A function that returns the neighbour's region leaves the comparison in the caller: 72, as written directly. A bool function with one `return a == b;` is folded back into the `if`: 72 if inlined early (round 69); if late, 50 (deduced: the caller compares a result with 0).
- The unit has no neighbour function with other users: `s_neighbors` is read only here and in the loader, and `isWallCandidate` (the one function of that kind, in `AddCollisionForTri`) does not read the table. A test of this size is inlined early unless it has three or more users.
- A call in the first block of only one arm of the `switch` makes the arms 71 to 29 (case (a)).

Estimates that GCC 4.4.0 can give one neighbour test in this function (share that passes, at the profile pass): 72 (not equal), 86.3 (with a call in front of the `continue`), 51.2 (a call behind the test in the arm), 50 (a bool through a PHI, early or late; the first block behind it has 72 or 80 of the arm), 71 (the same with a call), 73 and 86.9 (an `int` result compared with `> 0`, without and with a call). Greater or less on the shifted value is excluded by retail's `cmp r3, r2` and `beq`/`bne` on two loaded values, and has no estimate unless one side is 0, 1 or -1. Sums in the window of 1.60 to 1.70: none (1.583 for 72 + 86.3, 1.599 for 73 + 86.9).

Calculated all the same (`NBSET=p80` and `NBSET=late python build/r74/arms.py 1 5`):

- With a true share of 80 percent at the profile pass (not reachable by any source found): 8,472 rows, **13 hold**, the smallest with three calls on form 100's scan as it is: `else` arm of the body test, arm of 200, behind the length test, both neighbour tests at 80 (H 158.2, T 31.1, creation 0.85, block in front of the edge loop 16.6). With one test at 80 and a call at the other, four calls. Names: the calls do not move them (round 72), so `first.Y` high, `first.X` low and `firstY` stays necessary.
- With a late bool function (50 at the profile pass, 80 in the first block), with or without a call: 16,848 rows, none holds; nine have one fault (`m_infos` against the first position, slot 112, or the push order).

`build/r74/win1.py` varies one estimate at a time around the nearest rows. On the five calls of round 72 (`else` arm, both neighbour tests, arm of 200, behind the length test; T 29.10) everything holds when one of these is true: the `continue` of one neighbour test at 17 to 26 percent (the other with its call), the facing test or the velocity test leaving at 51 to 52 percent, the `else` arm of the body test at 5 percent or less, **the length test passing at 33 to 45 percent** (29 with the call). The last window is new; no estimate of a float comparison gives it (39 is "early return").

### (c) The count of the inner loop

`predict_loops` takes the number of latch runs n from `number_of_iterations_exit` (or `loop_niter_by_eval`) and gives the exit 1 / (n + 1). Leave rate per turn t = 1 - (1 - X)(1 - 1 / N) with X = 0.0591 for the two body exits of 3 percent each:

| spelling | N | t | scan entry |
|---|---|---|---|
| `do ... while (++b < 12)`, `for (;;) { ...; if (++b == 12) break; }`, a first turn outside the loop | 12 | 13.75 | 126.7 |
| `for (b = 0; b < 12; ++b)`, `while (b < 12)`, a count down, a pointer over `bodies` with an end pointer, the count as `sizeof` or a constant | 13 | 13.15 | 121.1 |
| a count GCC cannot calculate, test at the bottom (deduced from `predict.c`; form 108 had 86:14 for a joined latch) | loop branch 86:14 | 19.08 | 176 |
| the same, test at the top (deduced) | loop exit 3 percent | 8.73 | 80 |
| eleven or thirteen turns | 11, 14 | 14.46, 12.6 | excluded by the listing (0x3d8 to 0x470: offsets 0 to 44, `cmp r4, #48`) |

The count is an integer, so nothing lies between 13.15 and 13.75; the windows 13.4 to 13.66 would need N = 12.2 to 12.4. A fourth exit edge that carries no flow (2.25 percent each: t 12.41 with `do`) is inside the window of 12.1 to 12.5 but exists only as a dead second test, which is gone before the profile pass (round 73).

### State at the end of round 74

| form | change | bytes | different | lines equal of 835 | kept |
| --- | --- | --- | --- | --- | --- |
| 120 | form 100 with `if (edge > 0) { arm of edge 1 } else { arm of edge 0 }` in place of the `switch` | 1,884 | 1,094 | 564 | `build/r41/r120.cpp` |

Form 100 stays the best by bytes (618) and form 106 the base for the frequencies; no new patch. The unit source and the configuration were not changed; no linked run of the unit and no removal tests, because no form matched. Attempts: 1 in this visit (form 120; 5 of the 6 allowed were not used, because no row of the three leads holds with a source behind it), 120 in total. One snippet that only measures GCC (`build/r74/sn/a.cpp`). Dumps deleted: `build/r41/r120`; `build/r41/r100` and `build/r41/r106` are kept.

Inferred in form 120, marked in the source: the test `edge > 0` with if/else, on top of form 100's inferred statements. The form is rejected, so nothing of it goes into a patch.

Settled in this round:

1. **Unequal arms are excluded in both directions with the whole slot order** (5,616 rows each): arm 1 heavy has five faults or more, arm 0 heavy two or more. `edge > 0` is rewritten by `vrp1` to `edge == 1` and gives retail's `cmp #1`, but with 73 percent for arm 1 (form 120 and a snippet).
2. **The `switch` reaches the block order pass with 29 to 71 in favour of arm 0 while its arms have equal frequencies**; an `if` keeps the tree's probability. Retail's arm 0 directly behind the test with arm 1 at least as heavy (slots 52/56) is therefore the `switch` and no `if`.
3. **80 percent is no share of the profile pass in this function**: "early return" needs an edge straight to the block of the `return`. In a late function the caller's test has 50. If it existed, three calls on form 100's scan would hold.
4. **The count of the inner loop gives 13.75 or 13.15 and nothing between.**
5. On the five calls of round 72 a length test passing at 33 to 45 percent would hold as well as the windows known before.
6. `build/r73/slots73.py` is exact for unequal arms (all 26 sums of form 120).

Next visit:

- Do not repeat: any `if` for the test of `edge` (120 and the calculation), a neighbour function of any kind (bool early or late, `int`, region), another count or bound of the inner loop.
- Open numbers, each alone sufficient on the five calls of round 72: one neighbour test with its `continue` at 17 to 26 percent, the length test passing at 33 to 45 percent, the `else` arm of the body test at 5 percent or less, the facing or velocity test leaving at 51 to 52 percent. With three calls (`else` arm, arm of 200, behind the length test): both neighbour tests at 80.
- Not examined: which statements of retail could be calls at the profile pass for a natural reason (a helper with three or more users in the unit that is inlined late) in the blocks where the model wants a call: behind the length test (the address of the record and the last product), the arm of 200, the `else` arm of the body test. `dotProduct` itself is inlined early in every form.
- Tools: `PSW=x SCANS=0,1 NBSET=late|p80 python build/r74/arms.py [max bad] [max calls]`, `python build/r74/win1.py`.

## Round 75 (r75-w1): pointer tests that vrp1 folds, as places in the enumeration

Lead of the coordinator: a test of a pointer that is known not to be null is folded by `vrp1` without code, after the profile pass has given the guarded side 85 percent (93.3 when the dead side starts with a call, 69.83 when the guarded side holds one); no pass calculates the frequencies again (`docs/matches/LevelObject-TestRay-research.md`, r73-w2). Scripts of this round are in `build/r75` (not committed): `fold.py` (`build/r73/calls4.py` with the folded tests as places, all of its checks), `one75.py` (one row), `sn/a.cpp` (a snippet that only measures GCC; no statement of this function).

### Prediction for form 121 (written before the compile)

Form 121 is form 116 (three empty calls: both neighbour tests, arm of 200) with one change: `if (!m_body) continue;` as the first statement inside `if (m_body) { ... }`, in front of the velocity test (source `build/r41/r121.cpp`). It is the place "velO" of `fold.py`; `m_body` is known in its own arm, so the test is valid by the snippet (see (1) below). It decides whether the mechanism works in this function.
Profile (`python build/r75/one75.py calls=nb0,nb1,w200 folds=velO:0`): the new test "pointer 15%" to the `continue`; block of the body test 16, block of the velocity 12 (0.85 x 0.85 of 16.4, form 116: 12 of 14.6), triangle block 33 (form 116: 29), blocks of the triangle test 46, latch 46, corner search 87 and 83, edge loop entry 8, block in front of the edge loop 12, body 147, arms 73, 63 and 63, scan 127, 65, arms of the width 9 and 56, 32, creation 1. `vrp1` folds the test ("Folding predicate ... != 0B to 1") and the code holds no second test.
Code: the triangle block counts 3 units again, so `third.Y` is the spilled value and `second.Y` is in r9 (push replay), `width` in r4, slots 48 and 44 right. Faults left by the model: slots 112 and 116 exchanged (`count` 6 against 7) and the last two blocks (creation 1.46). Names: not calculable; the test makes no PHI, so I expect form 116's (`first.Y` high, `first.X` low).

### Form 121 (attempt 121): 1,884 bytes, 652 different, 779 of 835 lines equal

Dumps `build/r41/r121`. The mechanism works in this function, and the model holds to the unit:

- `vrp1` folds the second test of `m_body` and the code holds no test of it. Block frequencies of the RTL: body test 16, velocity 12, triangle block 33, blocks of the triangle test 45 (calculated 46), block in front of the edge loop 12, body 147, arms 73, 63 and 63, scan 127, 65, 9 and 56, 32, creation 1, latch of the edge loop 135: the row of `one75.py`.
- Slots: `python build/r73/slots73.py r121` rebuilds all 26 sums; the order from sp+32 on is retail's except slots 112 and 116 (`width` 7, `count` 6), as calculated. `third.Y` (r155) is the spilled value of the triangle block, `second.Y` has its register, `width` is in r4. The last two blocks are in form 100's order, as calculated.
- Names: PRE gives `first.Y` 521 with PHI 519, `first.X` 517 with PHI 5, `first.Z` 9 with PHI 185: form 100's order (Y high, X low). **The folded test moves no name**: it makes no PHI and the assert of `m_body` exists without it.
- Against form 116 (979 different, 716 lines) the form is far nearer; against form 100 (618, 792) it trades `second.Y` for a new fault that no model of the earlier rounds held:

**Slots 24 and 28 (new condition, "share24" in `fold.py`).** Retail's 0x100 to 0x1fa keep `first.Z` and the Z of the first difference in slot 24 (with the saved `first.X` of the edge loop, 0x410) and `third.Y` in slot 28 (with `edge`, 0x3f8). Form 121 has `third.Y` in slot 24 and `first.Z` in slot 28: the same instructions with the two slot numbers exchanged (0x100, 0x108, 0x186, 0x198, 0x1b4, 0x1bc, 0x1c8, 0x1ec, 0x1fa). Cause, read from the lines "Coalescing spilled allocnos" of `build/r41/r121/ira.txt`: IRA shares slots by going through the spilled pseudos in falling order of frequency (ties by pseudo number) and giving each the first earlier one whose live range it does not cross. `third.Y` (r155), `first.Z` (r163) and the difference (r333) all have 9 (three references in the triangle block), and r155 has the lowest number, so it takes the first candidate. In form 121 that is `pointA$x` (r168, 63), in front of `edge` (r198, 54). Retail's composition needs `edge` in front: **the summed frequency of r198 above that of r168, and below it by less than 11 units after the sharing** (so that the set of r168 still stands first). In references by block: 1 u(block in front of the edge loop) + u(body) + 3 u(latch of the edge loop) against 2 u(triangle block) + u(arm 0) + 2 u(arm 0 behind its test) + u(arm 1) + u(scan entry) + u(quarter turn) + u(latch). Forms with retail's composition exist in the old dumps (`build/r41/r60.ira`: `edge` 101, `pointA$x` 88); forms 86 and 100 had the same fault hidden behind `second.Y` (r159 with 12 took the place of r155).
The reload of the edge loop's latch (0x3f8 to 0x410: `edge` in r1, the address of `first` loaded twice) and the registers of 0x636 to 0x65c and 0x6b2 to 0x6f8 differ as well; they were not separated from this fault.

### Prediction for form 122 (written before the compile)

Form 122 is form 121 with one change: the empty call behind the length test, as form 101 (`trace(PhysicTrace<int>::event);` as the first statement behind `if (... > 0.0004f) {`; source `build/r41/r122.cpp`). It is the row that met every check of round 73 (`python build/r75/one75.py calls=nb0,nb1,w200,len folds=velO:0`); with the new condition of slots 24 and 28 it has that one fault (r198 54 against r168 63).
Profile: length test 29 percent to the block of the last product (19), creation 0.85, loop that stores the body 6; body test 15, velocity 11, triangle block 30, blocks of the triangle test 42, block in front of the edge loop 11, edge loop as form 121 (147, 73, 63), latch 136.
Code: slots 112 and 116 as retail (`count` 6 against 5), the last two blocks in retail's order (0x71a the address for the minimum, 0x726 the store of the body), everything else as form 121: slots 24 and 28 still exchanged, and with them the reload of the latch. If the registers of 0x636 to 0x6f8 follow from the last two blocks they are right now; if from slots 24 and 28 they stay.

### Form 122 (attempt 122): 1,884 bytes, 651 different, 781 of 835 lines equal

Dumps `build/r41/r122`, patch `PhysicAttributesAddCollisionShapes-form122.patch`. As calculated: `python build/r73/slots73.py r122` rebuilds all 26 sums, slots 112 and 116 are retail's (`count` 6 against 5), the last two blocks stand in retail's order (the address for the minimum, then the store of the body; only their registers differ), `third.Y` is spilled and `second.Y` is in its register. Every slot from sp+32 to sp+124 is retail's now.

What is left, 71 lines:

- **Slots 24, 28 and 36, one cause.** In the triangle block `first.Z` with its difference and `third.Y` have exchanged slots (9 lines). Behind the edge loop the three values of low frequency have rotated: `info` (r192) is in 36 where retail has 24 (0x4ec, 0x6ce, 0x726), the value D.27723 (r172) in 24 for 28 (0x580, 0x5b6), `minimum` (r191) in 28 for 36 (0x598, 0x5f2). `edge` and `pointA$x` themselves are in retail's slots (28 and 24). All of it follows when `edge` stands in front of `pointA$x` in IRA's order of sharing: `third.Y` then meets `edge` first, `first.Z` and the difference meet `pointA$x`, D.27723 joins `edge`, `info` joins `pointA$x`, and `minimum` crosses both and goes to `pointA$y` in slot 36. An order by pseudo number cannot do it: `first.Z` in front of `third.Y` would also put `first.Y` (r164, in front of `third.Y` for the same reason) to `edge`, and retail has it in slot 36. The pseudo numbers are fixed anyway: later inlined calls get lower numbers, and the three vertices are inlined in the order of the statements (D.37960 to D.38049 in `r122.cpp.053t.copyrename2`). The live ranges cannot do it either: `pointA$x` is set in the triangle block behind `normalize` (insn 292), behind the last use of `third.Y`, and retail's instructions there are ours.
  So the condition is one of frequencies: `edge` (r198: block in front of the edge loop + body + 3 x latch) above `pointA$x` (r168: 2 x triangle block + both arms + 2 x arm 0 behind its test + scan entry + quarter turn + latch). With body = latch = arm 0 + arm 1 that is **2 x latch + block in front of the edge loop > 2 x triangle block + 2 x (arm 0 behind its test) + scan entry + quarter turn**. Form 122: 54 against 63 (2 x 146 + 11 against 2 x 30 + 2 x 63 + 127 + 65).
- The latch of the edge loop (0x3f8 to 0x410): ours has `edge` in r2 and loads the address of `first` once; retail has `edge` in r1 and loads the address twice (r2 and r3). Not separated from the first cause (reload's choice depends on the slots that are free at that insn).
- Registers only: 0x636 to 0x65c (the two negations in front of the dot products of the quarter turn, r0/r1 and r1/r2 exchanged), 0x6b2 to 0x6c2 (order of the store of `m_flags` and the load of the body count), 0x6e2 to 0x6f8 (the three reloads of the latch of the triangle loop: ours r1, r2, r3, retail r4, r0, r1) and the last block. Not explained in this round.

### (1) Where vrp1 knows a pointer, and where an author would test it

Measured in `build/r75/sn/a.cpp` and read from the `vrp1` dump of form 100:

| pointer | known not null | natural second test | place in `fold.py` |
| --- | --- | --- | --- |
| `this` | from the first member read on | none (nobody tests `this`) | - |
| `m_infos` (the member) | never: the member is loaded again at the facing test, in the scan and behind the scan (three SSA names; FRE does not join them because `first`, `second` and the direction are stored between) and the pointer that is dereferenced is `m_infos + slot` | - | - |
| the record `&m_infos[slot]` of the facing test | behind its first read, only while it is kept in one pointer variable or written again with no store between | `if (info && info->...)` on the same pointer | faceC, faceB |
| `m_body` | inside `if (m_body)`, by the assert of the test itself | a second test in the arm (`if (!m_body) continue;`, or `m_body && ...` in the condition of the velocity) | velN, velO, velJ |
| `body` of the scan | behind `if (!body) break;` | `body &&` in the comparison | scanN |
| the record behind the scan (`&infos[slot]`) | not known: the address is calculated again and neither the front end nor `vrp1` folds a test of it | - | - |
| the record of the quarter turn / of the length test | behind the first read through the same pointer | `if (info && ...)` | qN, lenF, lenB, lenBn, lenBj |
| `created` (the new shape) | not known (it is only passed on) | a real test with code, excluded | - |

Frequencies measured in the snippet: `p && p->a` behind a read of `p` gives the second test 85 percent with no code; a second test of the scan's body gives the comparison blocks 8,245 and 4,122 of 9,700 and 4,850; a test joined with another by `||` or `&&` whose other operand is a call expression goes through a `bool` flag, so only the first block falls to 85 percent (velJ, lenBj), while two statements give velN/velO and lenB. A pointer test joined with the width test is **no place**: the arms take the frequencies of their edges (16 and 42 of 58 in the snippet), not the 85 percent.

### (2) The enumeration with folded tests

`NP=28 python build/r75/fold.py [max bad] [max calls] [max folds] [1|3]` (the last argument 3 adds the factors 93.3 and 69.83 for a call on the other or on the guarded side, which costs one call of the row). Scans: the natural ones of round 73 with nested last tests; **the joined last tests of form 106 were not run with folds**.

- 0 calls, up to 3 folds (684 rows): nothing holds, the best has 2 faults. A folded test alone moves a block by 15 percent, and the model needs the triangle block and the creation moved by a factor of 0.29.
- Up to 5 calls and 3 folds at 85 percent with the checks of round 73 (640,224 rows): 381 rows hold that use only places of the table above. Fewest calls: 2 (neighbour 1, arm of 200) with 2 folds (faceC or velO, and lenB or lenF) on the plain `for` scan with 121.1 at its entry. With one fold: 4 calls (both neighbour tests, arm of 200, behind the length test) with velO on form 100's scan: **form 122**.
- With the new condition of slots 24 and 28 (748,800 rows): **nothing holds**. 578 rows have it as their only fault (r198 54 to 58 against r168 61 to 63). The 856 rows that meet it with three other faults all have a call in the back-face block and none at neighbour 0, and all miss `width`, slot 44 and slot 100 (`build/r75/fold2_noshare.out`).
- Free probabilities (`build/r75/sweep75.py`, 729,000 points; `sweep75b.py` lists the points that meet the new condition): no point holds everything. With one other fault the new condition holds only when the length test passes at 50 percent and neighbour 0 leaves at 40 to 50 percent (block order or slot 48 then wrong).

### (3) Names

A folded test changes no name of PRE (forms 121 and 122: `first.Y` PHI 519, `first.X` PHI 5, form 100's order). It makes no PHI and no new value; `vrp1` removes it before PRE runs. It therefore does not give form 106 the missing name and does not replace `firstY`.

### State at the end of round 75

| form | change | bytes | different | lines equal of 835 | kept |
| --- | --- | --- | --- | --- | --- |
| 121 | form 116 with `if (!m_body) continue;` as the first statement of the body arm | 1,884 | 652 | 779 | `build/r41/r121.cpp` |
| 122 | form 121 with the empty call behind the length test | 1,884 | 651 | 781 | `-form122.patch`, `build/r41/r122.cpp` |

Form 100 stays the best by bytes (618 different, 792 lines). Form 122 is the best form with `second.Y` right and the first whose profile, slot sums, slot order from sp+32 on and last two blocks are all retail's by calculation and by dump; it is saved as a patch for that. The unit source and the configuration were not changed; no linked run of the unit and no removal tests, because no form matched. Attempts: 2 in this visit (forms 121 and 122), 122 in total. One snippet that holds no statement of the function (`build/r75/sn/a.cpp`).

Inferred in form 122, marked in the source: `if (!m_body) continue;` (folded test), four empty calls `trace(PhysicTrace<int>::event);` (both neighbour tests, arm of 200, behind the length test), on top of form 100's inferred statements (`firstY`, `cornerPosition`, `bodyVelocity`, the labels).

Next visit:

- The one open condition is **2 x latch + block in front of the edge loop > 2 x triangle block + 2 x (arm 0 behind its test) + scan entry + quarter turn**, together with everything form 122 has. In form 122 the left side is 303 and the right side 378. The right side falls with the scan entry and the quarter turn (both hang on the pass shares of the neighbour tests: 86 percent each now); the checks of rounds 72 and 73 that fix those shares (slots 52/56, 40, 44/48) should be read again against retail with this condition, because no row of real constructs and no free point meets all of them.
- Check first whether the latch reload (0x3f8 to 0x410) follows from the slots: `build/r41/r60.ira` has retail's composition of slots 24 and 28; compare its reloads of the latch insn with form 122's.
- Do not repeat: folded tests as a way to the names; a pointer test joined with the width test; tests of `m_infos`, of the record behind the scan or of `created` (none is folded).
- Tools: `python build/r75/one75.py calls=nb0,nb1,w200,len folds=velO:0`, `NP=28 python build/r75/fold.py 0 5 3 1`, `python build/r75/sweep75b.py 1`.

## Round 76 (r76-w2): the references of `edge` and `pointA$x`, and two causes that are not the slots

Form 122's dumps (`build/r41/r122`) were read as they are (no rebuild needed, no attempt). Script of this round: `build/r76refs.py <form> <pseudo>...` lists every reference of a pseudo in the asmcons RTL with insn, block and unit frequency.

### (1) Every reference of r168 and r198 in form 122, and why x differs from y

| pseudo | insn | block (units) | statement | made by |
| --- | --- | --- | --- | --- |
| r168 `pointA$x` | 292 set from `first.X` | triangle block (3) | load for the facing test, `lastPosition - first` | `operator-` inlined; it is the entry argument of PRE's PHI |
| | 298 use | triangle block (3) | the same subtraction | |
| | 405 use | arm 0 (7) | `direction = first - second` | PRE's PHI `pointA$x_5` replaces the load |
| | 433 use | arm 0 behind its test (6) | `pointB$x = first.X`, a copy on the edge to the join | out-of-SSA (PHI `pointB$x_133`) |
| | 435 set from r138 | arm 0 behind its test (6) | `pointA$x = second.X`, a copy on the same edge | out-of-SSA (PHI `pointA$x_78`; `second.X` is the split name `pointA$x.5241`) |
| | 452 use | arm 1 (7) | `direction = third - first` | PRE's PHI |
| | 482 use | scan entry (12) | `pointA.x / 100` | |
| | 557 use | quarter turn (6) | `delta.x` | |
| | 962 set from `first.X` | latch (13) | PRE's inserted load | PRE |
| r198 `edge` | 1059 set 0 | block in front of the edge loop (1) | | |
| | 389 compare with 1 | head (14) | `switch` | |
| | 956 (two), 957 | latch (13 each) | `++edge`, compare with 2 | |

SSA in front of out-of-SSA (`127t.uncprop`): head `pointA$x_5 = PHI <_268 (triangle block), _517 (latch)>`, join `pointA$x_78 = PHI <pointA$x_304 (second.X, arm 0), pointA$x_5 (arm 1)>`, `pointB$x_133 = PHI <pointA$x_5 (arm 0), pointB$x_316 (third.X)>`; y the same with 519/521, 26, 307, 222, 319. All names of x have the root `pointA$x` (copyrename4 takes the join's PHIs in the order A$y, A$x, B$y, B$x). The coalesce list pops the pair with the lowest first, then the lowest second partition: x has (5, 78) in front of (78, 304), so the PHI of `first.X` is joined with `pointA.x` and `second.X` is split off (r138, r5 in the code); y has (26, 307) in front of (26, 519), so `second.Y` is joined and `first.Y` is split off (r139, r4). That is the whole difference between x and y, and it is retail's code in both arms and at the join (0x334, 0x376 to 0x37c, 0x468).

**The coordinator's idea is closed by calculation.** Every reference of r168 is one instruction of retail that reads or writes sp+24 (0x25e, 0x268, 0x33e, 0x376, 0x37a, 0x42a, 0x380, 0x496, 0x410), so retail's pseudo has the same references. If the PHI of `first.X` and `pointA.x` were two pseudos (roots that copyrename cannot join), the copy between them in arm 1 would stand in the RTL, and `coalesce_allocnos (true)` in `ira_sort_regnos_for_alter_reg` joins two spilled pseudos that a copy connects and that do not cross **before** the sums are sorted: the set would have the sum of both plus the copy (about 75), not less. And it would need `second.X` split from `pointA.x` by a different root, which only a named local of this function gives (variables from inlined functions count as temporaries for copyrename). The same holds for `edge`: any second pseudo would cross it. So with retail's instructions the sums of r168 and r198 depend on the block frequencies only: `edge - pointA$x = P + 2L - 2T - 2A0' - S - Q` (P block in front of the edge loop, L latch, T triangle block, A0' arm 0 behind its test, S scan entry, Q quarter turn; form 122: 1 + 26 - 6 - 12 - 12 - 6 = -9; wanted 1 to 8).

Other orders that would give retail's three slots, all refuted: `first.Z` or the Z of the difference with one reference more than `third.Y` (12 against 9) gives slots 24 and 28 of the triangle block, but then D.27723 (r172) joins `pointA$x` and not `edge` (retail: 0x580 in slot 28), unless `info` (r192) has 4 or more as well (the block behind the length test at 20 or more, which the empty call there excludes). A different pseudo order is refuted in round 75.

### (3) The reloads that do not follow from the slots (two new causes)

**0x636 to 0x65c, and with them 0x6b2 to 0x6f8, 0x3f8 to 0x3fe and the last block: the operands of `width * -direction.X` are exchanged.** Retail calls `__aeabi_fmul (width, -direction.X)` (0x640 `adds r1, r7, r0`, 0x642 `mov r0, sl`); form 122 calls it with `-direction.X` first. The tree of form 122 has `-D.14551 * width` and `-temp * width` in the two statements of `vertices[1]`, forms 86 and 100 have `width * -D`. Cause: the front end folds `width * -direction.X` to `-direction.X * width` (a variable goes last). With `const float width = m_infoCount > 1 ? 300.0f : 200.0f;` the PHI is `iftmp_9` and `width_167 = iftmp_9` is a copy; copyprop puts `iftmp_9` into the four products and folds them again, and the lower version goes first (`width_9 * D_196`). With the `if`/`else` of form 102 (`float width; if (...) width = 300.0f; else { call; width = 200.0f; }`) `width_7` is the PHI itself, nothing touches the two products of `vertices[1]` and they keep the front end's order (the two of `vertices[2]` are folded again when FRE replaces the load of the direction). The faults at 0x3f8, 0x636, 0x6b2 and 0x6e2 appeared with form 102 (round 65 put them down to `second.Y`; they are still there in 122 with `second.Y` right). The exchanged operands take the reload register r1 where retail takes r0, and the rotation of reload registers is one step off from there on in RTL order (creation, latch of the edge loop, latch of the triangle loop).

**0x404 to 0x410 (the address of `first` loaded twice): PRE's inserted loads stand in the order X, Y, Z in retail's latch.** Form 122 has Y, X, Z (`opt.txt` 809 to 813; the order comes from the inferred local `firstY`). With Y first reload loads the address for Y, the load of X inherits that register and cannot share it (a register used for inheritance is not shared), so the value takes a second register: one address load in every form with `firstY` (form 100: r2/r3, form 122: r3/r0). With X first the address and the value of X share one register (r2), which destroys the address, and Y loads it again into r3: retail's 0x404 to 0x410, and the same pattern as 0x24a to 0x26c in the triangle block, where the order is X, Y, Z in retail and in every form. Form 86 (no `firstY`, order X, Y, Z, PHI of X 250 and of Y 537) has the latch exact. So the slots 24/28/36 are **not** the cause of the latch, and **`firstY` is refuted as retail's source**: retail needs the natural order X, Y together with a low PHI name for X and a high one for Y, which on form 100's free list means five or six names more taken in front of `first.X`, or ten or eleven more on top (round 62). The five names on top of that place (521, 519, 517, 5, 8) are all left by the scan with the `found` flag (three of the ten copies that `vrp1`'s threading of the flag made and `dce1` removed, and the two PHIs of the flag and of the comparison).

### Prediction for form 123 (written before the compile)

Form 123 is form 122 with one change: the width as a conditional expression with the empty call of the arm of 200 kept by a comma, `const float width = m_infoCount > 1 ? 300.0f : (trace(PhysicTrace<int>::event), 200.0f);` (source `build/r41/r123.cpp`; inferred as before, the call is form 102's).
Profile: unchanged (the conditional expression is gimplified to the same two arms; the call stands first in the arm of 200: width test 86.9 percent, arms 56 and 9). Tree: the four products `width * ...` with `width` first. Names: one name more in the high group (the copy `width = iftmp`), order unchanged (`first.Y` PHI high, `first.X` PHI low).
Code: 0x636 to 0x65c as retail; if the rotation follows, 0x6b2 to 0x6c2, 0x6e2 to 0x6f8, 0x3f8 to 0x3fe and the registers of the last block as well. Left: slots 24/28/36 (9 lines in the triangle block, 0x4ec, 0x580, 0x598, 0x5b6, 0x5f2, 0x6ce, 0x726) and the latch 0x404 to 0x410. About 25 lines different in place of 71.

### Form 123 (attempt 123): 1,884 bytes, 650 different, 814 of 835 lines equal (823 of the same shape)

Dumps `build/r41/r123`, patch `PhysicAttributesAddCollisionShapes-form123.patch`. The prediction held in every point: the four products have `width` in front, the profile and every slot sum are form 122's (`python build/r73/slots73.py r123`), the names are one higher in the high group (`first.Y` 522 with PHI 520, `first.X` 518 with PHI 5, `first.Z` 8 with PHI 186), and 0x636 to 0x65c, 0x6b2 to 0x6c2, 0x6e2 to 0x6f8, 0x3f8 to 0x3fe and the registers of the last block are retail's. The byte count hardly moves because the latch is still one instruction short and shifts everything behind 0x404.
Left, 21 lines: slots 24/28 in the triangle block (0x100, 0x108, 0x186, 0x198, 0x1b4, 0x1bc, 0x1c8, 0x1ec, 0x1fa), the three values of low frequency (0x4ec, 0x580, 0x598, 0x5b6, 0x5f2, 0x6ce, 0x726) and the latch (0x404 to 0x410).

### What the dumps of form 123 add (rebuilt unchanged with `-fdump-tree-pre-details`, `-fdump-tree-optimized-details`: `build/r41/r123d`, no attempt)

- **The coalesce list of out-of-SSA is worked from the lowest cost up**, ties by the lower first and then the lower second partition (`r123d/optd.txt`, "Sorted Coalesce list"). The four pairs at the join all cost 126 (twice the edge frequency 63, both edges are critical): (5, 78) `first.X` PHI with `pointA.x`, (26, 308) `pointA.y` with `second.Y`, (26, 520) fails, (78, 305) fails. **Retail's code needs this tie**: with unequal edges the colder edge would be taken first for x and for y alike, and x and y would be joined the same way. So the two edges from the arms to the join have the same integer frequency in retail: equal arms of the `switch` and both neighbour tests with the same share. This excludes the unequal arms of rounds 73 and 74 and every point of `build/r75/sweep75b.out` (all have neighbour 0 at 40 or 50 percent and neighbour 1 at 13.7).
- **Name stack at PRE in form 123**, in the order PRE takes it: ..., 70, 321, 91 (last representatives), chain 431, 432, 73, 49, 527, 525, 523, 521, 519, 526, 524, then 522, 520 (`first.Y`), 518, 5 (`first.X`), 8, 186 (`first.Z`), 189, 460, 459, 458, 457, 455. `second.X` is 305 and `second.Y` 308. With the natural order X, Y (no `firstY`) the PHI of X is low and that of Y high only if PRE has taken **4 or 5** names more in front of `first.X` (X 8/186 or 186/189, Y 189/460 or 460/459), or if **9, 10 or 13** names more lie on top (X 73/49, 432/73 or 321/91). The five names at that place (522, 520, 518, 5, 8) are left by the scan with the flag; no statement was found that gives the shift, so no form was compiled for it.
- **Frequencies alone cannot give `edge` in front of `pointA$x`.** `this` (r222, sp+48) above the address of `third` (r590, sp+52) is `2T + 3A <= 2S + Q` (A one arm), and `edge` above `pointA$x` is `P + 2L > 2T + 2A' + S + Q`. With equal arms and equal neighbour tests (share n to the latch; S = 2A(1 - n), A' = S/2, L = A(2 - n) because the rejects of arm 1 are threaded past the latch) the sum of both is `4T - P < A(1 - 2n)` (form 123 in units: 11 against 5.3), and with Q = 0.512 S the second alone is `n > 0.339 + (2T - P) / (3.024 A)`; both hold only for an arm above 44 units, a head of the edge loop of about 30 triangle blocks (form 123: 4.9). `build/r76sweep.py`, `r76sweep2.py`, `r76sweep3.py` (round 75's model with both neighbour shares equal, all other shares free): share24 holds only from 30 percent to the latch on, and then slot 48, `m_infos` and slot 100 fail together.
- **The three values of low frequency do not need `edge` in front.** IRA takes `info` (r192) in front of D.27723 (r172) when its sum is 4 or more (r172 has 3). Then `info` joins `pointA$x` (sp+24), D.27723 crosses `info` and joins `edge` (sp+28), and `minimum` crosses both and goes to `pointA$y` (sp+36): retail's 0x4ec, 0x580, 0x598, 0x5b6, 0x5f2, 0x6ce, 0x726. `info` has its first reference in the block behind the length test; 4 needs that block at 20 or more, and the last two blocks need it below 29.6 (creation below 1.33). The empty call there gives 18.8 (one unit: 3); form 100 without it had 32 (`info` 5, in the slot of `pointA$x`, but the creation at 1.46). A folded pointer test gives 27.6 (0.85 x 0.5 x 64.9; places lenF and lenB of `build/r75/fold.py`, round 74's window "length test at 33 to 45 percent").
  What is then left of the slots is the triangle block alone: `third.Y` (r155) must not be the first of the values with 9 to meet `pointA$x`. `first.Z` (r163) or the Z of the difference (r333) with one reference more would do it; none was found.

### Prediction for form 124 (written before the compile)

Form 124 is form 123 with the empty call behind the length test replaced by a folded pointer test in front of it (place lenF): the record of the facing test is kept in a pointer, `PhysicInfo* const record = &m_infos[slot];` in front of `if (normal.dotProduct(record->lastPosition - first) < 0.0f) continue;`, and the length test is `if (record && (delta.x * delta.x + delta.y * delta.y) / 10000.0f > 0.0004f) {` with no call behind it (source `build/r41/r124.cpp`; three empty calls and two folded tests, all inferred). It is the row `python build/r75/one75.py calls=nb0,nb1,w200 folds=velO:0,lenF:0`, which meets every check of round 75 except "share24" as that round wrote it.
Profile: pointer test 85 percent, length test 50: the block behind it 27.6, creation 1.24, loop that stores the body 9; triangle block 31.9 (three units as before), the rest as form 123. `vrp1` folds the test of `record`; no instruction for it.
Code: `info` (4) in slot 24, D.27723 in slot 28, `minimum` in slot 36: 0x4ec, 0x580, 0x598, 0x5b6, 0x5f2, 0x6ce and 0x726 as retail. The last two blocks stay in retail's order (creation 1.24, rounded to 1 against the 0 of the store block). Left: the nine lines of the triangle block and the latch, 14 lines.
Risks: the pointer `record` is new in the facing test (the address may be calculated in another order), and `vrp1` makes an assert for it, which may move the names of PRE (then `first.X` and `first.Y` change places in the whole edge loop).

### Form 124 (attempt 124): 1,884 bytes, 650 different, 821 of 835 lines equal (823 of the same shape)

Dumps `build/r41/r124`, patch `PhysicAttributesAddCollisionShapes-form124.patch`. The prediction held, neither risk came: the names are form 123's (`first.Y` 522/520, `first.X` 518/5, `first.Z` 8/186), `python build/r73/slots73.py r124` gives `info` 4 in slot 24, D.27726 (r172) 3 in slot 28 and `minimum` 2 in slot 36, and 0x4ec, 0x580, 0x598, 0x5b6, 0x5f2, 0x6ce and 0x726 are retail's. The other sums moved by one where the model said (`normal` 9, `count` 6 against 6, a tie that regno decides the right way; prephitmp of the record 27).
Left, exactly the 14 lines predicted:
- 0x100, 0x108, 0x186, 0x198, 0x1b4, 0x1bc, 0x1c8, 0x1ec, 0x1fa: `first.Z` (r163) with its difference (r333) and `third.Y` (r155) have exchanged slots 24 and 28.
- 0x404 to 0x410: the latch loads the address of `first` once; retail twice (cause C above).
The byte count is that of form 123 because the missing instruction of the latch still shifts every branch and literal offset behind 0x404; without it the form would differ in the nine slot bytes and the latch only.

### Two pictures of slots 24 and 28, and what decides between them

All references of the three values of the triangle block are visible in retail (definition and two uses each, one block), so their sums tie at 9 in retail too. `coalesced_pseudo_reg_freq_compare` breaks the tie by the place in the list that reload hands over, which is ascending pseudo number. Retail's slots then follow from one of two orders:
- **P1, round 75's:** `edge` is taken in front of `pointA$x`; `third.Y` (the lowest number of the nines) meets `edge` first, `first.Z` crosses it and goes to `pointA$x`; D.27726 (3, the lower number) is in front of `info` (3 or less). This needs `edge` above `pointA$x` by 1 to 8, which the frequencies cannot give with the two edges into the join equal (above).
- **P2, form 124's:** `pointA$x` in front of `edge` as in every form; `info` at 4 in front of D.27726; and **`first.Z` in front of `third.Y` in the tie**, with `first.Y` and `first.X` behind `third.Y` (if they came in front too, `first.Y` would take slot 28 and `third.Y` slot 44).
P2 is one condition short, P1 one condition short that is excluded by calculation; P2 costs fewer lines (14 against 21). Neither is proven to be retail's.

The pseudo numbers come from the order of the function's variable list (`r124.cpp.134r.expand`): the youngest variable first. r135 to r165 are the temporaries of out-of-SSA, the induction variables, PRE and the temporaries of the three vertex helpers, which are copied in by the IPA inliner (`045i.inline`, D.37965 to D.38039; the vector operators are copied by the early inliner and are older, D.27xxx, r170 to r186); the user variables follow in reverse order of declaration (r187 to r203), then the gimplifier's temporaries. Within one inlined call the numbers run against the D numbers (`first`: Z r163, Y r164, X r165), and the calls are expanded in the order of the blocks, so the third vertex (r154 to r156) is in front of the second and the first. For P2 the value that holds `first.Z` must be younger than the temporaries of the third vertex while those of `first.X` and `first.Y` stay older. No inlined call can give that, since the temporaries of one call are numbered together: a first vertex that is inlined after the third (in another block of the chain) moves all three and gives the wrong slots, as calculated above. A temporary made by a later pass for `first.Z` alone (PRE, a second scalar replacement) was not found in any dump of forms 86 to 124. Open.

### State after round 76

| form | bytes different | lines equal of 835 | inferred statements | left |
|---|---|---|---|---|
| 100 | 618 | 792 | see round 65 | names in the edge loop, slots |
| 122 | 651 | 781 | see round 75 | operand order of the width, slots 24/28/36, latch |
| 123 | 650 | 814 | 122's, the width as a conditional expression | slots 24/28/36 (16 lines), latch (5) |
| 124 | 650 | 821 | 123's without the call behind the length test, with `record` and the folded test `record &&` | slots 24/28 of the triangle block (9 lines), latch (5) |

Inferred in form 124 (all marked in the source): the folded `if (!m_body) continue;` inside the arm of the body; three empty `trace` calls (the arm of the single record in the width, written with a comma; the two of round 65 that are left); the pointer `record` and its folded test at the length test; `firstY` (now known not to be retail's: it gives the PRE order Y, X, Z, retail has X, Y, Z); `cornerPosition`; `bodyVelocity`; the temporary `x`; the labels `nextBody` and `nextInfo`; the scan with the flag `found`. Not matched, so the unit was not run linked and no removal test was made.

Attempts: 2 this visit (forms 123 and 124), 124 in total. Unchanged rebuilds for dumps: 1 (`r123d`, deleted). Snippets that only measure GCC: 0. Scripts: `build/r76refs.py` (references of a pseudo with insn, block and frequency), `build/r76sweep.py`, `r76sweep2.py`, `r76sweep3.py` (round 75's model with equal neighbour shares).

Next visit, in this order:
1. The latch (5 lines and all the shifted bytes): find the natural source without `firstY` whose PRE names put the PHI of `first.X` below 305 and that of `first.Y` above 308. In form 123's stack that is 4 or 5 names more taken in front of `first.X`, or 9, 10 or 13 more released on top. Count the names with `python build/r61/nm.py <dir>` on a `-fdump-tree-pre-details` dump before any compile.
2. Slots 24/28 of the triangle block (9 lines): find what holds `first.Z` in a variable younger than the temporaries of the third vertex (P2), or a reason for `edge` above `pointA$x` that is not a frequency (P1). A form that reaches one of them should be checked against the other three values first (`info` 4 for P2, 3 or less for P1).
3. Only then the removal tests of the inferred statements.

## Round 77 (r77-w1): the nine vertex values in two inlining classes

Form 124 is the base; its dumps (`build/r41/r124`) were read as they are. Scripts and snippets of this round: `build/r77` (`run.sh <name>` compiles a snippet with the unit's flags, `vl.py <optimized dump>` lists the float variables of each function in the order of the function's variable list).

### (1) How a variable gets its place in the list, and so its pseudo number

`expand_used_vars` gives a pseudo to every register variable in the order of `cfun->local_decls`, head first. The list grows at the head, so its order is the order in time:
- gimplifier temporaries and user variables of the function itself (`record_vars` at lowering): oldest, highest numbers;
- variables of callees copied by the early inliner (`einline2`), one call after the other in the order of the blocks;
- scalar replacements of early SRA;
- variables of callees copied by the IPA inliner (`045i.inline`), again call by call in block order. A nested late call is copied when the walk reaches it, directly behind its caller's body, so the variables of one vertex always stay together;
- variables of PRE, the induction variables and out-of-SSA: youngest, lowest numbers.
Every copy of a callee's list reverses it (the list is walked from the head and each entry is put on the head of the caller's list), so the order inside one call depends on the depth: `unpackVertex` in `packedVertex` in the function gives Z, Y, X (form 124: r163, r164, r165).

Retail's slots need more than "`first.Z` in front of `third.Y`". With first fit over the sets in the order of their sums, `first.Y` only passes slot 28 if `third.Y` is in it already, and `first.X` only passes slot 36 if `first.Y` is in it: the order of the nines is `first.Z` < `third.Y` < `first.Y` < `first.X`. No order of whole vertices gives that, whatever the depth. It needs two classes: the value of `first.Z` in a younger class than `third.Y`, and `first.X`, `first.Y` in the class of `third.Y` or an older one.

Candidates by class (XY class, Z class): IPA and a late pass: no pass after the inliner makes a variable for a conversion (PRE's `prephitmp` only where the value is partially redundant, and the PHI of `first.Z` is fed by the load behind `normalize`, not by the conversion). Early and IPA: the height alone would have to be larger than a call (17 insns), it is 4. **The function itself and the early inliner**: X and Y converted by statements of the function (gimplifier temporaries, oldest class), the height returned by a small inline function (the early inliner's return variable; `copyrename1` makes it the root of the value). This is the only pair that a plain spelling reaches.

Snippet `build/r77/sn1.cpp` (five functions with three vertex calls, two differences and the cross product; nothing else of the function; no attempt): the list of `f1` (X and Y in the caller, `heightOf(vertex)` inline) is third.Z, second.Z, first.Z, then third.Y, third.X, second.Y, second.X, first.Y, first.X: retail's order. `f3` (all three converted in the caller), `f2` (each coordinate through a small function of its own inside the vertex helper), `f4` and form 124's helpers all keep the vertices together.

West Coast Hustle reads the positions from the mesh buffer and has no conversion. In this unit `GetHeightmapPosition` (retail's weak copy at 0x2a2ff0, called out of line by `GetPathPos` and `GetHeight`) is never inlined in retail, so the functions with an inline conversion (this one, `SetHeightAttributes`, the overlap walks of `GetHeight`) spell it in another way in retail's source; the matched ones use `packedVertex`, `heightmapVertex` (Y, Z, X) and `vertexPosition`, which all convert the three coordinates in one function and say nothing about a split.

### Prediction for form 125 (written before the compile)

Form 125 is form 124 with the three vertices as `const HeightmapVertex& packedFirst = cornerVertex(MATERIAL_TYPE_CLIFF, triangle, corner); first = vector3df(packedFirst.x * 4, packedFirst.y * 4, vertexHeight(packedFirst));` and the same with `cliffVertex(MATERIAL_TYPE_CLIFF, triangle + (corner + 1) % 3)` and `(corner + 2) % 3` (source `build/r41/r125.cpp`). `cliffVertex` returns the packed vertex by reference, `cornerVertex` makes the unsigned sum `surface + corner` as `cornerPosition` did, `vertexHeight` returns `vertex.z` as float. All three are below the cost of a call and are copied by the early inliner; no late call is left in the triangle block. `firstY` and every other inferred statement of form 124 stay.
Profile: unchanged (the three calls stood in a block that no test guards).
Variables: the three heights get early variables (younger than the gimplifier temporaries of X and Y), so the nines come in the order `first.Z`, `third.Y`, `first.Y`, `first.X`: `first.Z` and its difference in slot 24, `third.Y` in slot 28, 0x100 to 0x1fa as retail.
Risks: the three vertex addresses are now user variables (older than before), which may move their registers (r6, r6, r4); the index and address code is now seen by the early passes, so the SSA names of the whole function move and PRE's names for `first` may come out in another order (the latch and the edge loop); the operand order at 0xd2, 0x11a and 0x162 depends on the reassociation ranks, which should not move.

### Form 125 (attempt 125): 1,884 bytes, 1,131 different, 653 of 835 lines equal (783 of the same shape)

Worse than form 124 (650 bytes, 821 lines); not saved as a patch. Source `build/r41/r125.cpp`.

- **The variable order came out as predicted.** `first.Z` r176, `third.Y` r211, `first.Y` r216, `first.X` r217: the heights are in a younger class than X and Y. So the mechanism of (A) is confirmed: a value converted in a callee that the early inliner copies is younger than one converted in the caller, and inside one class the order is reversed per inlining depth.
- **The rest was lost, for three reasons that were named as risks.**
  1. The registers of the triangle loop moved from 0x92 on: `triangle` in r8 (retail r7), `corner` in r6 (r5), the position base in r7 (r8). The vertex addresses are user references now and live across the conversions.
  2. PRE's representatives rose from 57 to 75: the coordinate loads (`component_ref` x, y, z of the packed vertex) are now anticipated through the PHI of `corner` at the join behind the search loop, 9 more per predecessor.
  3. The free list at PRE is shorter, because names of early-inlined code are dropped by `release_ssa` and do not reach the list. `first`'s names were all new and high (Y 685/686, X 687/688, Z 689/690; `build/r41/r125d`, an unchanged rebuild with `-fdump-tree-pre-details`, no attempt), `pointA$x` no longer joined `first.X`, and the slots of the edge loop changed.
- **Conclusion: the address and conversion code of the vertices must stay inlined late (by the IPA inliner), as in form 124.** A spelling that the early inliner copies completely is refuted. What (A) still needs is `first.Z` alone in a younger class with the helper left late; no natural spelling for that was found (a height taken by its own tiny accessor from a late-inlined vertex helper gives the address a second user and brings reason 1 back).

### Representatives per helper spelling (snippet `build/r77/sn2.cpp`, no attempt)

Eight spellings of the vertex helper behind a two-way PHI of the index, compiled with the unit's flags and `-fdump-tree-pre-details`; counted are the "Created SSA_NAME representative" lines beyond the index conversion, per predecessor (`build/r77/reps.py`):

| helper | more representatives per predecessor |
| --- | --- |
| H0 `unpackVertex(reinterpret_cast<const short*>(&s_pos[i]))` (form 124) | 0 |
| H1 `&reinterpret_cast<const short*>(s_pos)[i * 3]` (as `GetHeightmapPosition`) | 0 |
| H2 `&(&s_pos->x)[i * 3]`, H5, H7 | 0 |
| H4 `unpackVertex(&s_pos[i].x)`, H6 `const HeightmapVertex* v = &s_pos[i]; unpackVertex(&v->x)` | 5 (`mult 6`, `pointer_plus`, `component_ref x`, the conversion, `mult 4`) |
| H3 by reference, `v.x * 4, v.y * 4, v.z` | 9 |

The chain of expressions that PRE translates stops at the address of something that is not invariant (`&s_heightmapPosition->x` in form 124). The function has two full predecessors, so the totals a helper can give are 0, 10 or 18 names in front of `first.X`. **(B) needs 4 or 5** (stack of form 124 behind the index chain: 522, 520, 518, 5, 8, 186, 189, 460, 459, 458, 457, 455; the PHI of X must be below 305 and that of Y above 308), and with 10 the pair of X would be 457/455 or later. No helper spelling reaches 4 or 5, and every helper change also changes the stack itself (form 125), so no further form could be justified by calculation; the remaining five attempts were not used.

Where form 124's stack comes from (`build/r41/use44.py r124` and the vrp1 dump): 522, 520 and 518 are the PHIs of the three scalarised members of the temporary `D.14272/3/4` at the head of the triangle loop, 5 and 8 are `found` and the result of the scan's condition, 186 and 189 the zero PHIs of `edge` and `corner`, 460 to 455 the PHIs of `edge2`, `edge1` and the same temporary one level out. All are released by `dce1`. So the low names in the stack are those of the scan (`found`, the condition) and of the two counters; a scan that leaves one or two names more or fewer there moves X and Y by half a pair, which is what the 4 or 5 asks for.

### State after round 77 and next steps

Attempts: 1 this visit (form 125), 125 in total. Snippets that hold nothing of the function's body: 2 (`sn1`, `sn2`; `sn2` compiled twice). Unchanged rebuild for dumps: 1 (`r125d`). Best form is still form 124 (650 bytes different, 821 of 835 lines). Source and configuration are unchanged.

1. (A) is a question of classes, now measured: the order needed (`first.Z`, `third.Y`, `first.Y`, `first.X`) appears as soon as the heights are converted one inlining level deeper than X and Y, but the vertex code must not reach the early passes. Open: a height that becomes a variable of a late pass (PRE, phiprop or out-of-SSA give the youngest variables), for example through a second partition of its root, with the helper unchanged.
2. (B) without `firstY`: the count of names in front of `first.X` must rise by 4 or 5. Helpers give only 0, 10 or 18. The names that could give 4 or 5 are those of the scan and of the temporaries of the triangle block released by `dce1`; list the scan spellings of `build/r73/scans3.py` by the number of names `dce1` releases (the dumps of the forms already compiled suffice, no new compile) before spending an attempt.
3. Do not repeat: vertices by reference with all conversions in the caller (form 125).

## Round 78 (r78-w2): block divisions, and the vertices converted in the caller through a pointer

Form 124 and form 125 were rebuilt unchanged with `-fdump-tree-pre-details` (`build/r41/r124d`, `r125d`; no attempts). Scripts: `build/r78`.

### (1) Division of the triangle block (`build/r78/divs.py`, `divs2.py`)

`divs.py` holds every reference of the nine values and the differences at retail's offsets and gives the slots by first fit over (sum, pseudo number) behind the sets of `pointA$x` (24), `edge` (28), `pointA$y` (36) and the copy of `m_infos` (44). Every weight from 1 to 4 for each part was tried.
- One division point: no hit, at any of the 21 places. The coordinator's idea does not hold with one point.
- Two points: 213 hits over all places. At statement boundaries every hit needs one point **inside an argument list**: between the conversions of Y and Z of the first vertex, or between the Y and the Z component of the cross product. The same holds for every hit with three and four points at such boundaries.
- Reason: X, Y and Z of one vertex have their references in the same statements, so a point between statements gives them the same sum, and the pseudo number decides again (`first.Z`, then `first.Y`, which then takes slot 28). A folded test cannot stand inside an argument list, so sums are closed for (A). The order of the variables has to give it.

### Form 125 read again

- Its triangle registers (round 77, reason 1) are the picture of forms 91, 97 and 118, which also have both PHIs of `first.X` and `first.Y` high. So they need not come from the inlining class of the address code.
- The block of each vertex is split by the label of the inlined constructor (`<L73>`), which the late helpers do not leave; that alone moves the three stores (0x10a). `first.set(x, y, z)` leaves no label (snippet `build/r78/sn3.cpp`, no attempt).
- The 18 more representatives come from the reference. With `const short*` from a `reinterpret_cast` the snippet has none (35 against 53) and the same order of the variables: `third.Z`, `second.Z`, `first.Z`, then `third.Y` ... `first.Y`, `first.X`.

### Prediction for form 126 (written before the compile)

Form 126 is form 124 with the three vertices as `const short* const a = cornerShorts(...); first.set(a[0] * 4, a[1] * 4, vertexHeight(a));` (`vertexHeight` and the address helpers are small inline functions), and without the steering local `firstY` (source `build/r41/r126.cpp`). It is not form 125: no reference, no constructor, no representatives through the PHI of `corner`.
Profile as form 124. Variables in the order `first.Z`, `third.Y`, `first.Y`, `first.X`: slots 24 and 28 of the triangle block as retail if `pointA$x` and `edge` keep theirs. PRE: 57 representatives and the order X, Y, Z. The names are not calculable (the three temporaries of the assignments are gone, and early names do not reach the free list); in form 125's list X would need place 76 or 77 for its load. I expect the names wrong at first; the dump gives the list from which the count is made.

### Form 126 (attempt 126) and the prediction for form 127

Form 126: 1,884 bytes, 1,131 different, 653 of 835 lines equal; block frequencies and block count are form 124's (no label at the vertices). As calculated: 57 representatives, PRE's order X, Y, Z without `firstY`. The names are wrong, but close:
- `first.X` 484 with PHI 486, `first.Y` 488 with PHI 489; the loads of `second.X` and `second.Y` are 382 and 385, so both PHIs are high.
- The list from the place of the index chain on: 309, 308, 326, 328, 329, 332, 333, 335, 336, 338, 339 (11 names of the chain), 484, 486, 488, 489, 492, 494, 496, ... The low names end at 339, directly in front of `first.X`. **Two names more on top of the list give X a low PHI and Y a high one** (X 336/338, Y 339/484). Three give X 335/336 and Y 338/339, both low.

Form 127 is form 126 with the position of the body written from the point again, as West Coast Hustle's source has it: `definition.position.x = pointA.x / 100.0f; definition.position.y = pointA.y / 100.0f;` in place of `definition.position = position;` (source `build/r41/r127.cpp`). Round 63 read that this pair releases two names on top (`dce2`), and the table of round 62 has no difference in code for it.
Prediction: `first.X` 336 with PHI 338, `first.Y` 339 with PHI 484; then the latch has the order X, Y, Z and loads the address of `first` twice (0x404 to 0x410), the triangle loop has retail's registers, and slots 24 and 28 of the triangle block follow from the variable order. The profile stays.

### Form 127 (attempt 127): exact

1,884 bytes, 0 different, 835 of 835 lines equal. The list has the two names more: `first.X` 342 with PHI 343, `first.Y` 488 with PHI 490 (the loads of `second` moved by four as well). Everything that round 76 had left follows: the latch (0x404 to 0x410) and slots 24 and 28 of the triangle block. See the update at the top.
