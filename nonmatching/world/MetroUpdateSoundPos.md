# Metro::updateSoundPos (nonmatching)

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
