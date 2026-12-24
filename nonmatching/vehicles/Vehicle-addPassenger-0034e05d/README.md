# Vehicle::addPassenger (0x34e05c, 156 B)

Symbol: `_ZN7Vehicle12addPassengerEP9Character`. Status: nonmatching after 6 attempts (cap reached) (got-tools-v3.1, GCC 4.4.0, standard Miami GOT flags). The fifth attempt's source edit failed to save (the disk was full), so it rebuilt the fourth attempt's source unchanged.

The function is `passengers.push_back(passenger)` on an STLport `vector<Character*>` at +1040, with the push_back and `_M_insert_overflow` growth path inlined. `VehicleAddPassenger.cpp` models the vector as a layout view and writes the STLport growth out:
- `_M_compute_next_size` without length checks;
- `__copy_trivial` via memmove;
- `std::allocator<Character*>::allocate(n, n&)` and `deallocate` as externs.

Results:
- Best: 156/156 B with 79 non-relocation byte differences (`addpass-a1`, the first version).
- Current file: 160/156 B with 80 differences. It reproduces retail's `len = size + max(...)` default-1 form.

Remaining difference: branch layout. The current source also differs in end-store scheduling: retail stores `start` before computing `endOfStorage`. Retail keeps the `size != 0` and `bytes != 0` (memmove) paths as fallthrough; GCC moves them out of line.

These had no effect: writing the copy as a ternary; moving the overflow function out of the class with internal linkage.

Attempt 6 (round 12 resume) was a diagnostic: the same source with a per-unit `-fno-reorder-blocks`. The two small blocks (`len = size`, and the memmove path) then come out inline as in retail. But the overflow path ends with its own epilogue instead of retail's `b` to the shared fast-path epilogue, so the result is 156/156 B with the first difference at +0x1a (the `beq` target). Retail therefore uses block reordering but with different branch probabilities. It is not a flag difference.

Next hypothesis: the probabilities come from where `_M_insert_overflow` is inlined. Profile estimation in the callee alone, with `fillLength` still a parameter, versus after early inlining with `fillLength == 1` constant. The PRED_CALL heuristic on the memmove branch may also matter. A form that early-inlines with constant fill (for example a separate `pushBackOverflow()` that is `inline` and takes no fill argument) is untested.

## Diagnosis, worker r21-d24 (no attempt used)

The saved form was rebuilt unchanged and gives the block order 2 3 9 4 6 8 5 7; retail has 2 3 9 4 5 6 7 8. The block
reordering simulator gives the retail order when the overflow path has 15% (pointer heuristic alone, not combined with the early
return) and the memmove arm at least 39%. With 21.6%, as here, no memmove probability gives it. The end stores have the order of
`_M_set(newStart, newFinish, newStart + length)` in the exact `SideMission::getCheckpoints`. A full text is in
`rollout/r21/proposals/0x34e05c.md` of the pool. It has not been compiled (6 of 6 attempts used).
