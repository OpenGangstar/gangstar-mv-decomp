# CharacterSFXManager::triggerAnimationMapSound (0x36cd08, 160 B)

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
