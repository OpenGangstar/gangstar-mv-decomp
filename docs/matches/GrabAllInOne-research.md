# grabAllInOne

Update 2026-12-25: matched in `tu-character`, 0x314b58, 332 bytes, round 33, 4 attempts in that visit (11 in total).

| Attempt | Change | Size | Differing |
| --- | --- | ---: | ---: |
| 8 | the search helper returns an index or -1; the caller creates the scene in `if (slot < 0)` and then reads `gAllInOnes[i][slot]` for both cases | 336 | only two extra loads before `Construct`, and the last branch |
| 9 | the new object in a local, as argument of `Construct` | 332 | 3, only the branch at the end of the outer loop |
| 10 | as 9, with `if (mesh >= 0) { ... }` instead of `continue` | 332 | 226, worse |
| 11 | as 9, the outer loop as `do { ... } while (++i < 4)` | 332 | 0 |

- **Registers.** In the older forms the helper returned the info itself, so the value in the loop, the value after `Construct` and the one used at the end
  were one variable, and all registers around the loop came out in another order. With an index, partial redundancy elimination reuses the pointer that the loop
  has already loaded and inserts the reload only behind `Construct`. That gives retail's `ldr r3, [r7, r1]; ldr r6, [r3, r5]` and all of its registers.
- **Branch at 0x314c82.** Retail has `bne loop; b exit`. With a `for` loop GCC threads the first test, and the rounding leaves the back edge with 0 percent. The block
  reordering inverts a jump whose taken edge is below 50 percent, which gave `beq exit; b loop`. A loop with its test at the end has no first test to thread.
- The helper `findFreeAllInOne` is inferred. Retail has no symbol for it.
- `IReferenceCounted` has its count at +4, behind a virtual table pointer. All other functions of the unit keep their bytes with that.

## Earlier notes (from the near-miss README)

- `grabAllInOne`: calls, blocks and frame are equal. Retail keeps the vector start in ip and the GOT
  offset of `gAllInOnes` in r8, with the count in r5 and the info in r6; ours has room for the start
  and the offset in low registers and swaps r5 and r6, which saves 8 bytes. The search written in
  the function itself, without the inline helper, is further away (356 bytes).
- `grabAllInOne`, `getAttackableTarget`, `pollForCover`, `loadAnimationFiles`, `Update`, `getProperty` and `getClosestVehicleFrom`: not reached.
  `loadAnimationFiles` still waits for `Construct` and `bindAnimation`.
- Free recheck 2026-12-25 (not counted): `grabAllInOne`: `CharacterTuNearMisses.cpp` in today's `tu-character`: 324/332, 189 differing bytes.
- `grabAllInOne` (0x314b58), return visit without a new compile, total still 6. The saved form was rebuilt with dumps: 324 / 332, 188 differing bytes. In today's
  `Character.cpp` it needs `setRenderingLayer` as slot 53 of `ISceneNode`, `AnimatorTreeSelector::reset()`, `treeSelector` for `helperB`, and a `grab()` that
  increments the word at +4 (the class there has the count at +0, because it has no virtual function; that is 3 of the differing instructions).
  Allocation: our search loop has frequency 3035 against 307 before and 157 after it (loop exit heuristic, 4.5%). The vector start is used in the loop, so it gets r1, the GOT offset r0, and
  `index * 2` ip. Retail has `index * 2` in r0, the offset in r8 and the start in ip, so there the loop must weigh less compared with the blocks around it. It
  also ranks the count above the info pointer. No form that predicts this was found. Not compiled: a search in the function that sets `info` and breaks, followed by `if (!info)`.
### Round 30: `grabAllInOne` (r30-w2, 1 attempt, total 7, parked)

- The search was written in the function itself: `info = 0`, a loop that sets `info` and breaks, then `if (!info)` with `resize`, `new` and `Construct`. 328 / 332, 199 differing
  bytes. The loop keeps frequency 3035 against about 300 around it (both exits get the 4.5% loop exit estimate), so the vector start still takes a low register.
  The helper form stays the best one (324 / 332, 189 differing).

- `grabAllInOne`: no attempt, total 7. The IRA dump of the best form was read. Ours colours `info` first (r5), then the count (r6), with the start of the vector in r1, the GOT offset in r0 and the doubled
  index in ip. Retail has the count in r5, `info` in r6, the doubled index in r0, the GOT offset in r8 and the start in ip, and uses r1 for nothing across the loop. No source form that predicts this order was found.
- `grabAllInOne`: only the retail listing and the notes were read again. No source form that gives retail's register order was found.
