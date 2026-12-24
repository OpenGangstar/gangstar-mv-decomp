# Character::resetTurning (`_ZN9Character12resetTurningEb`, 0x30d298, 252 B)

Status: nonmatching after 6 attempts (round 7, worker audio). GOT generic mode (got-tools-v2). Census kinds: PLT (soft-float helpers).

Best (the kept source): sizes equal at 252 B, 137 non-reloc diffs.
- The control flow matches retail.
- The block layout matches, using `__builtin_expect(... == -1.0f, 0)`.

Retail:
- Loads X (sl), Y (sb) and -Z (fp).
- Computes the dot product with the -1.0f constant kept in r8.
- Only then initialises the quaternion.
- Builds the vectors afterwards: direction at sp+0x14, down at sp+0x20, and the angle-axis axis at sp+0x2c.

Ours:
- Initialises the quaternion before the loads.
- Uses r7 for the constant.
- Assigns different slots.

Tried:
- Named `direction`/`down` variables: 256 B.
- Inline member expressions: 256 B.
- Inverted `!=` with expect 1: 147 diffs.

Correction (later in round 7): the retail PLT callee at 0x27edcc is `__aeabi_fcmple`, not fcmpeq.
- The source condition is `dot <= -1.0f`.
- The kept source still uses `==`, which emits fcmpeq. The measure ignores reloc fields, so the full GOT run would also differ in that relocation.
- Re-test with `<=`; the block-order heuristics may change with it.

## Round 21 diagnosis (r21-d17; only the saved form was recompiled, no attempt added)

- Correction: the quaternion is set up at the same place in both. Retail does not set it up later; ours only needs an extra move for 1.0f.
- The difference is register choice and `__aeabi_fcmple` against `__aeabi_fcmpeq`. The `__builtin_expect` gives the half turn arm a frequency of
  2, so 1.0f becomes the cheapest value to spill. Written as `<= -1.0f` without a hint, as in `turnToward`, both arms get 50%, and a simulation of
  the allocator gives retail's assignment in full. Form proposed (high).
