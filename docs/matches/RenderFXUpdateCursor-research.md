# RenderFX::UpdateCursor

## Update 2026-12-26 (r45-w7): artificial source removed, still exact

Five changed forms were compiled, with dumps, and compared with the matched object section by section. The landed form is C4. The linked unit
`tu-menufx` is exact with it (136 symbols).

| Form | Change to the matched source | Result |
| --- | --- | --- |
| C1 | Guard as two late helpers without `trace` (`isActive` calls `canTakeInput`), literal scales | block order of the guard wrong, 2412 bytes; event 10 compare turned round |
| C2 | No `testCursor`, literal scales, `smart_ptr` for `CursorReference` (its destructor reads the pointer into a local) | `UpdateCursor` exact, `UpdateInput` changed |
| C3 | No `testCursor`, literal scales, `CursorReference` kept | only the event 10 compare is turned round |
| C4 | As C2 with the unchanged `smart_ptr`; the reference in `UpdateInput` is a `smart_ptr<const character>` | whole unit exact |
| C5 | As C4, `matrix` as `float m_[2][3]`, `\|\|` in the hover test | only `UpdateCursor` changed, 2396 bytes, both changes visible |

Removed:

- **`testCursor`.** `isActive` contains a call and its template is `extern`, so GCC inlines it late without the function pointer.
- **The scales read from the matrix.** They only added two released SSA names (44 and 45) in front of the ones that PRE takes for `second` and `first`.
  With `smart_ptr` the late inlined destructors give such names too, `second` gets 634 and `first` 427 (C4), and the literals 1.0f are exact.
- **`CursorReference`.** `UpdateCursor` is exact with the ordinary `smart_ptr<character>`. The cause was only in `UpdateInput`: the early inliner
  adds 2 instructions for each destructor call in the unit and saves about 14 for the function itself. `~Controller` has 5 calls, `UpdateInput` 2 and `UpdateCursor` 4,
  which is too many. `UpdateInput` now has its own instantiation, `smart_ptr<const character>`. This is inferred too, but it needs no class of its own.

Still needed:

- **`trace` and `CursorTrace`.** The block simulator gives retail's order only if the way on after the test of `enabled` has 39 to 49 percent
  (29, 50, 55, 61 and 71 percent fail, with several estimates for the later tests). One `if` in the function gives 50 percent, and so does an ordinary inline member,
  because GCC inlines it before it estimates the branches (seen in C1, where both helpers were inlined early). An early return alone gives 61 and
  a call alone 29. Only both together, in a helper that is inlined late, give 39. A second helper in place of the empty `trace` is too small to be inlined late.
- **`|` in the hover test.** With `||` a third test of `ignoresHover` stays (`cmp r1, #0`), as in form 32. Without the second use of `ignoresHover` the inverted bit is folded (form 31, not repeated).
- **Rows of `matrix` as structs.** With `float[2][3]` the loads and stores of the first matrix and of `inverse` are scheduled differently
  (+0x9a to +0xa0, +0xb4, +0xe8, +0x122, +0x484, +0x4b8). No other function of the unit depends on it.
- **`isDown`.** Not tested again.

A lead that was not followed: retail probably had `smart_ptr<character>` in `UpdateInput` as well. Then its destructor is inlined late there, the frequencies rise
(the block with the weights has 278 instead of 195), and the named bools of the matched `UpdateInput`, which are inferred, may be the wrong model.

## Update 2026-12-26 (r44-w6): matched

The function (0x3b403c, 2392 bytes) is selected in `tu-menufx` and exact in the linked unit, with attempt 48 (6 in this visit).
The rest of this file is the history of the earlier attempts; the saved source and patches it names have been removed and
are in the history of this branch, last in commit 8fbb9c2e.

| Attempt | Change | Size | Aligned rows that differ | Differing bytes outside relocations |
| ---: | --- | ---: | ---: | ---: |
| 43 | `pressed`, `released` and `moved` as joined conditions with plain operands; early return for a missing context in the guard | 2408 | 452 | 1823 |
| 44 | 43 with the operands read through the inline `isDown()` | 2392 | 75 | 1153 |
| 45 | 44 with locals `x` and `y`, `second` read first in the event 10 test, first matrix from a helper by value | 2352 | 523 | 1868 |
| 46 | 45 without the helper, rows of `matrix` as structs | 2392 | 41 | 1123 |
| 47 | 46 with a plain `inverse` instead of placement new, event 10 test as `second != first` | 2392 | 41 | 1123 |
| 48 | 47 with the scales read back from the identity matrix | 2392 | 32 | 0 |

The 32 rows of attempt 48 are relocated fields and literal pool words, which the object comparison does not resolve. The first
build of 46 stopped at a declaration error (`UpdateInput` indexes the matrix too) and is not counted separately.

- **Button flags.** With plain operands GCC joins `a && b` into `&` and the branches are lost. Through an inline function they stay,
  and the false block of `pressed` is threaded in `vrp1` and `dom1`. This gives the block frequencies that the two `released`
  blocks and the merged `add_ref` calls need. The early return for the context raises the frequency of the path after it.
- **Slots of x and y.** Both have the same frequency, so the lower pseudo register gets the first slot. `x` is declared before `y`.
- **First matrix.** With `float m_[2][3]` the alias information of each access names the local variable, and the stores are scheduled
  differently. With an array of row structs the base is unknown, as retail's order needs, and 1.0 is still folded.
- **Event 10 test.** GCC orders the operands of `first != second` by the numbers of its temporaries. In attempt 47 PRE gave
  `second` 642 and `first` 646, in attempt 48 `first` 262 and `second` 638, and only the second order gives retail's compare.
- **Placement new for `inverse`** has no effect any more: 46 and 47 have the same differing bytes. It was removed.

Inferred, because retail shows only their effect: `CursorReference`, `trace`, `CursorTrace` and `testCursor`, `isDown`, the row
struct of `matrix`, the `|` in the hover test, and the two scales read from the matrix. The last one is the weakest: it was
chosen only for the numbering of the temporaries, and the original source most likely had another cause for it. No attempt was
left to test whether the older ones (`CursorReference`, the trace helpers, the `|`) are still needed.

