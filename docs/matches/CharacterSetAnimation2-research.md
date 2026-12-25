# Character::setAnimation2 (0x30f828) research

## Update 2026-12-25: matched

Unit `tu-character`, 252 bytes, exact (round 31, r31-w2, 4 attempts in this visit, at least 15 in total). The patches and the source named below were removed; they are in the history.
`canInterruptCurrentClip()` is an inferred inline helper, retail has no symbol for it.

1. A `switch` on the first `isSubAnimation()` result: 252 / 252, 84 differing bytes. The compare becomes `cmp r0, #1` and the case moves out of line.
2. Helper with a cinematic early return and fully nested `if`s, each with its own `return false`: 156 differing bytes, but only registers; the block order is retail's. A condition
   `!ended && (full || !can)` stores a value first, and the join of that value keeps the second `isSubAnimation()` block at 1759. With separate returns it gets 2055, over the limit of 2000
   (20% of the entry) for the second round of bb-reorder, and the blocks come out in retail's order.
3. The same helper with the cinematic test inverted: same bytes as 2.
4. Matched: the cinematic test is in `setAnimation2()` and sets `canPlay` in an `if` / `else`; the helper has only the clip tests.

Why 4 differs from 2: the join of the result is jump threaded in `vrp1`, and all of its incoming edges are threaded. GCC then reuses the join block for the target of its FIRST incoming edge
and gives the other target a copy. The copy gets the sum of the incoming frequencies, the reused block does not. In forms 2 and 3 the first edge was the cinematic one (play), so the block with
the final call had 5742, `speed` fell behind `this + 0x2c` and the two changed registers. In form 4 the first edge is a `return false`, so the play block is the copy and gets 7711.
The order of the edges comes from the `else` block that only sets the constant: it is removed as a forwarder, which moves its edge to the end of the list.

## Earlier notes

Character::setAnimation2(int, float, bool, int, int, callback) (0x30f828, 252 B) - nonmatching

Source: `CharacterSetAnimation2.cpp`. Externals: AnimationManager getInstance/getAnimation/
getAnimationDescriptor/isSubAnimation/isFullAnimation/canBeInterrupted, ScriptManager getInstance/
isInCinematic, CharacterAnimator isSubAnimationEnded/isMainAnimationEnded.
The current form has the same size, and the logic is confirmed from the retail branches.
Two issues remain:
1. Register allocation. Retail keeps `speed` in r7 and computes `this+44` (the animator) after
   AnimationManager::getInstance(), in r8. Ours hoists `this+44` into r7 and keeps `speed` in r8.
2. Block placement. Retail falls through from `isSubAnimation(current)` into `isSubAnimationEnded`,
   and the isFull/canBeInterrupted(queued) block is out of line. Ours places the subEnded block out
   of line.
Attempts (5): nested ifs; one `||`/`&&` condition (larger); cinematic early-return with a duplicated
play call (larger, not cross-jumped); a negated sub-block condition (larger); nested ifs with
separate returns (current, same size).

## Round 21 diagnosis (r21-d17; only the saved form was recompiled, no attempt added)

The registers of the saved form agree with retail; point 1 above is out of date. Only the block order differs. By simulation, retail needs at most 39% for the
tests after `isInCinematic()`, at least 50% for `isSubAnimationEnded()` and at most 39% for the full-animation test. One condition stored in a bool
gives these values and retail's order. Form proposed (medium). The form "one condition (larger)" listed above may be close to it; its text was not kept.

## Round 22 (r22-x1; not compiled, no attempt added)

One extra compile of the round 21 text was approved, but the text cannot go into `src/game/characters/Character.cpp` word for word.
It uses the standalone view of `CharacterSetAnimation2.cpp`: `dispatch->playAnimation` (a data member at +0, where the
polymorphic class of the unit has its vptr), a member object `animator` (a base class in the unit), the type `AnimationDescriptor`, and
`resetBlendTime`, `defaultBlendTime`, `requestedAnimation`, `mainAnimation` and `queuedAnimation`. `currentAnimation` and
`subAnimation` exist in the unit at other offsets. A text written for the merged unit needs a new approval.

## Round 24 diagnosis (r24-d1; only saved forms were rebuilt, no attempt added)

Attempts so far: at least 6. The saved form was rebuilt: 110 differing bytes, block order only. The round 21 text is now written for the
merged `Character.cpp`. In that unit `animationSet` and the base `CharacterAnimator` give two address expressions that GCC does not join,
which probably explains the 157 bytes measured there; the new text uses one local reference to the base. Proposed (medium). Not compiled.

