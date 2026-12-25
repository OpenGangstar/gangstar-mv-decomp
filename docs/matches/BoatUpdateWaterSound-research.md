# Boat::_updateWaterSound

## Update 2026-12-26 (round 44, r44-w4): matched

`Boat::_updateWaterSound` (0x3369c4, 464 bytes) is exact in `tu-boat`; the source is in `src/game/vehicles/Boat.cpp`. 5 attempts in this visit (forms 13 to 17), 17 forms in total.

| Form | Change | Size | Result |
|---|---|---:|---|
| 13 | form 12 with the gate as one condition, as calculated in round 42 | 460 | volume in r8, handle in r6, as calculated; reload registers one step off, operands of the last product exchanged |
| 14 | form 13 with the glitch clamp (`min_(max_(value, low), high)`) instead of the flag `full` | 460 | only the operand order of `volume * getSfxVolume()` differs |
| 15 | the clamp as two ternaries on `volume` | 464 | 0 bytes differ outside relocations (scratch file) |
| 16 | form 15 in the unit, `getDriver() == Player::s_player` written in the gate | 464 | first difference at +0x64: `cmp r3, r1`, retail `cmp r1, r3` |
| 17 | the same comparison in the one-line helper `isDrivenByPlayer()` | 464 | exact, whole unit |

What solved it:

- **The gate.** With the helper call inside one `&&` condition, GCC keeps the result in a flag. The body keeps the frequency 5000 while its first block falls to 350.
  With these frequencies a plain clamp in sequence no longer leaves 0 for the `== 1.0f` block. All calculations of rounds 29 to 41 that excluded the sequence assumed a nested gate.
- **The reload registers.** Form 13 emitted the block that sets 1.0 and 1.1 too early in the insn chain. Retail's registers need it behind the other block that sets 1.1; form 14 gives retail's registers.
- **The operand order.** The front end puts a plain variable last in a product with a call. Retail has the volume first. With the ternaries the PHI of the volume has a lower SSA version (4)
  than the call result (49), and the product is turned round when the copy is propagated. With the clamp helper the PHI has version 60 and the call result 41.

The flag `full`, the negated tests, the two-return helper and the local `sinking` of form 12 are not needed and are not in the source. Only the helper `isDrivenByPlayer` is inferred; it is marked in the source.

The older notes follow. `BoatWaterSound.cpp` was removed with the match; its last version is in commit e181e5c0.

## First note

- Symbol: `_ZN4Boat17_updateWaterSoundEv`, retail 0x3369c4, 464 bytes.
- Best form: `BoatWaterSound.cpp`, about 78 normalized lines of difference.
- Decoded behaviour:
  - Gate: `speed > 2`, the driver is the player, the shape material is `PhysicAttributes::MATERIAL_TYPE_WATER`, and `getVelocity().Z < 0`. If the gate fails, the water sound (id 1639) stops.
  - Volume is `(speed - 2) / 16`, clamped to 0..1.
  - Pitch is 1.1 at full volume. Below 0.5 volume it is `excess * 0.3 * 0.125 + 0.7`. Otherwise it is `(excess - 8) * (1.1f - 1.0f) * 0.125 + 1`, where `1.1f - 1.0f` gives the retail constant 0x3dccccd0.
  - The inline `SoundManager::play` starts the loop. Then `setVolume(volume * getSfxVolume())` and `setPitch` run.
- Remaining differences:
  - Retail keeps a runtime `volume == 1.0f` test on the `0 <= x < 1` path, and a runtime `volume < 0.5f` test after clamping to 0. GCC removes both in every form tried.
  - Register allocation for excess and volume differs as a result.
- Forms tried:
  - The clamp as an if/else chain, with `<=` / `>=` / `>`, as glitch `core::clamp` (min_/max_ by reference), or as two ternaries.
  - The pitch tests ordered eq-first, lt-first, or as a default 1.1 with `!=`.

## Diagnosis, round 21 (2026-12-24, r21-d8): remaining difference corrected

The saved form does contain both runtime tests that the list above calls missing. What is left is the place of the `volume == 1.0f` test and, probably as a
consequence, the registers of `excess` and `volume` (r5 and r8 in retail, r6 and r5 here). After threading that block has frequency 0 in the saved form and
goes to the end. In retail it follows the clamp to 1, so it must have a frequency above 0.

Free recheck 2026-12-25 (not counted): `BoatWaterSound.cpp` in today's `tu-boat`: 464/464, 177 differing bytes.

## Round 29 (r29-w6, 2026-12-25): 2 attempts, parked