## Earlier attempts

- Symbol: `_ZN8RenderFX12UpdateCursorERNS_6CursorEi`, retail 0x3b403c, 2392 bytes.
- Source (removed after the match): `RenderFXUpdateCursor.cpp`, a fragment for `src/game/rendering/menufx.cpp`.
- Attempts: 42 (6 in the first visit, 6, 4 and 4 on 2026-12-25, 3, 5, 2, 6 and 6 on 2026-12-26). Parked. Start from attempt 42
  (`RenderFXUpdateCursor-attempt42.patch`) and read "Round 43". The older saved forms are attempt 34
  (`RenderFXUpdateCursor-attempt34.patch`), attempt 14
  (`RenderFXUpdateCursor-attempt14.patch`), attempt 21 (`RenderFXUpdateCursor-attempt21.patch`) and attempt 27
  (`RenderFXUpdateCursor-attempt27.patch`), all against `menufx.cpp` with the matched `UpdateInput`. The start of round 42 was attempt 29
  (`RenderFXUpdateCursor-attempt29.patch`), which has the bytes of 27 and keeps `UpdateInput` exact.
- The fragment is form 6: 2428 bytes, `non_reloc_diff=1822` (`tryunit --measure`). Most of that
  count comes from block placement; the operations and the calls follow retail.

Class changes the fragment needs in menufx.cpp:

- `RenderFX::Cursor` is `{float x, y, rotation; int buttons;}`. Its constructor assigns y, x, rotation, buttons, and
  `Controller` starts with `Cursor last` in place of `Vec3 position; int unknown12`. The `RenderFX` constructors stay
  exact with this.
- `RenderFX::Event` has no union: the payload is a plain struct. With a union GCC never shares the stack slots of
  two events. Without it the frame has the two slots of retail (sp+116 and sp+412). `Event` must stay without a
  constructor, because an empty one breaks `RenderFX::Update`.
- `gameswf::root` has the movie at +16, the mouse point at +72 and the controller index at +80, plus
  `set_mouse` (y first, then x), `screen_to_logical(point&)` and `notify_mouse_state(int, int, int)`.
- `gameswf::character` has `get_topmost_mouse_entity(float, float)` in vtable slot 26 (+104), `set_matrix` and
  `get_world_matrix`; `matrix` has `concatenate_translation`, `set_scale_rotation` and `transform(point*, const point&)`.
- Strings: "pressed" 0x5c81b8, "released" 0x5c81c0, "clicked" 0x5c81b0.

Forms:

| # | Change | Size | non_reloc_diff |
| --- | --- | ---: | ---: |
| 1 | Event built by a constructor, last cursor through a reference | 2360 | 1958 |
| 2 | One function-level event | 2348 | 1880 |
| 3 | No union in Event, focus test split by the `fifth` pointer, press and release tests inverted | 2376 | 1944 |
| 4 | Inline event helper, `!cursor.buttons` first, `animated` set in steps | 2380 | 1918 |
| 5 | `Cursor last` member, `released` set by a branch, context arm first | 2404 | 1853 |
| 6 | Constructor and point store order, `add_ref` through a const pointer, press test inverted back | 2428 | 1822 |

What is settled: the prologue and the copy of the cursor match up to +0x58, the release-outside event comes before the
release event in the source (this gives the retail stack slots), and the hover test keeps its own bool, as retail has
`lsrs; movs #1; eors`.

Open:

- `target` is kept twice (a register and a stack slot), because PRE hoists the cast to `ref_counted*` that the
  constructor and the destructor share. Retail keeps one stack slot.
- The stack slots of x and y are swapped.
- Retail places the pressed arm's `ResetFocus` inline and lets the last arm jump to it; GCC keeps the last arm's copy here.
- Form 3 is the only one that places the roll-over and drag-out events at the end, as retail does.

## Update 2026-12-25 (r29-w3): attempts 7 to 12, parked

The measure below is a listing diff that aligns equal instructions, so it is not comparable with the
`non_reloc_diff` column above. "Differing" counts listing lines, "equal" counts aligned equal instructions.

| # | Change | Size | Differing | Equal |
| --- | --- | ---: | ---: | ---: |
| 7 | One `smart_ptr` built from a pointer ternary, hover test accumulated in one bool | 2408 | 927 | 501 |
| 8 | `character` derives from a real polymorphic `ref_counted`, two constructors in the ternary, split guard, `bool active` in the press arm | 2408 | 1207 | 390 |
| 9 | As 8 with one joined guard, `released = true; if (lastButtons == 0) released = false;` | 2424 | 993 | 459 |
| 10 | Three `const bool` flag expressions, guard in two statements, `float y, x;` | 2412 | 837 | 513 |
| 11 | As 10 with the flags set in one `if (!cursor.buttons)` | 2424 | 905 | 468 |
| 12 | As 11 with an inline `isEnabled()` accessor in the first guard | 2416 | 954 | 486 |

Causes confirmed from the dumps (none is proved by a match):

- **Two copies of `target`.** With a view where `character` does not derive from `ref_counted`, the cast on the
  null edge folds to constant 0 and two copies stay. With a real base class ({vptr, reference count at +4, proxy at
  +8}) GCC keeps the conversion as an address of the base, copy propagation removes the second copy, and `target`
  has one stack slot (sp+16) as in retail. Keep this base class in later forms.
- **Slots of x and y.** Attempts 11 and 12, which declare `float y, x;` and assign x first, have the retail
  slots (x at sp+20, y at sp+24). Attempt 10 has the same declarations but y is still at sp+28.
- **Press arm.** The null test of `hit` must be near 50 percent. `bool active = hit.get() != 0;` followed by
  `if (inputBehavior & 1) active = true;` gives that.

