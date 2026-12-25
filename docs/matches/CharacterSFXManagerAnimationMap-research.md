# CharacterSFXManager::triggerAnimationMapSound (0x36cd08, 160 B)

## Update 2026-12-25: matched (r34-w5, attempts 10 to 12, 12 in total)

`tu-character-sfx-manager`, all 17 functions EXACT with `tryunit`. The older sections below are history; the sources they name are in Git history.

| Attempt | Forward loop | Result |
| --- | --- | --- |
| 10 | `int entered` set to 1 in both hit cases, then `if (entered > 0)` | 160 bytes, 7 instructions, the bytes of attempt 7 |
| 11 | `if (previousFrame >= frame) { const bool starting = previousFrame == 0 && frame == 0; if (!starting) continue; }`, then the compare with `currentFrame` | 160 bytes, one compare differs (operand order at +0x34) |
| 12 | as 11, with `bool starting = false; if (...) starting = true;` | exact |

- Retail's register order needs the compare with `currentFrame` to weigh about 75 percent of the loop body instead of 62.5 percent (the sums of round 29).
- In attempt 11 the flag covers only the start condition. The compare has two incoming edges at the time of the estimates, 50 percent straight from the first test and
  half of the other 50 percent through the flag, so 75 percent. Jump threading removes the flag, and the block keeps its frequency because it cannot merge with the old test block.
- In attempt 10 the flag covers the whole condition. The compare gets 73 percent at first, but the threaded test block has the frequency of its first incoming
  edge (50 percent) and takes the compare in when the two are merged.
- The `const bool` form makes one SSA name more than the plain flag. The copy of the backward loop's first round takes its names from the released ones, and with the extra name the
  copied trigger frame gets a lower version than `currentFrame`, which swaps that compare.

Symbol: `_ZNK19CharacterSFXManager24triggerAnimationMapSoundEP9Characteriiib`. Status: nonmatching after 6 attempts (got-tools-v3.1, GCC 4.4.0, standard Miami GOT flags).

The best source is `CharacterSFXManagerAnimationMap.cpp`. It is the same size as retail (160/160 B) with 112 non-relocation byte differences. The semantics, the GOT use (`gPhonePerf` +3) and the prologue match retail. The entry block matches up to the `wrapped` test.

Remaining difference: block layout. Retail branches `beq` to the forward loop and falls through into the reversed (wrapped) loop. The reversed loop tests `previousFrame <= frame` before `currentFrame > frame`. GCC always places the forward loop first and tests the current frame first.

These had no effect on the layout:
- Swapping the order of the if/else branches.
- Swapping operand order in the conditions.
- Splitting the `gPhonePerf` / sound-37 check into explicit branches.
- Writing the reversed condition as `!(a && b)`.

## Diagnosis (r21-d10, 2026-12-24); no new attempt, 6 of 6 used

The local `frame` lets GCC fold the reversed loop's `||` into one condition with 50% branches. Reading
`frames[i]` in each comparison keeps two exit branches at 4.5% each. A block-reordering simulation with
those estimates gives retail's layout. Full text: rollout/r21/proposals/0x36cd08.md of the worker pool.

## Attempt 7 (worker r21-x3, 2026-12-24; attempts so far: 7)

The user approved one more form, the text of `rollout/r21/ask-1/0x36cd08.md`: the trigger frame is read from the array in
every comparison instead of through a local. It was compiled once in unit `tu-character-sfx-manager`:
`CharacterSFXManagerAnimationMap-attempt7.patch`. This is now the best form.

It misses by a register exchange: 160 bytes against 160, and 7 instructions differ. The block order, the test order and all
compares now agree with retail. Only the forward loop (`wrapped` false) differs: retail has the index in r5 and the trigger
frame in r4, ours has the index in r4 and the frame in r5.

| Offset | Retail | Ours |
| ---: | --- | --- |
| +0x70 | `movs r5, #0` | `movs r4, #0` |
| +0x72 | `ldr r4, [r2, #0]` | `ldr r5, [r2, #0]` |
| +0x74 | `cmp r3, r4` | `cmp r3, r5` |
| +0x7c | `cmp r4, #0` | `cmp r5, #0` |
| +0x80 | `cmp r6, r4` | `cmp r6, r5` |
| +0x84 | `adds r5, #1` | `adds r4, #1` |
| +0x88 | `cmp r7, r5` | `cmp r7, r4` |

The 15 other functions of the unit were unchanged at object level.

## Round 24 (r24-d2, diagnosis, no attempt used)

Attempt 7 was rebuilt unchanged and has the same seven different instructions. IRA colours the pointer, the index and the trigger frame in the order of
their weighted uses, and r2, r4 and r5 are given out in that order. In ours the index comes before the trigger frame (spill costs 22816 and
21952). Retail needs pointer, trigger frame, index.

The index counts three times in the block at the end of the loop. The trigger frame counts twice at the start, once in the `== 0` test and once in the compare
with `currentFrame`. With GCC's predictions (50 % for each window test, 4.5 % for the hit) the frame is about 4 % short. If only the
probability of a hit changed, about 10 to 15 % would be needed; above that the pointer would lose r2. No source form with such a prediction was
found, so there is no proposal. Attempts so far: 7.

