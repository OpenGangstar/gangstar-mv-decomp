# Mission::update

Update 2026-12-25: matched in `tu-mission`, 0x2e4f58, 648 bytes, round 33, 2 attempts in that visit (15 in total).

| Form | Change | Size | Differing bytes | Result |
|---|---|---:|---:|---|
| 14 | form 13 without `s_updatePaused`; instead `if (s_textTraceLevel > 0) { setTextToPrint(currentMessage); return; }` after the switch | 644 | 392 | the early return estimate also applies, so the tail keeps 58.6 percent; 47.6 was calculated without it |
| 15 | the same test as the first one inside `isTextOver()`, with `return false` | 648 | 0 | the tail keeps 47.5 percent, which is retail's order |

- The simulator (`bbro.py` on the dumps of form 13) gives retail's order of all blocks when nothing is lost before the switch and the block at 0x1a has between
  38 and 45 percent of the frequency of the entry. The path through `fail()` already takes 8 percent, so the test in front of it must keep 41 to 48 percent.
- A `> 0` test (73 percent) on a path that contains a call (29 percent) gives 52.5 percent for that path. A `return` directly in `update()` adds the early return estimate.
  Inside the helper the path only sets the result, so that estimate does not apply.
- **Inferred source:** the static level `s_textTraceLevel` is never written. GCC removes the test and the call after the branches were estimated, and the object code has no trace
  of either. Retail proves only the block frequencies, not this statement. The helper `isTextOver()` and the integer `skipped` in case 2 are inferred too.
- `s_hudManager` is a constant pointer, as in `Mission::start` and `Mission::end`.

## Earlier notes

miami_got_generic_v1 candidate (got-tools v3.5.1). Unit flags as `side-mission-manager-update`.
The census row lists GOTOFF-rodata, RELATIVE-named and a jump table. The tools no longer block on
these. The 6-entry switch table is at 0x5bbbb8, and `CHudManager::s_hudManager` is reached through
a GOT slot.

Every case body has been reconstructed from the listing. The jump table targets are: 0 to the
tail, 1 at 0x2e4fe2, 2 at 0x2e508c, 3 at 0x2e5016, 4 at 0x2e50f2 and 5 at 0x2e4f9c.

The remaining difference is block layout:
- Retail emits `cmp #5; bls dispatch`, with the common tail (the `currentMessage`/timer check
  that calls `setTextToPrint(-1)`) as the fall-through.
- Retail lays the case bodies out in the order 5, 1, 3, 2, 4. The fail path of case 4 is
  cross-jumped into the tail's `setTextToPrint(-1)` block.
- GCC instead emits `bhi tail`, with the dispatch as the fall-through, and a different case
  order. It also duplicates the fail-path `setTextToPrint(-1)`.

The object is 652 B against 648 B retail; measure reports non_reloc_diff 402.

Attempts (5):
1. Natural case order, with `timer = duration = X`. The store order was also wrong; using
   separate `timer = X; duration = X;` statements fixed it.
2. Case labels reordered to 5, 1, 3, 2, 4 in the source.
3. `case 0:` dropped.
4. `default: break;` placed first.
5. `-fno-reorder-blocks` (644 B, still wrong).

None changed the dispatch/tail inversion. The next step is to find the source shape that makes
GCC 4.4's bb-reorder choose the tail as the hot fall-through.

### Analysis without a new form (still 5 of 6 attempts)

The draft was recompiled unchanged with `-fdump-rtl-bbro-details`.

- In the draft the dispatch block has 2639 of the entry's 5277, exactly 50%. That is the lowest value
  at which GCC 4.4 still puts it on the hot trace, so it becomes the fall-through. Retail needs it
  below 50%. In `SideMission::update` an earlier branch lowers it.
- The `goto clearText` source of West Coast Hustle's version does not give Miami's layout.
  It compiles to `bhi tail`, with the `pop` before the `setTextToPrint` call.
- In retail the branch at `timer <= 0` also has to prefer the call to `setTextToPrint`.

No source form that gives both frequencies is known, so the sixth attempt is unused. These parts
belong in the next form once one is found:

1. `static CHudManager* const` for the HUD pointer. This is meant to explain the reload into r5 at
   0x2e5140. With only this declaration changed, the object code of the unit's other functions
   stays the same.
2. `goto clearText` for the shared fail path of case 4.
3. Small inline helpers for the "blocking skipped" and "skip requested" conditions.

`got_generic suggest` only works once the layout matches. With mismatched layout it maps a relocation onto the
wrong retail instruction ("0x2e4f84: not a Thumb BL/BLX").

### Round 21 (r21-d3): cause of the remaining difference

No changed form was compiled. The attempt count stays at 5.

A model of the GCC 4.4 block reordering reproduces all 19 traces of the saved form. No complete form was found, so the last attempt was not used.

Free recheck 2026-12-25 (not counted): `MissionUpdate.cpp` in today's `Mission.cpp`: 652/648, 402 differing bytes.

### Round 29 (2026-12-25, no attempt used, total 5): parked

`static CHudManager* const s_hudManager` is now proven for this unit: `Mission::end` and `Mission::start` match only with
the const declaration. It also explains the load at 0x2e5140. PRE may move a load from const memory over calls, so it
inserts one on the path that has not loaded the pointer yet. The saved source has the const declaration now; that form was not compiled.