Still different: the block order after the guard, the registers of `this` (r9 in retail) and of the index offset
(fp), and the flags. Retail sets the flags with branches in the buttons-down arm and copies the `inputBehavior & 4`
test into both arms. It places the cold blocks 0x1d0, 0x1d6 and 0x1dc before the buttons-down arm. Attempt 10
computes the flags without branches, so its lower count is not evidence for its flag source.

A simulation of the block reordering pass on the dumps gives nearly the whole retail order when the frequency after
the guard is about 1000 to 1250, the press, move-x and zero-buttons tests lean 71 percent to one side, and the second
copy of the `inputBehavior & 4` test exists before the pass. With all of these tests at 50 percent no frequency
gives that order. The simulation is only a guide.

Next: find source that creates the second `inputBehavior & 4` test before block reordering (for example the
`target` choice written in both arms, or a threaded flag), then check the estimates of the three tests. Do not
compile the forms in the tables again.

## Update 2026-12-25 (r32-w10): attempts 13 to 16, parked

The function was placed after `UpdateInput`. Attempt 10 rebuilt there has 2416 bytes, 866 differing and 603 equal lines, so
the counts below compare with 866 and not with the 837 of the table above.

| # | Change | Size | Differing | Equal |
| --- | --- | ---: | ---: | ---: |
| 13 | One nested guard around the whole body, no early returns; flags with branches; the hit test uses `x * 20.0f, y * 20.0f` and `input` is declared in the focus block | 2412 | 622 | 740 |
| 14 | As 13; `changed` set in the buttons-down arm, then `bool moved = false; if (changed) moved = true;` | 2424 | 617 | 751 |
| 15 | As 14 with early returns for `context` and bit 0x20, the zero-buttons arm first, an inferred `isAt()` helper | 2416 | 1080 | 462 |
| 16 | As 14 with only the zero-buttons arm first and `isAt()` | 2400 | 634 | 739 |

Causes, read from the dumps:

- **Registers.** The nested guard gives the retail registers at the start (r9 for the GOT offset, fp for the index offset). Early returns lose them again (15).
- **Flags.** The retail flag blocks appear when a bool is tested after the arms have joined, because the first VRP pass threads that jump. Attempt 14 has
  the same flag blocks as retail, and the second test of `inputBehavior & 4` now comes from block duplication, as in retail.
  Attempts 15 and 16 lose this: with `isAt()` the bool is no longer threaded into separate moved and not-moved blocks.
- **Edge of the y comparison.** `ce1` moves `released = 0` in front of the comparison when the edge for an equal y has 50 percent or more. Retail has a
  separate cold block at +0x660, so that edge is below 50 percent. Early returns in an inline helper do not change the estimate here: both
  comparisons of `isAt()` stay at 50 percent.
- **Return block at +0x156.** It follows the test of `enabled` directly, so the way to the return must be more probable than the way on. Ours has
  50/50 with the nested guard and 39/61 with early returns. A `return` at the end of the nested block does not help, because it is merged with the exit.
- **Frequency after the guard.** The simulation needs about 1000 to 1430. Attempt 15 has 1303 through `hasInputBehavior(0x20)`, attempt 14 has 2378.
- The stack slots of x, y and the last cursor are sorted by use frequency and should follow from the points above.

The class changes of the patch also change the matched `RenderFX::UpdateInput` (same size, other registers and one reversed comparison). All other
functions of the unit keep their bytes. A match therefore needs class declarations that serve both functions.

Next: find source for a test of `enabled` that leans to the return, and for a nonzero-buttons arm below 50 percent. Neither has a known natural form.

## Round 33 (r33-w3, no new attempt, 16 in total)

Form 14 was rebuilt unchanged from the patch on today's `menufx.cpp`: 2424 of 2392 bytes, 1807 differing bytes without relocations.

**Call targets.** Retail has 74 calls that the check can name, ours has 76. No callee is wrong. `SendEvent` is called 11 times instead of 10 and
`ref_counted::add_ref` 5 times instead of 4. Both surplus calls are tail merges that GCC does only in retail:

- The arm for a moved cursor (event 5) jumps into the arm for a press at +0x560, so both share the last stores, `SendEvent` and the assignment of `fifth`.
  Ours merges only the assignment, because the two arms hold the event address and the zero in different registers.
- The two copies of the `target` choice share one `add_ref` block at +0x23c. Ours keeps a separate one for `context`.

Both should follow once the registers and the block order agree. They are no separate source question.

**Estimates of the guard and the flags, checked against the tool list of round 33.** The open points are the ones of round 32.

- Test of `enabled` (+0x152): 50 percent now. Retail places the return block directly behind it, so the way on must be at 45 percent or less. An
  early return gives 61 percent for the way on, also inside a helper. Redundant tests, two statements instead of `else`, and a joined bool leave this first test at 50.
  A comparison with a constant or with `> 0` is excluded, because retail tests the byte against zero for equality. Only the call heuristic
  (29 percent) goes in the right direction. It needs a call in the block behind the test that is inlined after the profile pass, and a small accessor is inlined before it.
- Test of `cursor.buttons`: 50 percent, and retail compares with zero for equality, so no opcode heuristic applies. Neither arm starts with a call or a return.
- The order of cases, constructor labels and class arguments by value have no place in these blocks.

Next: a condition on `context` that is a real call at the profile pass (a helper with three or more callers in the file or above the inline limit) and leaves only the load and the
test. Then the declarations have to serve `UpdateInput` as well, which is matched with a `ref_counted` without base conversion.

## Round 34 (2026-12-25, r34-w3): how the two counts of form 14 were made, no new attempt, 16 in total

Form 14 was rebuilt unchanged from the patch: 2424 of 2392 bytes. The numbers 617 and 1807 describe this same object and measure different things:

- **1807** (round 33) counts bytes. Both functions are compared position by position, and bytes under a relocation are left out. After the first
  block that is longer or stands elsewhere nearly every later byte counts as different. The rebuild gives 1807 again (2108 with relocations).
