# CCustomBatchGridSceneNode::buildMaterialList (0x2d4414, 840 B)

Source: `BatchGridBuildMaterialList.cpp`, a copy of the unit `tu-batch-grid` with the
candidate added. The unit's other 23 functions stay equal at measure with these types.

Status: nonmatching, 6 attempts (limit reached). Ours is 832 bytes. 397 instructions
against 401, and all but three short places are equal, registers and stack slots included.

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
