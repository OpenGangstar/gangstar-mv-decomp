# appPause

Update 2026-12-25: matched in `tu-android-app`, 0x372d7c, 148 bytes, round 33, 1 attempt in that visit (7 in total).

- The source is a `switch` on `type` with the cases 1, 2 and 0. Case 0 only holds a log call behind a test of a static level that is never written. GCC removes that test after the
  branches were estimated, so the case is still a separate block then and each of the four edges of the `switch` gets 25%. The type 2 block has 2500, which puts it straight after the
  main path, as the analysis below predicted. The empty case then joins the default one, so the listing compares only with 1 and 2.
- Case 0 and `s_pauseTraceLevel` are inferred. Retail only shows that the `switch` had four edges when it was estimated, not what the fourth case did.

## Earlier notes

Source: `AndroidAppPause.cpp`, on the declarations of
`src/game/app/Android_app.cpp` (unit `tu-android-app`, C linkage). Size
148/148 with the same instructions. Only the block of type 2 (the DANGER log)
is in another place: retail puts it straight after the main path, ours puts it
last, after the ResumeCount test and the IGP block.

Attempts (5 in all):

1. `if (type == 1) {...} else if (type == 2)`.
2. `switch (type)`: 156 B, the type 2 block comes first.
3. `if (type != 1) { if (type == 2) ...; return; }`: same bytes as 1.
4. `type == 1 && (count > 1 || ResumeCount > 0)`, then `else if`: same bytes
   as 1.
5. An earlier pool draft with a `switch` and a named tag array.

## Block-order analysis (r19-less; forms 2 and 4 recompiled unchanged)

The type 2 block must reach a frequency of 2000 to be placed in the second round, right after the main path.
In the `else if` forms it has 1504.

With the `switch`, all three edges are 33% and the order of the other blocks is retail's. The type 2 block
(3333) is then kept in line by the triangle rule, because twice its frequency is above that of the branch
around it (71% of 7100 = 5041). With four outgoing edges it would have 2500: 2 * 2500 is below 5041 and 2500 is above 2000,
which gives retail's order for all blocks. The listing has only the compares with 1 and 2, so
a fourth case would have to disappear after the profile pass. No natural source for that was found, and the last
attempt is unused.

## Round 20 diagnosis (r20-layout; the kept form was recompiled unchanged, no new form compiled)

Only the place of the type 2 block differs (and with it the order of the literals and the branch distances). No complete proposal.

Exact condition for retail's order, from the rules of bb-reorder: the type 2 block needs a frequency from 2000 (20% of the
entry, or it is left for round 3) up to the smaller of the type 1 block's frequency (2800 in the `if` forms, or it comes
first) and half of the frequency of the edge that skips it (or it is kept inline by the triangle rule).

Predicted frequency of the type 2 block, from the tree heuristics (opcode 28%, call 29%, early return 61%):

| Form | Test reached with | Block | Result |
| --- | --- | --- | --- |
| kept form | 7559 | 1504 | last (as measured) |
| `else if` after a nested `if` | 7200 | 1433 | last (as measured) |
| two separate `if`s | 10000 | 1990 | last, misses the threshold by 10 |
| `switch`, three edges | - | 3333 | first (as measured) |
| the condition stored in a `bool`, then `else if` | 7100 | 1413 | last |
| a `switch` with four or five edges at profile time | - | 2500 or 2000 | retail's order |
| the test without the call heuristic and without the early-return heuristic | 7200 | 2016 | retail's order |

The last two rows would match, but no source for them was found that leaves no other trace in the code. The listing
compares only with 1 and 2, and the type 2 block has a call and ends at the return. The last attempt should
not be spent on a guess. Attempts: 5, unchanged.

## r21-d19

Read again under the stop rule; nothing was compiled for this function and nothing was added to the analysis. Attempts: 5, unchanged.

Free recheck 2026-12-25 (not counted): AndroidAppPause.cpp in today's tu-android-app: 148/148, 36 differing bytes.

## Round 30 (r30-w8): saved form rebuilt with the profile dump, no new form compiled

The proposal in the appResume note (plain comparisons, no stored `bool`) is what the saved form already does, so there was nothing new to compile. A local
copy of `ResumeCount`, the other change that matched appResume, joins `count > 1 || resumes > 0` into one test. The estimates below then give the type 2
block 9188 * 19.9% = 1828, still under the 2000 it needs.

- The estimate of the `type == 2` test is 19.9%, combined from 28% (comparison with a constant), 61% (early return) and 29% (call).
- The test is reached with at most 10000, so that estimate can give at most 1990. No arrangement of plain `if`s around the same test is enough.
- The test needs between 27.8% and 33.3% (when reached with 7200). Of the combinations of GCC's heuristics only the comparison alone (28%) fits, which means
  that the type 2 block neither calls directly nor goes straight to the return when the estimates are made.

Attempts: 0 in this visit, 5 in total.

## Round 32 (r32-w2): 1 attempt, 6 in total, parked

- Attempt 6: the tag of all three log calls goes through a small object (`struct LogTag { LogTag(const char* text) : name(text) {} const char* name; };`,
  `appDebugLog(LogTag(logTag).name, message)`), with named message arrays. 156 / 148, 77 differing bytes outside relocations. The inlined constructor leaves a label, so the call heuristic does
  not see the call, as intended. The `type == 2` test then gets 37.8% and not 28%.
- Why: the early return estimate does not come from the log block. It comes from the false edge of the `type == 2` test, which goes straight to the return and therefore gets 39%.
  The estimate applies to an edge whose target is the return block, unless that block is the next one in the chain. So the log block has 28% x 61% (and x 29% while the call is visible).
- For the 27.8% to 33.3% that retail needs, both must go away: the call must be hidden (a constructor does that), and the false edge of the test must not lead straight to the return
  block when the estimates are made. A label or an empty object at the end of the function does not help, because empty blocks are removed first. The statement at the join, or a further
  test that is folded later, is not known.
- In the main block the hidden call gives 73% for both `count > 1` and `ResumeCount > 0`, so do not hide the calls of the type 1 branch.
