# SpawnPoint::add (nonmatching)

- Symbol: `_ZN10SpawnPoint3addEPS_`, retail 0x32e2bc, 180 bytes, area world.
- Mode: miami_got_generic_v1 (GOT slot `_ZN10SpawnPoint13s_spawnPointsE`; PLT `memcpy`;
  callees `_Z11CustomAllocj`, `_Z10CustomFreePvi`, non-clone
  `_ZNSt6vectorIP10SpawnPoint13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb`).
- Source: `src/game/world/SpawnPoint.cpp`, where the function is an uncredited open extra of
  tu-spawn-point since round 17 (the saved form, with the unit's vector and flags).
- Best result (got-tools-v2): size 180/180, diff_bytes=78,
  non_reloc_diff=57, first_non_reloc_diff=0xd.
- Remaining differences: r5/r6 swapped (retail keeps the old start in r5 and
  the GOT offset in r6) and basic-block order. Retail places the push_back
  store as the fall-through after the reserve, then the capacity-ok path,
  then the `_M_insert_overflow` call, then the null-start allocate. The
  compiled version makes the overflow call the fall-through.
- Tried: `__builtin_expect` on the capacity check, on push_back and on the
  null start (each one alone); STLport-shaped `_M_allocate_and_copy`,
  `__ucopy_trivial`, `_M_clear` and `_M_set` helpers; an explicit capacity
  guard in add (this one gave the best result); both operand orders.

## Round 21 diagnosis

The outer `capacity() < 2000` test gets 39 percent, from the early return (61) and call (29) heuristics, because
`reserve` is still a call when branches are predicted. Retail has the reserve body inline, so its test needs
more than 50 percent. The r5/r6 swap follows from the same frequencies. Inside `reserve` the capacity test
gets 61 percent, so a form without the outer test is the lead. It is not proposed, because the earlier
forms without that test were not recorded in full.
