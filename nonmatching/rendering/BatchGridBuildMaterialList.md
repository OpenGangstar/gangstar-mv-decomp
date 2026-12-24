# CCustomBatchGridSceneNode::buildMaterialList (0x2d4414, 840 B)

Source: `BatchGridBuildMaterialList.cpp`, a copy of the unit `tu-batch-grid` with the
candidate added. The unit's other 23 functions stay equal at measure with these types.

Status: nonmatching, 9 attempts. The source is attempt 8 (836 of 840 bytes). One place differs: the multiplication by 12 at 0x2d45c8, and the
literal pool behind it shifts by four bytes. See the last section. The three items below are the state after attempt 6; items 1 and 2 are solved.

Remaining differences:

1. `allocate` (retail 0x2d46d0): retail passes `list + 8`, ours `list`. The allocator is the
   base of STLport's `_M_end_of_storage` proxy, not of the vector. Next form: call
   `list._M_end_of_storage.allocate(...)`, with the `_STLP_alloc_proxy` this file already
   uses for vector<bool>.
2. The end of the append (0x2d4736): retail loads the new length before it stores the
   three pointers. Next form: an inline `_M_set(start, finish, end)`, whose arguments are
   computed first.
3. `materials.size() - 1` times 12 (0x2d45c8): retail uses shift and add, ours `muls`.
   GCC takes this block as cold (frequency below 10), retail does not, while the append
   loop is cold in both. A frequency between the two is needed.

## Findings

- `if (a && b)` where a is a class converted to bool first computes a merged 0/1 value,
  and the test on it is predicted at 50 percent. That discards the lower probability of
  the conditions and kept the append loop hot (rotated and rewritten by ivopts). Nested
  `if`s keep the real probabilities.
- `extern template` on an inline template raises its estimated growth, so GCC 4.4 inlines
  it late instead of early. This changed the stack slot order (append helper) and the
  branch prediction of the caller (`c_str`).
- Boost's `unspecified_bool_type` conversion gives different predictions from a plain
  `operator bool`.
- A by-value begin/end pair gives `cmp it, end`; a separate `end` variable gives
  `cmp end, it`.
- The map header stores need the order parent, color, left, right, count.
- A map iterator struct keeps retail's separate `find() == end()` test.

## Diagnosis, round 21 (r21-d13, no new attempt)

The saved form was compiled unchanged: 832 of 840 bytes. A full body that accounts for each remaining difference is in the
round 21 proposal 0x2d4414: `get()` on the material pointer, which raises the block frequency from 8 to 10.9 and
so past the limit for shift and add, and an allocation through the proxy at `_M_end_of_storage`. Not compiled,
because the limit of 6 attempts is reached.

## Attempt 7 (r22-x4, 2026-12-24)

The user allowed one further compile, of the text in rollout/r21/ask-2/0x2d4414.md (`get()`, `_M_set`, the allocation through the proxy at
the storage end, and `material.get()` as the test). 836 bytes, retail has 840; 667 bytes differ outside relocations, most of
them shifted.

- Settled: difference 1 (`allocate` gets `list + 8`), difference 2 (the end pointer is computed before the three stores) and difference 3
  (shift and add in place of `muls`) no longer appear in the aligned comparison.
- New: the register allocation turns, as the proposal named as a risk. Retail keeps `x` in fp and spills the address of the list at sp+112 to sp+16.
  Ours keeps that address in fp and spills `x` to sp+12. The slots sp+8 to sp+20 rotate with it.
- New: the block at retail 0x2a4 (`ldr r2, [sp, #24]; ldr r0, [r2, #0]; b.n 0x236`) is missing; ours branches straight to 0x236.
- New: the material pointer is kept in a stack slot over the parameter test, where retail reads it again.

Edits 1 and 2 of the proposal should be kept. The higher frequency after `material.get()` is the probable cause of the new differences; this was
not tested. The form of attempt 6 is in the Git history of this file (commit cde794de).

Attempts so far: 7.

## Round 29 (r29-w5, attempts 8 and 9, parked)

- Attempt 8 (now the source): attempt 6 with the allocation through the proxy at the storage end and with `_M_set`, and `if (material)` as before.
  836 bytes, 354 differing bytes, all from one place. Retail computes the index times 12 with shift, add, shift; ours loads 12 and uses `muls`.
  Registers and stack slots are retail's, so the new differences of attempt 7 did come from `material.get()`.
- Attempt 9: `if (texture && strcmp(...) != 0)` as one condition. Identical bytes. The profile gives the body 11, but jump threading makes a copy of the
  flag block with 8, the frequency of the edge from strcmp, and merges the body's first block into it.

The block with the multiplication has frequency 900 x 0.067 x 0.512 x 0.72 x 0.72 x 0.5 = 8. From 10 on GCC prefers speed and emits shift and add. The loop of the
reallocating append must stay below 10, so the wanted range is about 10 to 13. Changes that reach it on paper: 0.72 instead of 0.512 for `if (material)`
(the guarded block must then not begin with a call), or more than 0.62 for the strcmp test. `texture.get()` alone gives 9.4 and is not enough.

Attempts so far: 9.
