# Metro::updateSoundPos (0x3245d4, 324 bytes)

## Update 2026-12-25: matched

Matched with the eighth form, the second one of round 29 (r29-w7). `tu-metro` is exact with 35 functions. The `__builtin_expect` of the old
draft is gone.

Causes, each confirmed by the exact bytes:

- The hearing test (moving and player within 4500 units) is an inline bool helper with `return true` in the middle. That gives the
  branch into the distance block 39 % and the distance test 50 % instead of one call heuristic, so `position` weighs more than the velocity's y
  and gets r7. This was condition 2 of the round 21 diagnosis.
- `b2Body::GetLinearVelocity()` returns a `b2Vec2` by value, as in Box2D. The copy loads y before x. This was condition 1.
- The arm that moves a playing sound stands behind the arm that starts it, so the start needs at least 50 %. With the handle test alone it gets
  28 % (form 7: 324 bytes, only that arm misplaced). In the exact form the test is a bool with two uses, so GCC does not fold the comparison
  into the branch before prediction and applies no opcode heuristic. The first arm keeps its call and the second arm begins with a test, which
  gives the start 79 %. The second test is known to be true and leaves no instruction.

The bytes prove the probabilities, not the wording: `if (playing) ... else if (!playing)` stands for any form in which the handle test is held in a
bool with a second use. The patch `MetroVelocitySoundPos.patch` is removed too, because both of its functions are now matched.

## History before the match

- Symbol: `_ZN5Metro14updateSoundPosEv`, retail 0x3245d4, 324 bytes, area world.
- Mode: miami_got_generic_v1.
  - GOT: `gPhonePerf`, `_ZN6Player8s_playerE`.
  - PLT: `__aeabi_fmul`, `__aeabi_fadd`, `__aeabi_fsub`, `__aeabi_fcmpgt`,
    `__aeabi_fcmplt`.
- Best result: 320 vs 324 bytes. An instruction-level diff (call targets
  ignored) leaves only the velocity length-squared prologue:
  - retail: `ldr r1,[r6,#64]; ldr r3,[r6,#68]; adds r0,r1,#0; mov r8,r3;
    fmul; mov r1,r8; adds r6,r0,#0; mov r0,r8; fmul; adds r1,r0,#0;
    adds r0,r6,#0`
  - compiled: `ldr r6,[r6,#68]` (velocity y reuses the body register),
    and vx*vx goes to r8.
  - Everything else, including the branch layout, matches.
- Also tried: a b2Vec2 `LengthSquared()` accessor (no change); copying the
  velocity to a local (worse, 328 bytes); swapping the handle check and
  `__builtin_expect` (no effect on the diff).
- Compiled in `tu-metro` with the unit's flags (`MetroVelocitySoundPos.patch`), with the velocity
  passed as two values to an inline `lengthSquared(float x, float y)`: 320 bytes, same difference.
  Counting every form named above, 6 attempts are used (limit reached).
- Retail keeps the velocity's y in r8 and its x squared in r6. Ours is the reverse. y cannot take
  r6 when the body pointer is still live at y's load, so y was probably loaded before x and the
  scheduler exchanged the two loads.

## Round 21 diagnosis (r21-d9), no proposal

The saved unit form was recompiled unchanged (320 bytes, same difference). Two conditions are needed for retail's registers:

1. The velocity's y is loaded before x in RTL, so that y conflicts with the body pointer (r6) and x squared can take r6. A local or returned copy
   of a `b2Vec2` with the implicit copy constructor does this: GCC's scalar replacement creates the member copies in reverse order
   (y, then x), and sched2 puts x first again. `body->GetLinearVelocity()` returning `b2Vec2` by value, as in Box2D, would
   be the natural source. A reference, a user copy constructor, or two values passed to a helper load x first.
2. y must be coloured after the pointer to `position` (r7). Both are spill candidates in IRA, and the cheaper one is pushed first.
   Here `position` costs 10416 and y 11472, so y would take r7 even with condition 1. `position` passes 11472 when the
   branch into the player distance block has about 41% (now 29%, call heuristic), or 39% with 61% for the distance test.
   The block layout allows up to 45%.

No source for condition 2 was found. The `__builtin_expect` on the sound handle in the saved form is also a stand-in for an unknown
form, so the structure of the branches is probably still wrong. Attempts: 6.

The round 21 finding about late inlining (r21-d2: a `crossProduct` with a named result) was checked by reading only. None of the four open
Metro functions calls `crossProduct`; in this file only the exact orientation function does. A small vector helper that is inlined late after an early return
could give the 61% of the distance test in condition 2. The 39% of the branch before it would still need a source, so there is still no proposal.

Since 2026-12-24 `MetroPath::updateVelocity` is matched in `src/game/world/Metro.cpp`, with a newer body than the one in
`MetroVelocitySoundPos.patch`. Take only the `updateSoundPos` part of that patch.

Free recheck 2026-12-25 (not counted): `MetroVelocitySoundPos.patch` in today's `Metro.cpp`: 320/324, 176 differing bytes.
