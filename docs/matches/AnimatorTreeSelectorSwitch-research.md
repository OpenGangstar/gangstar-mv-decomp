# AnimatorTreeSelector::switchAnimation

## Update 2026-12-25: matched (r36-w7, attempts 12 and 13, 13 in total)

`_ZN20AnimatorTreeSelector15switchAnimationEiPN16AnimationManager4ClipEiS2_i` (0x333588, 876 bytes) is exact in `src/game/characters/AnimatorTree.cpp`, unit `tu-animator-tree`.

| Attempt | Form | Result |
| --- | --- | --- |
| 12 | form 11 with an empty late call in the else arm of the first clip test, and the last `hasSub` block behind an inferred null test, with an empty late call for `clip < 0` | 874 bytes, 487 differing; fp and [sp] right, block order wrong |
| 13 | as 12, the result of `isSynchronizable` in a `bool` that is set in `if (playing) ... else trace(...)` | exact |

What was missing:

- **Block of `isSynchronizable`.** Its test needs 50% and the block 2500 of 10000. `playing` is a `bool` with two uses, so it has no pointer estimate. An empty call in the else arm cancels
  the call estimate (71% and 29% give 50%). In attempt 12 this failed, because GCC wraps a condition with a call in a temporary (`retval`). The false edge of `playing` then goes to an empty block and
  not to the block with the call. A separate `if (playing)` without a call in its condition avoids that.
- **fp and [sp].** The block behind `hasSub && sub->clip >= 0` needs 3060 to 3400 of 10000. With a null test (85%) and `clip >= 0` at 73% (the call estimate is cancelled) it gets 3103.

**Inferred source.** `AnimatorTreeTrace`, `trace` and the test `if (this)` are inferred from the block order and the registers only. They leave no code, and retail holds no trace of them. The
original probably had other statements there that were empty in the release build. Other forms with the same estimates would give the same code.

Everything below is the research before the match.

## Research before the match