## Round 29 (2026-12-25): estimates worked out, no attempt used, 7 in total, parked

With the loop body run L times, a = share that reaches `frame == 0`, c = share that reaches the compare with `currentFrame` and h = the
estimate of a hit there, the reference sums are: pointer 3.075 - 2ch, index 3.075 - 3ch, frame 2 + a + c (times L). Retail needs
pointer > frame > index. Ours has a = 0.25, c = 0.625, h = 0.045 (loop exit estimate shared by two exits), so frame 2.875 is under
index 2.99. With the same a and c, h must be between 0.107 and 0.16. With the same h, the first test (`previousFrame < frame`) must be
true for 85 to 90 percent. The loop exit estimate overrides all others on the hit edge, so no return, call or constant heuristic can raise h
as long as the hit leaves the loop, and an integer comparison of two variables has no estimate of its own. No form was compiled.

## Round 30 (2026-12-25, r30-w2): attempt 8, 8 in total, parked

Attempt 7 stays the best form (7 instructions). Attempt 8 put the forward test into an inline function taking the trigger frame by value: 172 bytes, 153 different.
The early inliner takes the helper, the front end joins `previousFrame == 0 && frame == 0` into `(previousFrame | frame) == 0`, and jump threading then
sends half of the hits out of the loop, so the frequencies of the loop end drop to 62%. With a reference parameter the two zero tests would stay separate, but
the pointer would still come after the trigger frame (2.78 against 2.88 per iteration), so that form was not compiled.

Other estimates worked out from the dumps (index must be below the frame, 2,852 against 2,744 in units of the block frequency divided by 10):

- `frame >= 0` instead of `frame == 0` leaves the same instruction after VRP and has a 73% estimate, but gives only 2,843 against 2,799. Not compiled.
- With a hit estimate of 4.5%, the pair (`previousFrame == 0`, `frame == 0`) would need 61/61, 72/39 or 78/29 percent. A comparison with zero has no
  estimate, so these need a predictor that was not found.

## Round 31 (2026-12-25, r31-w8): attempt 9, 9 in total, parked

Attempt 9 wrote the forward loop with `continue` for both misses:

```cpp
if (previousFrame >= triggers->sounds[i] && (previousFrame != 0 || triggers->sounds[i] != 0))
    continue;
if (currentFrame < triggers->sounds[i])
    continue;
playSFX(character, triggers->soundSet);
return;
```

172 bytes, 149 differing by position. `continue` switches off the loop exit estimate for the compare with `currentFrame`, as intended: the hit gets 20.7%
(call 29% and early return 39%), and in the forward loop pointer, frame and index then sit in r2, r4 and r5 as in retail. But the loop is now short
(5.7 rounds). The count loses r7 to `triggers`, and block reordering rotates the loop so that it starts at the increment. Attempt 7 stays the best form.

Limits that follow, with x = chance per round that a hit leaves the loop and q = chance of the normal exit in the rest (0.045):

- Retail's loop is not rotated, so the normal exit must be the more frequent one: x below about 0.043 (hit estimate below 7%, checked in the simulator).
- With x that small, the frame needs a + c of at least 0.97 instead of 0.875 (a, c as in round 29). A higher hit estimate is therefore not the answer.
- What is left is a higher estimate for `previousFrame == 0` and `frame == 0` (61% for both, or 73% for the first alone), or a joined
  "entered the window" flag whose own test has at least 73%. No natural source for either was found.

## Round 32 (2026-12-25, r32-w6): no new attempt, 9 in total, parked

Calculated and rejected, all with the sums of round 29:

- A joined "entered the window" flag: its own test has 50%, so a + c is about 0.75 to 0.8.
- An inline test with early `return false` gives `previousFrame == 0` and `frame == 0` the 61% that round 30 asked for. But the result is a flag again, and
  jump threading then sends the hits out of the loop as in attempt 8.
- `!play` in the loop condition: the end of the loop becomes too rare (about 0.69).

## Round 33 (2026-12-25, r33-w1): no new attempt, 9 in total, parked

Attempt 7 was rebuilt with profile, IRA and final scheduling dumps. The only cause is still the order in which IRA colours the index and the trigger frame.
One more combination was calculated: `frame >= 0` in place of `frame == 0` together with an exit estimate of 9 percent for the hit and for the normal end. That
gives pointer 2.952, frame 2.933, index 2.909, which is retail's order, and the loop would not be rotated. But GCC divides the 9 percent by the number of
exits, so a loop with these two exits gets 4.5 percent for each, and then the index stays above the frame. No source was found that gives 9 percent to both.

Tools of ROUND33.md that were checked against this cause: a redundant test (none is implied by the loop's values, so it would leave code), split or joined
`if` and `||` (the conditions contain no call and fold into the same flow), `continue` (attempt 9), a late or reference inline helper (attempt 8 and the sums of round 30),
early return (part of attempt 9), named `bool` (rejected in round 32). The switch, constructor and operand order tools do not apply here.