- **617** (round 32) counts lines of the disassembly after equal instructions are aligned, so a moved or longer block counts only once. Counted
  again with another script that ignores branch targets and literal offsets: 608 differing lines, and 751 equal ones, the same number of
  equal lines as in round 32. The nine lines of difference come from how the two scripts pair unequal blocks.

Use the aligned lines to compare forms with each other, and the bytes only as the test for a match. The table of the first visit
(`non_reloc_diff`) belongs to the byte count, the tables of attempts 7 to 16 to the aligned lines.

The open causes are those of round 33. The findings of this round do not change them: a null check inside a helper that returns its argument
removes the call estimate from a test, but the test of `enabled` needs a call estimate added, and its operand is a byte. No form was justified.

## Round 35 (r35-w2): form 14 rebuilt from the patch with dumps, no new attempt, 16 in total

2424 of 2392 bytes, 1807 differing bytes without relocations, the same as in rounds 33 and 34. The call targets are as in round 33: 76 calls against 74, with one `SendEvent`
and one `add_ref` too many, and no wrong callee.

The profile dump shows why no form is justified for the two estimates that are still open:

- The test of `enabled` is block 12: 50 percent, "no prediction heuristics". One successor only loads and tests `context`, the other only sets the joined bool. So there is no call, return,
  loop exit, pointer or constant comparison that an estimate could use. The way on must be at 45 percent or less. An early return gives 61.
  Only a call in the block that tests `context` would lower it, and retail has a plain load there (+0x178).
- The test of `cursor.buttons` is block 18, also 50 percent without a heuristic. Retail has the same operations in both arms as form 14, and neither arm starts with a call.
- The two results of `SpawnZone::spawn` in this round were checked. A `while` that runs once only removes the early-return estimate, which the nested guard has removed already.
  A label or a statement in front of a call only removes a call estimate, and here one would have to be added.
- The SSA name and stack slot findings do not apply yet. The slots of x, y and the last cursor follow the use frequencies, which depend on the two estimates above.

## Round 36 (r36-w7): attempts 17 to 20, parked, 20 in total

All four forms start from form 14 (2424 bytes, 1807 differing bytes, 928 of 1101 retail instructions aligned by opcode). They use an empty
function that is declared `extern template` and called through a function pointer parameter. GCC counts it as a call when it estimates the
branches and inlines it afterwards, so it leaves no code. It is inferred from the estimates only. None of the forms is better than form 14, so the patch stays.

| # | Change | Size | Differing bytes | Aligned by opcode |
| --- | --- | ---: | ---: | ---: |
| 17 | Early return for `enabled` with an empty call behind it (way on 39 percent), empty calls in the nonzero-buttons arm, the equal-y arm and at `released = true` | 2364 | 1954 | 721 |
| 18 | As 17 with the zero-buttons arm first and a nested test of `context` | 2412 | 1858 | 761 |
| 19 | Arms of 18, guard of 17, empty call in the `inputBehavior & 4` arm of the target choice | 2368 | 1897 | 710 |
| 20 | Joined guard of form 14 with an empty call before `fourth.get()`, arms of 19, empty call in the `inputBehavior & 1` arm | 2416 | 1858 | 905 |

What the forms show:

- **Registers.** The early return for `enabled` puts `this` in r5 and the GOT pointer in r4 (17, 18, 19), retail has them the other way round. The joined guard keeps the
  retail registers (14, 20). This confirms the result of attempt 15.
- **Cold `released = 0` block.** With the zero-buttons arm written first the block is directly in front of the join and is not moved in front of the comparison.
  Attempt 18 has it as a separate cold block, as retail does.
- **Frequency after the guard.** 927 in 17 and 19, 1303 in 18, 2378 in 14 and 20. The two forms with 927 also have a smaller frame (0x2c4 in 17, retail 0x2cc) and the cursor in r8.
- **Test of `enabled`.** In the simulation of block reordering the way on must have about 34 to 45 percent. 29 percent, which an empty call in a joined guard would give, places the
  two blocks of the index choice in front of the test of `context`. 50 percent places the return block too late. 39 percent needs an early return, and that loses the registers.
- **Duplicated `inputBehavior & 4` test.** Retail has this test behind both button arms. With the graph of attempt 20 a grid and a random search over the other estimates
  gave no order with both copies in the retail places.

Tools checked against the open estimates: the late inlined call (39 percent through call and early return, 29 percent alone, both described above), a redundant test that is removed late (`enabled`
is a byte that is compared with zero, so the pointer estimate does not apply), and a named `bool` condition (form 14 has one already, it leaves the first test at 50 percent).

Next: a source of 34 to 45 percent for the test of `enabled` inside the joined guard, without an early return. No known estimate gives it. Do not compile the forms in the tables again.

## Round 37 (2026-12-26, r37-w7): attempts 21 to 23, parked, 23 in total

Form 14 was rebuilt unchanged with dumps (2424 bytes). "Lines" counts the listing lines that differ after alignment, by a new script, so compare it only within this table.

| # | Change | Size | Lines |
| --- | --- | ---: | ---: |
| 14 | Base | 2424 | 620 |
| 21 | Flag arms of form 18. The whole guard is an inferred helper `isActive(movie, index)` that is inlined late, returns false for a disabled controller and has the empty call behind that test | 2436 | 612 |
| 22 | As 21, but the helper only tests `enabled`; `context` and the bit 0x20 are two nested tests in the function | 2416 | 729 |
| 23 | As 22 with `context` and the bit 0x20 in one joined test | 2416 | 675 |

What the forms show:

- **Test of `enabled`: solved.** The open point of rounds 32 to 36 was a source of 34 to 45 percent without an early return in the function itself. An early return and a call inside a helper that is inlined late give
  39 percent. All three forms have the return block directly behind the test, as retail does at +0x156. In form 21 the test is inverted (`eors`), because `!enabled` is kept as a bool. A test of
  `enabled` with the return of false at the end does not have this (22, 23).