## Round 25: the approved extra attempt (r25-x1; attempts so far: at least 7)

The user approved one compile of the round 24 text. It is saved as `CharacterSetAnimation2-7.patch`, against `src/game/characters/Character.cpp`.
To build it, add the symbol (0x30f829) and the external function `AnimationManager::canBeInterrupted(int)` (0x32ffad, 32 B) to `tu-character`.

Compiled inside `tu-character` with the unit's flags: 248 bytes against 252. In the 248 bytes that both have, 158 differ outside
relocated fields, the first at +0x6. The other functions of the unit keep their bytes. Differences:

- Registers: retail keeps `speed` in r7 and `this + 0x2c` in r8. Ours has `speed` in r8 and `this + 0x2c` in r7.
- Retail computes `this + 0x2c` after `AnimationManager::getInstance()` (`movs r2, #44; adds r2, r2, r4`, then copies to r1 and r8).
  Ours computes it before the call (`adds r7, r4, #0; adds r7, #44`).
- Blocks: retail falls through from the first `isSubAnimation()` test into `isSubAnimationEnded()` (+0x86) and has the `isFullAnimation()`
  and `canBeInterrupted(m_subClip.requestedAnim)` tests at the end (+0xd8), after the `anim < 0` path. Ours has the
  `isSubAnimationEnded()` block and those two tests together at +0xae, before the `anim < 0` path at +0xd6.
- Retail has a second `movs r0, #0; b` return at the very end (+0xf4). Ours branches to the shared one.

The bool therefore did not give the predicted order, and the local reference to the base did not give retail's registers.

Free recheck 2026-12-25 (not counted): `CharacterSetAnimation2.cpp` in today's `tu-character`: 252/252, 110 differing bytes.

## Round 29 (r29-w2; attempts so far: at least 8, 1 in this visit)

- Attempt: the round 25 text with an inline accessor `CharacterAnimator* getAnimator() { return this; }` in place of the local reference. The
  bytes are the same as in round 25 (248 / 252, 158 differing). GCC drops the null test of a conversion from `this` before prediction.
- Registers: `speed` gets r7 only if the final `setAnimation` block is hot. A bool for the whole condition leaves that block with a stale
  1459, so `speed` falls behind `this + 0x2c`. The saved standalone form has 6264 there and retail's registers. A bool form is therefore wrong.
- Order, by simulation from the saved form: retail needs 29% for the tests after `isInCinematic()` (ours 50%), 61 to 71% for entering
  `isSubAnimationEnded()` (ours 29%), and 29 to 39% for the full animation test (ours 50%). The last tests can have any value tried. The round 21 values
  above (at least 50% for `isSubAnimationEnded()`) are not enough at exactly 50%. 71% would result if GCC saw a call only on the path that
  skips the block. No source form is known for that.

## Round 30 (r30-w2): 3 attempts in this visit, at least 11 in total, parked

All three were compiled in the merged `tu-character`, with the member `animationSet` and the base class calls (no local reference). Every form has 252 / 252 bytes.

1. **Best form, 85 differing bytes, block order only; all registers agree.** It is saved as `CharacterSetAnimation2-9.patch`. The condition is an inline member
   `canPlayCurrentClip()` (early `return true` for a cinematic, one `if (isSub && !ended) { if (full || !can) return false; }`, one `return a || b || c`).
   Retail has no symbol for such a helper.
2. The same helper with `if (isSub) { if (!ended && (full || !can)) return false; }`: 154 bytes. Same block order, but `speed` and `this + 0x2c` change places.
3. The tests of form 2 written in the function itself: 154 bytes, and the tests are then in the first trace.

What is left in form 1 is the place of one group: retail has `isSubAnimationEnded()` directly behind the first `isSubAnimation()`, and the path for `anim < 0` before
the `isFullAnimation()` group. Simulated frequencies give retail's order if

- the cinematic test goes to the play call with more than 55% (71% in forms 1 and 2, 50% in form 3), and
- entering `isSubAnimationEnded()` has more than 50%. At exactly 50% the second `isSubAnimation()` block wins, because its own frequency is higher, and
- the `isFullAnimation()` test is entered with 29% (`ended || (...)` stored in one value, as in form 2).

`speed` gets r7 only while the frequencies of the two "ended" blocks together stay about 4300 below that of the final call.
More than 50% on the second point needs a block without a call between the two tests, for example a null test of a converted pointer that GCC removes later. The
source must then convert a `Character*` other than `this`. That is a guess and was not compiled.