| Form | Change | Size | Different bytes | Frequency of the `== 1.0f` block |
|---|---|---:|---:|---:|
| old | saved form, rebuilt unchanged (`t.py cmp` counts 199; the older count was 177) | 464 | 199 | 0 |
| 1 | nested clamp `v < 0 ? 0 : (v < 1 ? v : 1)` | 464 | 195 | 26 |
| 2 | form 1 and a second `v < 1 ? v : 1` (saved now) | 464 | 160 | 0 |

Causes confirmed in the dumps:

- Every threaded edge subtracts its frequency from the block it skips. In the sequential clamp the two tests are predicted 50% each, so
  the path of the constant 0 (53 of 105) and the path of the constant 1 (52) leave 0 for the `== 1.0f` test. The nested clamp leaves 26,
  and the block then stands where retail has it.
- In the nested clamp all three values meet in one PHI. `dom1` threads 0 through the `== 1.0f` test and `vrp2`/`dom2` then
  fold `0 < 0.5f`. Retail still has that test at run time, so there the constant 0 must pass one more join before `dom2`.
  In the sequential clamp `vrp1` makes that join. Form 2 makes it too, but the join has only half of the frequency (52) and ends at 0 again.
- Retail therefore needs both: a frequency of 26 to 52 for the block, and the extra join for the constant 0.
- The register difference (retail: `excess` r5, handle r6, `volume` r8; here r6, r8, r5) does not follow from the block order. It is the same in
  all three forms.

## Round 30 (r30-w3): nothing new compiled, parked

The saved form was rebuilt unchanged (464 bytes, 144 differing outside relocations). The arithmetic of the threaded frequencies excludes the
simple sources. With a clamp in sequence both tests are predicted at 50 percent, and because threading also corrects the branch
probabilities, everything that is not the constant 0 goes to the constant 1. The share of the plain value is `105 * p - 52`, where p is the
probability of `volume < 1`. So p must be above 0.5. An early return in a `min` helper that is inlined late gives 0.39 for the retail
comparison `a < b ? a : b`, which is the wrong direction. The registers also stay unexplained. Attempts in total: unchanged.

## Round 31 (r31-w8, 2026-12-25): 3 attempts, parked

`BoatWaterSound.cpp` now holds form 5, which has the fewest differing lines; form 2 is described in the round 29 table. "Lines" counts the lines of a labelled listing that differ; form 2 has 72.

| Form | Change to form 2 | Size | Differing bytes | Lines |
|---|---|---:|---:|---:|
| 3 | nested clamp, then `if (volume < 0.0f) volume = 0.0f;` in place of the second clamp | 460 | 181 | 90 |
| 4 | nested clamp, `if (volume == 1.0f) pitch = 1.1f; if (volume < 1.0f) { the two other pitches }` | 444 | 184 | 78 |
| 5 | the unclamped value in its own local: `const float level = excess * 0.0625f; float volume = level < 0.0f ? ...`, then the second clamp | 468 | 138 | 41 |

How the tests are threaded (from the dumps of `vrp1`, `dom1`, `vrp2` and `dom2`):

- One pass threads a constant through one test. Constants that go to the same side of a test share one copy of the block and meet
  in one PHI, which stops all later threading of both. That is what happens in form 3: 0 and 1 are both not below 0, and the test for 1.0 stays on both paths.
- Retail needs the constant 1 alone to be threaded in `dom1`, and the constant 0 to be threaded through the test for 1.0 only in `dom2`, the last pass.
  `dom1` leaves the 0 alone when it reaches the test through two joins. A clamp in sequence gives these two joins after `vrp1`, the nested clamp does not.
- The block of the test has 105 at the start. `dom1` subtracts the path of the constant 1 and `dom2` subtracts 53 for the constant 0. In a sequence the first
  number is 52, because `vrp1` leaves all of the remaining probability on that side, and the result is 0. In form 2 it is 26 for the real path plus 26 for a
  dead edge of the second clamp. A result of 26 needs a second test that separates 0 from 1 and has no constant on the side that is dead for the plain value.
- In form 4 the first test is removed early, because `pitch` has no other value on the other path.

Registers: the priority of a pseudo is its spill cost divided by its remaining conflicts. In form 2 these are `volume` 384/9, the member offset 336/9,
the handle 272/10 and `excess` 192/9, so `volume` is served first and gets r5. In form 5 the clamped value is a pseudo of its own, and the handle (r6),
the offset (r5), the pitch (sl) and the clamped volume (r8) are all as in retail. Only the unclamped value (r5, retail r8) and `excess` (r6, retail r5)
are wrong. So the priority of `volume` in retail is below that of the handle. A separate local does not explain why the unclamped value is in r8
too, since r6 is free at that point.

