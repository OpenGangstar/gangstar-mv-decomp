# SpawnPoint::add

## Update 2026-12-25: matched (r30-w5, 1 attempt in this visit)

EXACT in `tu-spawn-point` (180 bytes); now a selection instead of an open extra. The body is the round 29 form. The change is an
`extern template` declaration of `vector<SpawnPoint*>::_M_allocate_and_copy`. GCC then leaves it as a call in the early inliner,
predicts its branches in its own body, where the early return heuristic applies to the copy (78.3% instead of 69.8%), and inlines it
afterwards. That makes the old start cheaper to spill than the GOT offset and swaps r5 and r6, as the round 29 note calculated.

The declaration stands for something in retail's headers that is not known. Retail keeps the same member of
`vector<const SpawnPointInfo*>` out of line at 0x32cda0, so there too it was not inlined early.

The local clone of `_M_fill_insert_aux` in this unit is now `.clone.6`; the configuration follows.

The text below is the history before the match.

- Symbol: `_ZN10SpawnPoint3addEPS_`, retail 0x32e2bc, 180 bytes, area world.
- Mode: miami_got_generic_v1 (GOT slot `_ZN10SpawnPoint13s_spawnPointsE`; PLT `memcpy`;
  callees `_Z11CustomAllocj`, `_Z10CustomFreePvi`, non-clone
  `_ZNSt6vectorIP10SpawnPoint13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb`).
- Source: `src/game/world/SpawnPoint.cpp`, where the function is an uncredited open extra of
  tu-spawn-point since round 17 (the saved form, with the unit's vector and flags).
- Best result before round 29 (got-tools-v2): size 180/180, diff_bytes=78,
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

## Round 29 (r29-w7, 3 attempts)

The form without the outer test is right: `s_spawnPoints.reserve(2000); s_spawnPoints.push_back(point);`. The size is 180 bytes, every block is in
retail's order, and 36 bytes differ outside relocations (98 before). It is now the uncredited open extra in the unit.

| Form | Result |
|---|---|
| `reserve(2000)` without the outer test | 180/180, 36 bytes; saved in the unit |
| the same with STLport's own `reserve`: the `max_size()` test, and `_M_allocate_and_copy` as a member template that takes the count by reference | the same code |
| the same with a second instance of `reserve`, for the `SpawnPointInfo` vector, which retail has at 0x32cdc0 | the same code for `add`; the instance has 136 bytes against 112, because `_M_allocate_and_copy` is inlined into it and retail calls it (0x32cda0) |

What is left is one exchange: retail has the old start in r5 and the GOT offset of the vector in r6, ours the reverse. The scratch registers
r1 to r3 follow from it. The allocator takes the cheaper value later. The offset costs 33,016 and the start 32,800, so 0.7% is missing. The start gains
when the copy inside `reserve` is more likely. It has 69.8% (pointer test 85%, call 29%) and needs 75.2% or more. With the early return
heuristic of a function that ends after the copy it has 78.3%. This is what GCC predicts in `_M_allocate_and_copy` and in
`__ucopy_trivial` when they are not inlined early. Retail keeps `_M_allocate_and_copy` out of line for the other vector, so there it
is above the inline limit. What makes it larger in retail is the open question; the answer should match all three functions.
