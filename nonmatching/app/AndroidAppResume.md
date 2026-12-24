# appResume (0x372c84, 248 B) - nonmatching

Source: `AndroidAppResume.cpp`, C linkage, unit `tu-android-app`. It is the best form of the earlier pool work (worker
legacy-b), copied unchanged. 8 attempts, limit reached. Recompiled unchanged by r21-d19: 244/248 bytes, 121 differ.

- With `gUseSounds = !(a == 0 || a == 1)` the two stores become one. Retail has two stores in two blocks, so the source has
  an `if`/`else` with a store of `false` and a store of `true`.
- The earlier `if`/`else` form had 260 bytes: bb-reorder duplicated the block that follows the two stores (the `count == 1` test).

## Block-order analysis (r21-d19, simulator only)

A model of the `if`/`else` form with GCC's predicted probabilities gives exactly the layout of the 260-byte listing, including the
duplicate. Retail's layout, without the duplicate, needs two things:

| Edge | `if`/`else` form | Needed |
| --- | --- | --- |
| `count == 1` true (to the test of the type-2 flag) | 28% | at least 29%, below 50% |
| last `else if` true (type 2 log block) | 39% | 20% to 33% |

1. The block of the `count == 1` arm must be placed before the block with the second `nativeGetDeviceSoundType()` call, which has 29% (call
   heuristic). The duplicate then does not appear, because the successors of the copied block are already placed.
2. The log block must stay below 20% of the entry frequency. A comparison `type == 2` at the last `else if`, instead of the `bool`, gives
   20% (28% combined with 39%) and is enough for this point.

No source form was found for the first point: 28% is the value of a plain comparison with a constant. Changing only the second point still gives the duplicate
in the simulator. No complete proposal.

Free recheck 2026-12-25 (not counted): AndroidAppResume.cpp in today's tu-android-app: 244/248, 121 differing bytes.