## Round 32 (r32-w5, 2026-12-25): 1 attempt, parked

| Form | Change | Size | Differing bytes |
|---|---|---:|---:|
| 6 | in the unit itself, with the unit's own `glitch::core::clamp(excess / 16.0f, 0.0f, 1.0f)` | 460 | 170 |

Form 6 is the natural source and its final flow graph is retail's, with both runtime tests. Only the frequency (0) of the `== 1.0f` block is wrong, and the
registers follow from it. To rebuild it: `physics->material->type`, `GetPosition().Z < 0` (slot 0x5c is `GetPosition`, not a velocity),
`driver == Player::s_player`, the handle at +0x450 (`field450` in `Boat.cpp`), and `SoundManager::play` as in `Helicopter.cpp` with the flag `positionalOverride`.

What the dumps and the block order simulator (`P/rollout/bbro-sim`) add:

- The value pass skips `if (x == 1.0f)`, because its operand is a float. It does thread `<` tests, which go through a bool. So the test for 1.0 is only threaded in
  `dom1` and `dom2`, while a `<` test is threaded in all four passes. Retail keeps `0 < 0.5f`, so the constant 0 must go through the test for 1.0 in `dom2`.
- With f0, fv and f1 for the paths of 0, the plain value and 1 (sum 105), the `== 1.0f` block ends with fv. It needs at least the frequency of the
  upper pitch arm (26 when both pitch tests have 50 percent). In a clamp in sequence fv is `105 * p - f0`. So p must be 0.75 with f0 = 53, 0.64 with
  f0 = 41, or 0.53 with f0 = 30.
- A nested clamp gives fv = 26 and the right place, but `dom1` already threads the 0. It would fit if the three values became known only in the PRE pass
  between `dom1` and `dom2`, for example a load through a reference that `phiprop` cannot move. No source for that was found.
- The clamped and the unclamped value get one register in retail. A copy between them with a frequency above 0 would explain it, so this is the same cause.

## Round 33 (r33-w4, 2026-12-25): no form compiled

Form 5 was rebuilt unchanged with dumps: 468/464 bytes, 138 different. Its profile dump has every float test at 50 percent. The condition of round 32 is confirmed: the three values must become
known between `dom1` and `dom2`, with a frequency of about 26 on the path of the plain value. Tools checked, by reading and arithmetic only:

- `phiprop` does not move a load `*ref` when the virtual definition of the load is in the block of the pointer PHI, for example when a temporary for a constant is
  stored in the join block. `min_(max_(x, 0.0f), 1.0f)` written directly has that property, because 1.0f is stored after the join of `max_`. The constants are then threaded as in
  retail. But this clamp is a sequence, so the block of `== 1.0f` still ends at frequency 0 (105 - 53 - 52).
- The nested clamp through references has the frequency 26, but nothing in it blocks `phiprop`.
- A clamp helper with early returns and inverted tests (39 and 61 percent, inlined late) gives 41 for the constant 0 and about 23 for the plain value, below the needed 26.
- Redundant tests and different test order do not change when the constants become known.

Next step: a nested clamp in which a constant temporary is stored in the join block.

## Round 34 (r34-w4, 2026-12-25): no form compiled

Form 5 was rebuilt unchanged with dumps: 468/464 bytes, 138 different, and all call targets agree with retail. Every float test in the profile dump is at 50 percent; GCC first stores
the result of a soft-float compare in a bool, so the heuristic for compares with 0 and 1 does not apply either.

A second way to get the late constants was worked out from the pass order (not compiled). If `volume` is still a memory variable until the PRE pass, with one store in each of three arms
(0, the plain value, 1), then neither `vrp1` nor `dom1` sees the constants, PRE makes one PHI of the three, and `dom2` threads 0 and 1. The path of the plain value then keeps 26.
The three stores must go straight to the join: with `volume = min_(volume, 1.0f)` in the `else` arm there are two joins, and the constant 1 is not threaded.
What is missing is a reason for `volume` to stay in memory. An address passed to an inline function does not do it, because the pass that runs right after late inlining turns
the variable into a register again. A struct does not do it either, because scalar replacement runs directly before `dom1`. Only an address in a PHI (as in `min_` and `max_`) survives,
and no natural statement with such an address was found.

Other tools checked: redundant tests and helpers that are inlined late move the share of the plain value only through the probability of `volume < 1`, which must be above 50 percent;
an early return gives 39 percent there. The registers follow from the frequency.
Attempts of this visit: none.