- **Registers of `this` and the GOT base: explained.** Both are pushed last by the allocator, and the one with the higher sum of block frequencies over its uses gets r4. Retail has `this` in r4. The sums
  are 8489 against 7018 in form 21, 6888 against 7011 in form 22 and 7063 against 7012 in form 23, and only form 22 has them exchanged. Forms 15 and 17 to 19 fit this too: they have 927 to 1303 behind
  the guard. So the low frequency is the likely cause there, and not the early return itself (their sums were not calculated).
- **Frequency behind the guard.** The registers need about 1400 or more. The block order needs less than 1432, because retail ends the trace at +0x1ce, where the way on has 35 percent of this frequency and must
  stay below 500. Form 22 has 1303 and form 23 has 1451, so both miss this window narrowly. In form 21 only the first block has a lower frequency (1163) and the rest keeps 2378. The window assumes 50 percent for the test of
  `inputBehavior & 4` and the estimates of form 23 in the event arms.
- **Gangstar: West Coast Hustle** has an exact match of its `UpdateCursor` (2012 bytes). Its guard, flag arms and event order are different, and it is held by many steering statements that are tuned to that function. Its
  document names none that would give the missing estimate here.

Still different: the second copy of the `inputBehavior & 4` test, the cold blocks +0x1d0 to +0x1e2 in front of the arm for pressed buttons, the slots of x and y (exchanged in 22 and 23), and r8, r9 and sl. The class
changes still break the matched `UpdateInput`.

Tools checked: a late helper with an early return (used), the empty late call (used in the flag arms), a joined `bool` (22 against 23), and a redundant test (it lowers in steps of one half or more, which leaves the window).

Next: a guard with a frequency of 1400 to 1430 behind it, with the helper of form 22 for `enabled`. Do not compile the forms in the tables again.

## Round 38 (2026-12-26, r38-w5): form 21 rebuilt with dumps, no new attempt, 23 in total

Form 21 was rebuilt unchanged from the patch: 2436 of 2392 bytes, 1849 differing bytes outside relocations, 644 lines with this round's script. The block order simulator reproduces every function of the unit that it can read (84),
this one included.

**The frequencies of forms 22 and 23 can be calculated.** The first test (`index`) leaves 6100. The test of the helper's result with an early return leaves 61% of that, 3721. Then:

- form 23: one joined test in front of the body, a call and an early return together: 39%, 1451 (measured 1451);
- form 22: null test of `context` with an early return 89.9%, then 39%: 1304 (measured 1303).

This reading is inferred from the two measured values, because the dumps of 22 and 23 were not kept. The window of 1400 to 1430 needs 37.6 to 38.4% behind the 3721. Calculated for the other ways to write the two tests (not compiled):

| `context` | bit 0x20 and `fourth` | Frequency |
| --- | --- | ---: |
| 89.9%, early return | two separate tests: 29% for the bit (the body starts with a call), 21.6% for `fourth` with an early return | 1483 |
| 85%, no early return | the same | 1403 |
| 89.9%, early return | the same, `fourth` without an early return (15%) | 1326 |
| 85%, no early return | joined, 71% instead of 39%, and a helper result with 39% | 1436 |

Only 1403 is inside, at its lower end. The register sums of round 37 (7063 against 7012 at 1451, 6888 against 7011 at 1303) give about 7006 against 7012 at 1403, so `this` and the GOT base would probably still be exchanged. The form also needs a null test
of `context` whose way out does not lead straight to the return block, and no natural source for that is known. Other factors for the first test (50, 71%) and for the helper's result (29, 39, 50, 71%) gave no value inside the window with a
consistent set of estimates.

**Block order.** The simulator was run on form 21 with all blocks behind the guard scaled to 1451, 1430, 1415, 1403, 1303, 1163 and 1000. None of these gives retail's order, and none creates the second `inputBehavior & 4` test. The first trace always
runs on from the `context` choice into its `add_ref` (blocks 25, 26, 29). In retail the two `add_ref` blocks are already one, so the trace ends at +0x1ce. The frequency alone is therefore not enough: the
two `add_ref` calls must merge before the blocks are reordered, which needs the same register or slot for `target` in both arms.

Tools checked: late helper with an early return and the empty late call (used), joined and nested tests (table), pointer, call, opcode and early return estimates (table), and a redundant test (steps of one half or more, round 37).

Why they do not merge in form 21 (block dump): the arm for the root loads the pointer into r3, stores it at sp+16 and has `mov r0, r3` in front of the call. The arm for `context` loads it into r0, so its call block has no move and is a
different block. Retail uses r3 in both arms (+0x1c6, +0x232) and has the move once at +0x23c. This is the choice of a reload register for the spilled `target`.

Next step: get r3 for the reload in the `context` arm. Reload hands out its registers in source order, so a further reload in front of this arm, or the other order of the two arms, would shift it (not compiled). A call or test
that is written twice and joined after reload shifts it too (findings of round 37). The second `inputBehavior & 4` test probably depends on the same merge. The class changes still have to be
reconciled with the matched `UpdateInput`.

## Round 39 (2026-12-26, r39-w1): attempts 24 to 28, parked, 28 in total

Form 21 was taken from the dumps of round 38 (same source, 2436 bytes, 644 lines). "Lines" is the aligned count of round 38's script.

| # | Change | Size | Bytes | Lines |
| --- | --- | ---: | ---: | ---: |
| 21 | Base | 2436 | 1849 | 644 |
| 24 | As 21, `if (!testCursor(...)) return;` in place of the nested guard | 2436 | 1849 | 644 |
| 25 | As 21 with a volatile store through `cursor` in the guard, between the test of bit 0x20 and `fourth`. A diagnostic, not a candidate: retail has no such store | 2432 | 1847 | 609 |
| 26 | As 21, buttons-down arm first, the test of `inputBehavior & 4` written in the moved and the not-moved arm, focus arms exchanged | 2444 | 1856 | 642 |
| 27 | As 21, the helper tests `if (enabled) {...} return false;`, focus arms exchanged (empty `fifth` first) | 2416 | 1831 | 640 |
| 28 | As 27, the bit 0x10 through a helper that is inlined late | 2416 | 1831 | 646 |

