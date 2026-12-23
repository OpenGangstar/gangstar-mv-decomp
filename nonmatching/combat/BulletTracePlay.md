# BulletTraceManager::PlayBulletTrace (matched)

Matched on 2026-12-23 in `src/game/combat/BulletTraceManager.cpp` (unit `tu-bullet-trace-manager`),
form 4: the record is addressed as `traces[index]` each time, not through a reference, and the
direction uses Vector3 operators and `getLength()`. The rest of this note describes earlier forms.

- Symbol: `_ZN18BulletTraceManager15PlayBulletTraceERKN6glitch4core8vector3dIfEES5_bS5_`
- Address 0x30aca0, retail size 532 (0x214).
- Flags: standard Thumb set (-O2 -march=armv5te -mthumb -fPIC -ffunction-sections
  -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
  -mtune=xscale -fno-strict-aliasing).
- External PLT bindings needed: __aeabi_fsub, __aeabi_fmul, __aeabi_fadd, __aeabi_fdiv,
  __aeabi_f2d, sqrt, __aeabi_d2f, __aeabi_fcmplt, __aeabi_fcmpgt, lrand48,
  __aeabi_idivmod, __aeabi_i2f (entries with plt_got exist in other units).

## Attempts
1. Plain trivially-copyable vector3d: compiled 548 bytes ("compiled size differs").
   Logic/float call sequence matches retail from the length computation on; the
   difference is in the record copies: GCC used `ldm rN!, {rX}` struct copies and
   kept `flag` in ip, while retail does three plain ldr/str per vector with an
   incrementing register offset (`str r5, [r7, r0]; adds r7, #4`).
2. (Prepared, NOT run — stop condition reached) Added a member-wise
   `vector3d::operator=` to force scalar copies. This is the current source.

## Next hypothesis (3 attempts left)
Compute the delta as a Vector3 (`Vector3 delta = trace.direction - trace.start;`
with a member operator-) and the length via a `getLength()` member using
`(float)sqrt((double)(X*X+Y*Y+Z*Z))`, then use delta.X/Y/Z in the stretch block.
This changes the order in which GCC forms the record field addresses.
Layout (verified from retail): records of 56 bytes at +0x12c, count at +0x2ec;
record: start +0, direction +12, impact +24, flag +36 (byte), current +40,
progress +44, rate +48, width +52 (=3.0f).