## Round 35 (r35-w3, 2026-12-25): no form compiled

Form 5 was rebuilt unchanged: 468/464 bytes, 138 different, and all 23 call targets agree with retail. The two causes of rounds 32 to 34 stand: the frequency of the
`== 1.0f` block (0 here, about 26 needed) and the registers that follow from it. Checked against the tools of this round: an inline constructor can only hide a call from the estimates, and no
estimate here depends on a call; the function has no loop and no `bool` result to change. No form was justified. Attempts in total: unchanged (6 forms).

## Round 36 (r36-w4, 2026-12-25): no form compiled

Form 5 was rebuilt unchanged with dumps: 468 of 464 bytes, 26 differing lines in an aligned listing, and all 23 call
targets agree with retail. The differences are the ones described above: the block that sets 1.0 and 1.1 (retail 0x12e, ours at the end), and the registers of
`excess` and the unclamped value. The condition of rounds 32 to 34 stands (the three values must become known between `dom1` and `dom2`, with about 26 for the plain value).

Tools checked, by calculation only: a test through an `int` helper (`> 0` or `!= 0`, about 72 percent, new in Moto this round) would give the plain value 105 * 0.72 - 53 = 23, still
below the needed 26, and it is not natural for a clamp; early returns give 39 percent; a static or a constructor label has no place in the clamp.
No form was justified. Attempts in total: unchanged (6 forms).

## Round 37 (2026-12-26, r37-w4): no form compiled

Form 5 was rebuilt unchanged with dumps: 466 bytes of code (468 with the filler), 26 differing lines, the same number of instructions as retail (201). In the final flow graph the block of the `== 1.0f` test
has frequency 0, and the block that sets 1.0 and 1.1 goes to the end. The registers of `excess` and the unclamped value differ as before.

Checked by reading and arithmetic only:

- The next step of Round 33 (a constant temporary stored in the join block of a nested clamp) works only if the store can change what the reference reads, so it must be a store to the
  value or to one of the two limits. A store to a member or to another local does not stop `phiprop`. In a natural source such a store is
  a second clamp, and that is the sequence with frequency 0 again.
- The tool that solved the drag in Moto (a late inlined helper with an explicit `return`) gives 39 or 61 percent. In a sequence this leaves 23 for the plain value, and 26 are needed.
  In a nested helper the plain value gets about 39, but then all three values meet in one join and `dom1` threads the 0 too early.

No form was justified. Attempts in total: unchanged (6 forms).

## Round 38 (2026-12-26, r38-w7): no form compiled

Form 5 was rebuilt unchanged with dumps: 201 instructions as in retail, 26 differing lines, the same places as in Round 37 (the block that sets 1.0 and 1.1, and the registers of
`excess` and the unclamped value).

Checked by reading and arithmetic only, with the tools that matched `Moto::UpdatePhysic` in this round:

- A result that passes through a `float` and an `int` keeps the early passes from folding a test. The test for 1.0 here compares `volume` itself, so there is no result to convert.
- Named values in place of inline calls in a condition raise an arm from 50 to 75 percent. Here every test is a plain comparison of a local, so no arm changes.
- When a block has a single predecessor left after threading, GCC merges the two and keeps the frequency of the predecessor. So the block of the `== 1.0f` test would also get its frequency
  (52) if the path of the plain value had a block of its own that is not empty until `dom2`. An empty one is removed before, and its frequency is lost. No natural statement for that block was found:
  retail has no code there, and dead stores and copies are removed long before `dom2`.

Next step: a source in which the plain value has its own statement up to `dom2`, or in which PRE moves the `== 1.0f` comparison to that path. For the second one the comparison would have to stay a
separate `bool`, but `forwprop` folds an equality test of floats into the condition at once. No form was justified. Attempts in total: unchanged (6 forms).

## Round 41 (2026-12-26, r41-w4): no form compiled

Form 5 was rebuilt unchanged with dumps: 26 differing lines, the same places as in Rounds 36 to 38. The idea to test was the one from `Moto::UpdatePhysic`: a clamp and a pitch function that are both inlined late and use early returns, so that the upper pitch arm becomes
colder than the `== 1.0f` block.

The block order simulator was run on the graph of form 5 without the copy block that retail does not have. All frequencies are for 105 in front of the clamp. Retail's order needs all of these:

- the `== 1.0f` block at 23 or more, and the upper pitch arm at 22 or more but below that block. Equal frequencies give the wrong order, so the two times 26 of a nested clamp with plain pitch tests are not enough;
- the lower limit of 22 comes from the block that starts the sound (21), which has to stay behind the upper arm;
- the block that sets 1.0 and 1.1 above the `== 1.0f` block.