**The reload registers explain most of the register differences up to the hover test, and one missing reload is the cause.** Reload hands out r0, r1, r2, r3, r6 in turn, in the order of the
instruction chain, and leaves out registers that the instruction itself uses. The scratch register of a bit test takes a turn too. Up to the test of bit 0x20 (r1) form 21 has the turns of retail. From the load of `lastButtons` on,
retail is exactly one turn ahead:

| Place | Form 21 | Form 25 | Retail |
| --- | --- | --- | --- |
| load of `lastButtons`, buttons up | r2 | r3 | r3 (+0x1ac) |
| `released = 1`, `pressed = 0` | r3, r6 | r6, r0 | r6, r0 (+0x610) |
| both 0 | r0 | r1 | r1 (+0x1b4) |
| `pressed = !lastButtons`: result, operand | r1, r2 | r2, r6 | r2, r6 (+0x1fc) |
| `cursor` for the two comparisons | r3, r6 | r1, r2 | r1, r2 |
| `released = 0`, `moved = 0` | r0, r1 | r3, r6 | r3, r6 (+0x660, +0x1be) |
| `released = 0`, `moved = 1` | r2, r3 | r0, r1 | r0, r1 (+0x226) |
| scratch of the `inputBehavior & 4` test | r6 | r2 | r2 (+0x1c2) |
| `target` from `context` | r0 | r3 | r3 (+0x1c6) |

Form 25 has one additional reload in the guard, and all of these registers become retail's. The two `add_ref` calls of `target` then merge, as retail has at +0x23c. So the merge is not a separate question. What is missing
is something in the source that needs one reload between the test of bit 0x20 and the load of `lastButtons` (in chain order) and leaves no code. It was not found. The block order was still not
retail's in form 25: the arm for the root stays in front of the `context` arm, and there is still one copy of the `inputBehavior & 4` test.

**Test of `enabled`.** `if (!enabled) return false;` in the helper gives the inverted bool (`eors`) of form 21, because the negation of a loaded bool is not folded into the branch, and VRP turns it into an exclusive or. The positive test of form 27 gives
retail's plain `cmp r2, #0`.

**Order of the focus arms.** Retail handles the empty `fifth` first in the source: the registers at +0x298 to +0x2b8 (r1, r2, r3, r6, r1) fit only if the block at +0x68a stands in front of them in the chain. Form 27 has this order. This is
calculated from the turns.

**Hover test, still open.** Retail has the bit 0x10 as a bool that is inverted with `eors` (+0x6a0 to +0x6ac). A named bool (27) is folded by the first forward propagation pass, and a late inlined helper (28) by the second one. For a value that is loaded as a bool the negation stays,
so the source should give a bool whose definition the pass cannot see through.

The class changes still change the matched `UpdateInput` (840 of 840 bytes long, 152 differ). The other functions of the unit keep their bytes in all five forms; the static initializer was not compared.

Tools checked: reload turns (used), late helper (used for the guard and for bit 0x10), early return in the function (24, no effect), a flag test written in both arms (26, the second copy appears, but at other places than in retail).

Next step: from form 27, the missing reload in the guard and the bool of the hover test. Compare the turns first (table above) and only then the block order. The declarations for `UpdateInput` remain a separate task. Do not compile
the forms in the tables again.

## Round 41 (2026-12-26, r41-w2): forms 29 and 30

| # | Change | Size | non_reloc_diff | aligned diff lines | `UpdateInput` |
| --- | --- | ---: | ---: | ---: | --- |
| 27 | Rebuilt unchanged with dumps, not counted | 2416 | 1831 | 640 | 152 bytes differ |
| 29 | As 27, the references in `UpdateCursor` are a class of their own (`CursorReference`) | 2416 | 1831 | 640 | exact |
| 30 | As 29, the focus test accumulated in one bool (`takesFocus`) from a local copy of `inputBehavior` | 2416 | 1835 | 652 | exact |

**Why `UpdateInput` changed.** The class changes are not the cause. With them and without `UpdateCursor` the functions of the unit are exact at object level. The cause is the additional calls of
`smart_ptr<character>::~smart_ptr()` in `UpdateCursor`. The early inliner then reports a growth of 2 instructions for the destructor and no longer inlines it in `UpdateInput`. As a result `current` is not scalarised there and other SSA names
are released. In form 29 the references of `UpdateCursor` have a separate type, and `UpdateInput` is exact again with the class changes in place. `CursorReference` is inferred to steer the inliner. There is no evidence for it in retail. The other
possibility is that retail has `smart_ptr` here and `UpdateInput` needs another source form. One such form (form 27 with a named bool for bit 0x40 in `UpdateInput`) still had 151 differing bytes.
These results are from an object-level comparison. The static initializer was not compared, and no linked `tryunit` was run for forms 29 and 30.

**Missing reload in the guard, still open.** The turns fit one reload that takes r2, between the scratch register r1 of the 0x20 test and the load of `lastButtons` (r3). Hypothesis, not proven: retail computes `&controllers[index]` again for `fourth`,
and the pass after reload removes the computation because r3 already has the address. In form 27 cse1 shares the address along the path from the `enabled` test, so no reload is made. The block with the `fourth` test would need a second predecessor
that disappears before reload. No source form for this was found.

**Hover test, still open.** Form 30 does not give the `eors` either. VRP1 threads the jumps over `takesFocus`, and forwprop3 then folds the bit into the branch. So neither a named bool, a late helper nor an accumulated bool is enough.

**Other differences seen.** At +0x58 retail has x and y of the position in r1 and r2, ours in r2 and r1. The slots of x, y and `lastButtons` are sp+20, 24, 28 in retail and sp+28, 20, 24 in ours. In the matrix block retail loads x again from its slot,
which suggests another form of the inlined `matrix` constructor.

Tools checked: reload turns, tree and RTL dumps of every pass, SSA name release, object-level comparison of the unit.