The const pointer does not change the frequency of the dispatch block, which is the open cause, so the last attempt was kept.
Retail's branch needs an edge to the dispatch below the threshold of `bbro`, which is half of the entry frequency.
Frequencies that join again after `if (timer > 0)` do not lower it. Next: a source reason for an earlier exit, or for a branch predictor on the range
check of the switch.

### Round 30 (r30-w3): nothing compiled, still 5 attempts

A switch in an inline function that GCC inlines after the profile pass was calculated as a way below one half. The frequencies are scaled
with truncation, so an entry of 10000 gives 9999 for the switch block, and its half is rounded back to 5000, which is exactly the threshold. It does not help.
The range check itself gets no predictor at expand, because the RTL heuristics only look at comparisons with 0, 1 and -1. Retail's order therefore
still needs a real loss of frequency before the switch, and no source for one was found.

### Round 31 (2026-12-25, r31-w7): attempts 6 to 8, 8 in total, parked

All three were compiled as a separate file with the flags of `tu-mission` and today's compiler setup. The saved source is unchanged.

| Form | Change | Size | Result |
|---|---|---:|---|
| 6 | `if ((unsigned int)state <= 5)` around the switch, no `default`, `goto clearText` in case 4 | 640 | the second range check is folded by CSE; the dispatch block still follows the check |
| 7 | `if (this)` around the switch, `goto clearText` | 644 | the test is folded before the profile, so no effect |
| 8 | saved form with an inline `isTextOver()` (`duration <= 0 \|\| timer <= 0`) at its three places | 664 | inlined before the profile, so the two tests keep their own predictions; worse |

- **What decides the tail.** `bb-reorder.c` compares the frequency of the edge, which is the frequency of the block with the range check times 50 percent, and not
  the frequency of the dispatch block. In form 6 the dispatch block has 2500 of 9999 and is still placed in line. So the block with
  `cmp r3, #5` itself must be colder than the entry.
- **How much.** The model of the pass on the numbers of form 7 puts the tail in line, as in retail, as soon as this block loses 3 of 6209 (values between were not tried).
  A much larger loss, up to 70 percent, gives the same start of the function.
- A condition between the timer update and the switch that only disappears after the profile (for example in VRP) would give this loss. No source for one is known.
- **The call at the end.** Retail prefers `setTextToPrint(-1)` over the return at 0x2a. With `goto clearText` the call has 36.65 percent, from the opcode heuristic (27) and
  the early return heuristic (61). Without the opcode heuristic it would be 61.

### Round 32 (2026-12-25, r32-w5): attempts 9 to 13, 13 in total, parked

All were compiled as a separate file with the flags of `tu-mission`. The saved source is now form 13.

| Form | Change | Size | Differing bytes | Result |
|---|---|---:|---:|---|
| 9 | saved form with `static bool s_updatePaused = false; if (s_updatePaused) return;` before the switch, and `goto clearText` in case 4 | 644 | 377 | `bls dispatch` with the tail in line, as in retail |
| 10 | form 9 with the last two tests in a helper with two returns | 644 | 377 | same as form 9; the call at the end has 31.5 percent |
| 11 | all three last tests in the helper `isTextOver()` with three returns | 644 | 317 | the first 0x38 bytes and case 5 are retail's; the call has 77.5 percent |
| 12 | form 11 with inline `blockingSkipped()` and `skipRequested()` | 624 | 353 | `blockingSkipped()` stays a real function, so retail has no such helper |
| 13 | form 11 with `const int skipped = ...; if (skipped > 0)` in case 2 (kept) | 648 | 254 | every instruction of retail, only the order of the case bodies differs |

- **A static flag that is never written.** GCC 4.4 estimates the branch in the profile pass, later finds that the variable is constant and removes the test. The object
  code has no trace of it, but the blocks behind it keep the lower frequency. This was confirmed in a small unrelated program. The flag, the helper `isTextOver()`
  and the integer `skipped` are inferred; retail does not prove any of them.
- **What is left.** Form 13 has the cases in the order 5, 4, 3, 2, 1, retail has 5, 1, 3, 2, 4. All case bodies have the same frequency, so the state of the heap in the block
  reordering pass decides.
- **The condition for retail's order.** The simulator reproduces form 13 exactly. It gives retail's order for all case bodies when the block with the
  range check is as frequent as the entry (no loss before the switch) and the block at 0x1a is colder than about 45 percent of the entry (from about 38 percent up).
  The only blocks still out of place are then the
  redraw block at 0x1f0 and the three blocks at 0x204, which have the same frequency; a redraw block that is slightly more frequent settles that too.
  With equal branch probabilities `bb-reorder.c` prefers the successor with the lower frequency, so the tail then follows the range check by itself. The earlier
  statement that the range check has to be colder than the entry is therefore only one of two ways, and not retail's.
- Next: a source reason why the tail loses about 55 percent of its frequency. A plain `if (flag) return;` after the switch leaves about 56 percent of the entry, which is too much. A
  test that takes away between 51 and 59 percent is needed there. One attempt of this round was not used.