The known estimates miss this window:

| Clamp | `== 1.0f` block | Upper arm needed | Upper arm available |
|---|---:|---|---|
| sequence with early returns (39, then 61 percent) | 23 | 22 | 20 (50 and 39 percent), 25 (61 and 39 percent), 26 (50 and 50 percent) |
| nested with early returns | 25 | 22 to 24 | the same values |
| nested, plain | 26 | 22 to 25 | 25 with a late pitch function, but `dom1` threads the constant 0 too early (Round 29) |

So the late helper does not solve the function by itself, and no form was justified. Next: the last row has the right frequencies. It needs the extra join for the constant 0 without a second clamp. Attempts in total: unchanged (6 forms).

## Round 42 (2026-12-26, r42-w7): 6 attempts (forms 7 to 12), 12 forms in total, parked

`BoatWaterSound.cpp` now holds form 12. The extra join for the constant 0 is found, and forms 11 and 12 have retail's block order. Only registers are left. "Lines" counts the differing lines of an aligned listing;
three of them are only literal pool words. Form 5 has 26 with the same tool, but with a wrong block order.

| Form | Change | Code ends | Lines | `== 1.0f` block / upper pitch arm |
|---|---|---:|---:|---|
| 7 | nested clamp that only sets a flag `full` for the upper limit, then `if (full) volume = 1.0f;`; the pitch in a static function | 0x1d2 | 29 | 0 / 26 |
| 8 | the test for 0 negated with the arms exchanged; driver and material test in one inline helper; pitch written in place again | 0x1d2 | 31 | 625 / 1250 |
| 9 | as form 8, but `if (level < 1.0f) volume = level; else full = true;`, and the driver and material tests in the condition itself | 0x1d2 | 43 | 26 / 26 |
| 10 | form 9 with nested tests, and the driver test in an inline helper that returns `true` or `false` | 0x1d2 | 43 | 87 / 87 |
| 11 | form 10 with `float volume = level;` as the default, so that only the arm for `full` sets something | 0x1d2 | 26 | 88 / 87, retail's block order |
| 12 | form 11 without the separate `level`, and `material == water && verticalSpeed < 0.0f` in a local `bool` (saved) | 0x1ce | 34 | 763 / 312, retail's block order |

What the dumps confirm:

- **The join.** `vrp1` threads the flag, so 0 and the plain value meet in one join and 1 goes past it to the second one. `dom1` then threads only the 1 and `dom2` the 0. Both runtime tests stay, as in retail. The flag leaves no code.
- **The frequency of that join.** When all edges into a block are threaded, GCC keeps the block itself for the group of its first predecessor and gives it the frequency of one edge only. The other groups get a copy with the sum. So the arm for `full` has to be the first
  predecessor (forms 9 to 12). Otherwise the `== 1.0f` block ends at 0 or too low (forms 7 and 8).
- **The tie.** The `== 1.0f` block must be warmer than the upper pitch arm. With consistent frequencies both are a quarter of the body, and only rounding separates them (form 11: 88 and 87).
- **Late helpers.** The static pitch function of form 7 is inlined before the profile pass, so its early returns have no effect.
- **Registers.** The volume must be one variable. With a separate `level` the two are not merged and copies remain (form 11). In form 12 `excess` is in r5 as in retail, but `volume` has r6 and the handle r8, the reverse of retail.
  The volume has a spill cost of 3544 and the handle 3384; the volume has to be below. The cause is the `== 1.0f` block with 763 in place of 313: the path of the constant 0 is added with 625 before the gate is threaded and subtracted with 175 after it.

The flag `full`, the negated tests, the helper `isDrivenByPlayer` and the local `sinking` are inferred, not decoded.

Next (calculated, **not compiled**): form 12 with the whole gate in one condition that contains the helper call,

    if (speed > 2.0f && isDrivenByPlayer() && material == water && verticalSpeed < 0.0f)

followed by `else if (m_waterSound != -1)`. A call in the condition makes GCC store the result in one flag (seen in form 8), so the body keeps the frequency 5000 while its first block falls to 105. With these numbers the `== 1.0f` block has about 3700 and the upper arm 1250.
Both simulators reproduce form 12 exactly. For this form they give the same block order, and they push the volume (1215) before the handle (1509), which gives the handle r6 and the volume r8. `isDrivenByPlayer` should be a plain `return m_driver == ...;` or the form with two returns;
the simulation assumes a driver test at 15 percent.