Next step: from form 29, find the second predecessor for the `fourth` test, then the order of x and y at +0x58. Do not compile forms 1 to 30 again.

## Round 42 (2026-12-26, r42-w1): forms 31 to 36, parked, 36 in total

Form 29 was rebuilt unchanged first (2416 bytes, 1831 differing bytes, 640 lines, same object as in round 41; not counted). "Lines" is the aligned count of the same script; it includes calls and literals that only differ before relocation.
Differing bytes are compared at equal offsets and say little while the block order differs.

| # | Change | Size | Bytes | Lines | `UpdateInput` |
| --- | --- | ---: | ---: | ---: | --- |
| 31 | As 29. Press arm: `if (!(inputBehavior & 1) && !hit) ResetFocus(index); else {...}`. Event 10 reads `second` before `first`. Named bools for bit 0x10 and its inverse | 2384 | 1801 | 287 | exact |
| 32 | As 31, `ignoresHover` tested a second time in the third condition, `behavior` read once, `set_mouse(float, float)` | 2400 | 1818 | 278 | exact |
| 33 | As 31, `pressed` and `ignoresHover` as `int` with `||`, `position` filled y first, `set_mouse` writes x first | 2384 | 1807 | 288 | exact |
| 34 | As 33, `ignoresHover` as `bool` with `(pressed != 0) \| !ignoresHover`, the cursor position in two names, y first | 2396 | 1811 | 268 | exact |
| 35 | As 34, no `trace` calls in the button code: `if (!buttons && lastButtons) released = true; else if (buttons) pressed = !lastButtons;` and `moved = buttons && (x or y changed)` | 2404 | 1838 | 283 | exact |
| 36 | As 35, `if (!buttons) { if (lastButtons) released = true; } else pressed = !lastButtons;` | 2388 | 1823 | 214 | exact |

No unit test (`tryunit`) or linked check was made for these forms; "exact" is the object-level comparison of the unit. The static initializer was not compared.
Form 34 is the saved patch. Form 36 has the fewest differing lines and the same calls as retail (74, same targets), but it computes `released` without the branch that retail has at +0x1b0, so it is not the better model of that part.
To get form 36 from the patch, replace everything from `int pressed = 0;` up to the declaration of `target`:

```cpp
    int pressed = 0;
    bool released = false;
    if (!cursor.buttons) {
        if (lastButtons)
            released = true;
    } else {
        pressed = !lastButtons;
    }
    const bool moved = cursor.buttons && (cursor.x != lastX || cursor.y != lastY);
```

**Solved: the inverted hover bit (+0x6a0 to +0x6ac).** Form 34 has retail's instructions, up to the branch that follows from the block order. Two things are needed, both read from the dumps:

- The bool of bit 0x10 must have two uses until VRP1, otherwise forward propagation folds it into the branch (27, 28, 30, 31). VRP1 then turns `!ignoresHover` into an exclusive or, which later passes do not fold.
- The second use has to go away afterwards. In form 32 it stays as a third test. If `pressed` and `!ignoresHover` are joined in one unconditional OR, VRP1 knows on the false edge that `ignoresHover` is set and removes the second test.
  Expand splits the OR into two jumps again, so it leaves no other trace. It also explains why retail reads `inputBehavior` before the test of `pressed`.

With an `int` the front end makes this OR from `||` by itself (33), but then VRP1 leaves a comparison and the bit is folded. The written `|` of form 34 is inferred.

**Solved: the press arm.** `!(inputBehavior & 1) && !hit` with `ResetFocus` first gives retail's order of blocks and reloads there. This was calculated from the turns and accounts for most of the gain from 640 to 287 lines.

**Solved: +0x58 to +0x6a.** x and y of the position have retail's registers and order in form 34. y is loaded first, and the last use of x comes before the last use of y in RTL. The two names and the order in `set_mouse` are inferred.

**Block order: the conditions are known.** The simulator reproduces all six forms. It was then run on the blocks of form 34 with the two `add_ref` calls of `target` merged and with other frequencies. The 32 blocks from the start to the test of
`fifth`, including the second `inputBehavior & 4` test, come out in retail's order if all of these hold:

- the code behind the guard (`inputBehavior & 4` test) has a frequency of at least 2000. The copy of the test is only made if the edge to the `context` arm has 1000 or more. The window of 1400 to 1430 in rounds 37 and 38 is therefore wrong; the present 2378 fits;
- the jump on `cursor.buttons` is not predicted against the released arm (50 percent works; the `trace` call in form 34 gives 71 percent);
- the block that tests `lastButtons` has a frequency of about 690 to 930, so that both edges out of it stay below 500. A plain nested `if` gives 1189 (36), form 34 gives 1688;
- the block with `moved = 0` has a frequency of 1000 or more.

These come from a search over the frequencies and are not compiled. The third point is inconsistent with the first two in a simple `if`/`else`. So the frequency of this block must come from a test that jump threading has removed. No source for it was found.

**Missing reload in the guard, still open.** Form 36 uses one more reload in the button code for another reason, and as calculated the two `add_ref` calls then merge. That confirms that everything behind it depends on this one turn. A second reading of the same turn was not excluded: no additional reload, but
a value that is live in r2 across the test of `lastButtons` and disappears after reload. The recomputed `&controllers[index]` of round 41 looks unlikely (reasoning, not tested): the address takes three instructions, and the first two would put other values in r3, so the pass after reload could not remove them as copies.

**Still different besides that:** x is loaded again from its slot at +0xa0, where ours uses r6. The store to `m_[1][1]` just before it goes through a register, so the pass after reload may lose the slot's value there if the store has no known variable; which form of the constructor does that is not known.
The slots of x, y and `lastButtons` follow the frequencies: ours are sp+28, 20, 24 in form 34 and 24, 20, 28 in form 35; retail has 20, 24, 28. The order of `first` and `second` after event 11 (+0x6ce, +0x8da) is retail's since form 31.