Source: `AnimatorTreeSelectorSwitch.cpp` (unit `animator-tree-selector-switch`, removed from config).
The best build is 864 B. Semantics, calls, and the sync-frame arithmetic
(`frame + start1 - start0`, which gives retail's `add r0,r8; subs`) match.

Differences:

- Retail places the `hasSub && animators[1]` then-block (isSynchronizable,
  clip compare, weight save) out of line (`b.n 333772`), so the
  default path (subFrame=0, weights=0.5) is the fallthrough. GCC places it
  inline.
- Register use: retail keeps filterStart in fp and spills mainFrame to [sp];
  GCC does the reverse.

These forms gave identical bytes: a `keep` flag, `goto reset` with
per-branch defaults, and an inverted `if (!hasSub || !animators[1])`.

Notes: Clip layout is +0 loop, +1 playing, +8 clip, +16 scale, +20 sync
group, +24 animation id. ClipControl vtable: +12 setFrame, +16 setClip,
+44 start frame, +56 getClip, +64 setLoop, +72 setScale; fields +4 frame,
+16 first frame. selectTree(transition > 0, false) is in unit
animator-tree-selector-select.

## Attempt count: 4 (limit 6)

The kept form and three variants with identical bytes (a keep flag, a goto to the reset, an
inverted test).

## Round 20 diagnosis (r20-layout; the saved form was recompiled unchanged, no new form compiled)

The block-order simulator reproduces the real order of the saved form (block numbers from its `193r.bbro` dump). Besides the
`hasSub && animators[1]` block, retail differs in two more places:

- `setFrame(subFrame)` is inline and the `firstFrame` call is out of line (0x333802); ours has them the other way round. The two
  branches are 50/50, so only the order of the arms decides. In the simulator, exchanging the arms
  (`if (subFrame == 0) { firstFrame call } else { subFrame calls }`) gives retail's order there.
- `baseTree == 4` is tested twice in retail, at the end of the synchronizable branch (0x3337b0) and at the end of the equal-clip
  branch (0x33383c); ours tests it once after the join. This is part of the 12 missing bytes. Both branches then share one
  copy of the weight loads and one of the 0.5 constants (0x3337b6, without `subFrame = 0`). This suggests that
  `subFrame = 0` and the four weights of 0.5f are initial values, and that each branch saves the weights itself under
  `if (baseTree == 4)`. The shared copies would come from cross-jumping. Not tested.

The out-of-line block needs about 45 to 50% for entering `animators[1]`; the saved form gives 69.8% (pointer test 85%, call 29%).
With 50% the simulator gives retail's order up to and including the block at 0x3337de. With 39% or less that block comes too early. No source
form was found that gives 45 to 50%: neither initial values nor `goto` change this prediction in snippets with other types,
apart from the early-return heuristic, which raises it to 78%.

Verdict: the two points above are safe improvements, but the main difference and the fp/[sp] exchange (which follows
the frequencies) are unexplained. Attempts: 4, unchanged.

Free recheck 2026-12-25 (not counted): `nonmatching/characters/AnimatorTreeSelectorSwitch.cpp` in today's `tu-animator-tree`: 864/876, 696 differing bytes.

## Round 29 (r29-w7): two new forms, 6 of 6 attempts used

The saved source is now form 5. The best result is 874 bytes against 876, with 434 differing bytes (it was 864 and 696).

| Attempt | Form | Size | Differing bytes |
|---|---|---|---|
| 5 | `subFrame = 0` and the four weights of 0.5f as initial values; `const bool playing = animators[1] != 0` in `if (hasSub)`, tested in both branches (`if (playing && isSynchronizable(...)) else if (playing && equal clip)`); each branch saves the weights under `if (baseTree == 4)`; `if (subFrame == 0)` with the `firstFrame` call first | 874/876 | 434 |
| 6 | as 5, with `isSynchronizable` behind an inline helper that checks the first clip pointer | 872/876 | 710 |

Form 5 confirms the two points from round 20: the doubled `baseTree == 4` test, the shared weight loads and constants and
the position of the `firstFrame` call are now as in retail. Two differences are left:

- The synchronizable block has to come before the two blocks at 0x3337c4 and 0x3337de. In form 5 the `playing` test has only the
  call heuristic (29%), and the block comes after them. In form 6 it has no heuristic (50%). Both edges are then equal, GCC takes
  the target with the lower frequency, and the block becomes the fallthrough. The simulator gives retail's complete
  order for 45 to 48%. The pointer heuristic (85%) combined with two heuristics of 29% gives 48.6%, and with the call
  heuristic and one of 28% (a comparison with a constant) 47.4%. What the second one is in the source is not known.
- `filterStart` and `mainFrame` have each other's place (fp and [sp]). The allocation priorities are 1134 for `filterStart` and
  1538 for `mainFrame`, and retail needs the opposite order. The frequency of the synchronizable block does not change
  them. If `sub->clip >= 0` had no call heuristic (73% instead of 52.5%), `filterStart` would gain, but not enough alone.

Next visit: look for a natural condition for `animators[1]` with the pointer heuristic and two others, for example a comparison with
a constant in the same test. Do not compile the two forms above again.

## Round 30 (r30-w5): attempt 7 (7 in total)

The function belongs to `src/game/characters/AnimatorTree.cpp`, where `createTrees` is exact now. Form 5 was put into that unit without another change
(the members at +76 and +80 are `blendRemaining` and `blendDuration` there, `getStartFrame` is `getFrame`, `scale` is a `float`): 874 of 876 bytes as before.

Attempt 7: form 5 with `if (sub)` in place of `if (hasSub)`, to give the test the pointer heuristic (85%) and let a later pass replace it by `hasSub`. GCC
does the opposite: `hasSub` then has a single use, is folded into its condition and disappears. 862 bytes, and `sub` is tested everywhere. Retail
keeps `hasSub` in a register, so it has at least two uses in conditions or one outside a condition.

The simulator gives the complete order of retail from the graph of form 5 for these pairs, where H is the probability of `hasSub` and p that of `animators[1]`:

| H | p |
|---|---|
| 50% | 41.5% to 47.5% |
| 61% | 39% to 41.5% |

It does not for H 70%, 71% or 85% with any p from 29% to 47.5%, nor for p = 29% with any H. The pair 61% and 39% is the one that the heuristics can give: both
tests with the early return heuristic, and the second one with the call heuristic as well, but without the pointer heuristic. That is
the profile of a separate function that takes `hasSub` as a `bool`, returns early for both tests and is inlined after the profile. This is a
calculation; no such form was compiled, because no natural form was found that hides the pointer test.

## Round 31 (r31-w8, 2026-12-25): no new attempt, 7 in total

One more source of the probability p was calculated, not compiled: `const bool playing = hasSub && animators[1];` in front of the test, so that the
path with `hasSub` false is threaded through the test of `playing` after the profile. Threading takes that path off the untaken side only, so the
rest has p = p0 / H, with p0 the prediction of the test itself. The call heuristic gives p0 = 29%. With H = 50% that is 58%, with H = 61% it is 47.5% and with
H = 71% it is 40.8%. None of these pairs is in the table above. A p of 41.5 to 47.5% with H = 50% needs p0 between 20.8 and 23.8%, which no known
heuristic gives here. No further form was found.

## Round 32 (r32-w3): no new attempt, 7 in total

WeaponManager::getKeepWeaponsWhenBustedCost was matched with a test that is first joined into an `int` and then compared with 1. This gives 28% on a test that
otherwise has none, and jump threading removes it afterwards. By calculation it does not solve this function: the edge that remains after threading is that of the
pointer test itself (85%, or 69.8% with the call), and the simulator needs 41.5% to 47.5% on that edge. No form was compiled.

## Round 33 (r33-w5, 2026-12-25): no new attempt, 7 in total

Form 5 was rebuilt with dumps (874 bytes, 91 differing lines in a side by side disassembly). The simulator gives its real order. The differences are
the place of the block at 0x3337xx (retail offset 0x1e8, `isSynchronizable`) and the exchange of fp and [sp] between `filterStart` and `mainFrame`.

The pair of 61% and 39% from round 30 was checked against the rule of GCC's early return prediction. It marks an edge to a block that
only leads to the block with the return statement, and only in the function that is profiled. In the function itself the `hasSub` part does not
lead to the return, so the prediction can only come from a helper that is inlined after the profile. Such a helper needs a second caller or a
separate copy in the binary. Neither was found for this block. (In `Moto::UpdatePhysic` a drag helper with two calls shows exactly this effect.)

## Round 34 (r34-w1, 2026-12-25): attempt 8 (8 in total), parked

A helper with a real second caller was looked for in AnimatorTree.cpp. There is one candidate: `AnimatorTreeSelector::update` (0x3334c8, exact) also tests `animators[1]`, calls
`AnimationManager::isSynchronizable` and computes `frame + start1 - start0`. No other function of the file does. A helper shared by the two would contain the plain pointer
test, so by calculation it gets 69.8% for `animators[1]` (pointer and call heuristics), or 78.5% with an early return. The table of round 30 excludes both. `update` has nothing that
corresponds to `hasSub`, so the helper cannot contain that test either. It was not compiled.

| Attempt | Form | Size | Differing bytes |
|---|---|---|---|
| 8 | form 5 with an inline helper `canSynchronize(bool first, bool second, main, sub)` with two early returns, called with `hasSub` and `animators[1] != 0` | 876/876 (with 2 bytes of padding) | 483 |

Confirmed in the dumps of attempt 8: a `bool` parameter does hide the pointer heuristic (the test of `animators[1]` has 29%, the call heuristic alone). The helper is inlined
before the profile, however, because it is small, so its early returns give no prediction and `hasSub` stays at 50%. The block of `isSynchronizable` then
comes too late, as in form 5. The form also loads `animators[1]` before the test of `hasSub`, where retail loads it after the test (0x3335f2), so a helper that takes both values as parameters
is excluded. `filterStart` and `mainFrame` still have each other's place. The saved source stays form 5.

A form is still missing in which `animators[1]` is read inside `if (hasSub)` and its test gets 41.5% to 47.5% with `hasSub` at 50%.

## Round 35 (r35-w4, 2026-12-25): attempts 9 to 11 (11 in total), parked

Form 5 was rebuilt with dumps in `tu-animator-tree`: 874/876, 434 differing bytes, 92 lines in the aligned listing. The call targets are right (12 and 12), and the simulator gives its real order.
The saved source is now form 11.

| Attempt | Form | Size | Differing bytes | Lines |
|---|---|---|---|---|
| 9 | form 5 with `subFrame = 0` declared after the weights; the first clip test stored in a `bool`; `const bool playing = hasSub && animators[1];` in front of the two tests | 872/876 | 714 | 134 |
| 10 | as 9, with the first clip test in an inline member with three early `return false`, and `hasSub && hasAnimator(1)` with an inline accessor | 880/876 | 720 | 122 |
| 11 | form 5 with only `subFrame = 0` declared after the four weights | 874/876 | 422 | 84 |

**Confirmed.** `subFrame` is declared after the weights. This gives retail's order of the constants in the default block (0x3335fa).

**The exchange of fp and [sp].** The decision falls at one step of the allocator, between `mainFrame` (20000 / 17 = 1176) and `filterStart` (20424 / 18 = 1134). The lower value loses
its register. Form 10 shows it from the other side: there the block that sets `mainFrame` to 0 has the frequency 1500 instead of 9310, `mainFrame` gets 625, and `filterStart` stays in fp as in retail.
Form 10 then puts `mainFrame` at [sp, #4] and `blend2` at [sp, #0], and retail has them the other way round. The slots go by frequency, so retail's `mainFrame` stays above
`blend2` (2350). That leaves `filterStart`: it needs a little more, about 21200 instead of 20424. By calculation this happens when the block `if (hasSub && sub->clip >= 0)` is entered with 3060 to 3400 of 10000
instead of 2624. The block order allows that for 61% (`hasSub`) and 52.5% (`clip >= 0`), or for 50% and 61% to 65%. Round 29 said that this cannot be enough alone; at the deciding step it is.

**The block of `isSynchronizable`.** Edge and block frequency were varied separately. Retail's order needs 37% to 50% for `animators[1]` and a frequency of 2000 to 2600 for the block, with 50% to 85% for `hasSub`.
An even split (50%, block 2500) is therefore enough. The older range of 41.5% to 47.5% came from a calculation in which the block inside had another frequency. So the test needs a `bool` without the pointer
heuristic and a call that the profile pass does not see in the next block. Form 6 had that, but its extra pointer test took the frequency down to about 1745 (0.698 * 2500), below the limit.

- Form 9: the joined flag hides the call, but `animators[1]` is then tested as a pointer (85%).
- Form 10: GCC folds the accessor into the pointer test again, because its result is used once. Same 85%.
- A `bool` used twice keeps its own test (form 5), but then the call is visible (29%).

Both facts fit 61% for `hasSub` in both places, the value of an early return in a function that is inlined after the profile.

Other tools checked: redundant test (removed before the profile when both arms are equal), `if (!x)` followed by `if (x)` (needs different values in the arms; retail has one default block), constructor labels
(no object here), a switch (none in retail), an index helper (no loop).

Next: a form in which a `bool` for `animators[1]` has two uses and its first test does not lead directly to the call.