Inferred source in form 34, all marked in the patch or above: `trace`, `CursorTrace` and `testCursor` (branch estimates, from earlier rounds), `CursorReference` (round 41), the unconditional OR, `cursorX` and `cursorY`.

Tools checked: reload turns (used), jump threading and VRP (used for the hover bit), order of allocation (used for x and y), block order simulator (used, valid for all forms), conditions split at expand (35: the test of `lastButtons` then stays next to the call and the chain order is wrong),
late helper and named bools (27, 28, 30, 31, fail for the hover bit), phi conversion (36: turns `released` into a value, retail has a branch).

Next step: from form 34, find a source for the button code in which the test of `lastButtons` stays in front of the `pressed` arm, keeps its branch, and gets the lower frequency through a second, threaded test of `cursor.buttons`. Then compare the turns before the block order. Do not compile forms 1 to 36 again.

## Round 43 (2026-12-26, r43-w3): forms 37 to 42, parked, 42 in total

| # | Change | Size | Bytes | Lines | `UpdateInput` |
| --- | --- | ---: | ---: | ---: | --- |
| 37 | As 34, an always-true late helper around the `lastButtons` test, both local matrices built with placement new in `unsigned int storage[6]` | 2364 | 1859 | 549 | exact |
| 38 | As 36, the same helper and `trace` calls in both arms, `moved = !released && buttons && (x or y changed)` | 2400 | 1827 | 356 | exact |
| 39 | As 38, an always-false late helper as third term of the x/y condition, matrix constructor that writes the ones as `unsigned int` through a pointer | 2408 | 1866 | 435 | exact |
| 40 | As 39 with the normal matrix constructor | 2388 | 1673 | 180 | exact |
| 41 | As 40, the constructor of both matrices writes `m_[1][1]` through a flat view (`elements`, `float values[6]`) | 2408 | 1828 | 136 | exact |
| 42 | As 41, all inline reads and writes of the two matrices go through the flat view | 2408 | 1825 | 134 | exact |

"Exact" is again the object-level comparison of the unit without the static initializer. No `tryunit` or linked check was made for these forms.
Form 42 is the saved patch and has the fewest differing lines. Form 40 has the fewest differing bytes. To get 40 from the patch, use `matrix matrix;`, `matrix inverse;`,
`concatenate_translation` and `transform` in place of `matrix(true)`, `inverse(true)`, `translate_flat` and `transform_flat`.

**Block order: solved for the first 32 blocks, with artificial source.** The simulator gives retail's order in forms 39 to 42, and retail has a branch on `lastButtons` in front of the `pressed` arm, as these forms do. The conditions of round 42 were too narrow. The corrected ones, from the simulator:

- both edges out of the `lastButtons` test below 500. Its frequency may be far below 690; it is 345 in forms 38 to 42;
- the block with `moved = 0` at 1000 or more. It is 173 in form 37, which fails. It is 1826 to 1932 in forms 38 to 42;
- the block with `moved = 1` at about 500 or more. In form 38 it has 446 and the order breaks off after it; 510 is enough in the simulator. The third term in form 39 raises it to 552;
- the frequency of the block with the `notify_mouse_state` call does not matter between 1163 and 2378.

`!released` in front of `moved` keeps the branch on `lastButtons`: `released`, `pressed` and `moved = 0` then meet in one join, so phi conversion cannot turn `released` into a value as in form 36.
The helpers `isEnabled` (always true) and `isIdle` (always false) are not evidence of retail source. They only set frequencies. Equal halves of a plain `if`/`else` give 1189 for both arms and cannot satisfy the first condition.

When jump threading redirects all edges into a join, the block that is left keeps the frequency of its first incoming edge. This is read from forms 34, 36 and 37 and not proved by a match.

**The load of x at +0xa0: cause found.** The pass after reload reuses r6 for x if the store to `m_[1][1]` has a known variable, because it then cannot overlap the spill slot. Forms 37, 39, 41 and 42 write it through a pointer or a view, and x is loaded again as in retail. Form 41 also has retail's store order in the constructor of `inverse`.
Each form fails in another place:

- 37 (placement new): the zeros of the first matrix are forwarded as constants, where retail loads them (+0xb4). The dead store pass can do this because the pointer has one definition. With a plain variable the address is shared with the other objects in the slot and has several definitions, and the loads stay.
  For `inverse`, form 37 has the same instructions as retail apart from the stack slots, including the order of the store to the slot of the first result (sp+48 in retail) and the load at +0x4b8. So that matrix is probably reached through a pointer in retail;
- 41 and 42 (view): `m_[1][1]` is no longer known to be 1.0, so there is one load and one multiplication more at +0xfa. Retail folds it. In form 42 the constructor writes through a pointer and the later reads became `VIEW_CONVERT_EXPR` of the variable, so value numbering does not connect them.

**Reload turns: still open.** The extra load in 41 and 42 moves all turns behind it, so `lastButtons` is in r0 there. Form 40 has no extra load: the `& 0x20` test is in r1 as in retail, but `lastButtons` is in r2 where retail has r3. One reload is missing between these two points, as in round 42.
Not proved, but possible: a compare with a register that holds 0 and is simplified after reload, or a copy that shares the slot of `lastButtons`.

**Also different in form 42:** the slots of x and y are swapped (24 and 20, retail 20 and 24); the `released = 1` block and the block with `released = 0` for equal x and y sit at +0x66a and +0x698 (retail +0x610 and +0x660); a compare at +0x434 that retail has at +0x6d4.

Inferred source added in form 42: `isEnabled`, `isIdle`, the additional `trace` calls, `!released` in `moved`, and the flat view with `matrix(bool)`, `translate_flat` and `transform_flat`. All of it was written to steer the compiler.

Next step: take form 40 as the base for the turns. Use placement new for `inverse` only, as in form 37. For the first matrix find a form in which the ones are folded, the zeros are loaded and the store to `m_[1][1]` has no known variable. The missing turn in front of `lastButtons` is a separate problem and decides most of the rest. Do not compile forms 1 to 42 again.
