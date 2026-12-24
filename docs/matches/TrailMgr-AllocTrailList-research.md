# TrailMgr::AllocTrailList

## Update 2026-12-25: matched

The function is byte-exact in `src/game/world/TrailMgr.cpp` (unit `tu-trail-mgr`), after 2 more attempts (8 in all).

- Form 7 uses the real `TrailMgr` members, reads `trailCount` in both loop conditions, and keeps the rollback inside
  `if (found != count)`. With the inline `IsTrailDead` helper of the matched `AllocTrail` it has the right 216 bytes
  and 14 differing bytes, all of them registers chosen by reload.
- Reload takes its registers in turn, in the order of the blocks at that point. The helper has two returns, so jump
  threading in `vrp1` moves the reserving block to the end of the function. Retail's registers require that block
  directly after its test.
- Form 8 tests `!allocated[i] && trails[i].points->remainingLife <= 0` directly. Nothing is threaded, the block stays
  in place, and the function is exact.

The history below is unchanged.

Miami exports the 216-byte Thumb function at 0x2e2b0d. Ghidra and the pinned retail ELF agree across all 108 instructions. WCH commit 69988911f45f44aa0abe5305ed57be7161e1d984 has the matched same-symbol 154-byte Thumb function at 0x348fb5 and its two-pass algorithm in src/game/world/TrailMgr.cpp:27. The source retains the WCH MIT notice. Live WCH MCP was unavailable.

The Miami manager owns four inline 88-byte Trail slots at offset 4, four allocation bytes at 356 and a signed count at 360. An eligible Trail has a clear flag and a first point with signed remaining lifetime at most zero. The first pass writes every eligible pointer and marks its flag regardless of the signed request. A count mismatch can roll back the requested prefix under the positive request and pool-count conditions. That pass can stop at a null entry or pool end. It clears flags without rewriting output pointers. No concrete caller buffer capacity was verified. Valid storage must cover all first-pass writes and contain initialized entries for any rollback reads beyond that prefix.

| Candidate | Selected bytes | Raw objdiff, both sides |
| --- | ---: | ---: |
| C1, in-body null break | 194 | 50.333332% |
| C2, WCH loop-header null condition | 198 | 74.98148% |
| Retail reference | 216 | |

Both GCC originals have two exterior alignment bytes (c046), excluded from the selected sizes. The separate 216-byte reference has a Thumb mapping at offset zero, no exterior bytes, and no relocations anywhere in its ELF. Three GNU reference commands and two real objdiff comparisons completed successfully with all ten captured streams empty. Neither object reached exact verification. C2 is archived because its selected-symbol score was higher on both sides. It shares the rollback address calculation across iterations and saves the same high registers as retail. The retail code still uses a 20-byte local stack frame, spills the list and request, explicitly reloads the pool count after mismatch, and differs in guard and register lifetimes. Two source probes exhausted the grounded differences available in this pass.

This source is inactive. No game code, data, dependency, or complete-unit credit was added.

To reproduce the archived candidate with ARM GCC 4.4.0, run from the Miami checkout with the pinned compiler on PATH.

~~~sh
mkdir -p build/nonmatching
arm-eabi-gcc -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -c nonmatching/world/TrailMgrAllocTrailList.cpp -o build/nonmatching/trail-mgr-alloc-list.o
~~~

## Attempt count: 6 (limit 6)

C1 and C2 are above. The ledger records four more attempts by worker misc-2, without the forms ("same 198B/reload
issue"). It is not certain that those four exclude C1 and C2, so the higher count is used.

Free recheck 2026-12-25 (not counted), `TrailMgr::AllocTrailList` (0x2e2b0c): `TrailMgrAllocTrailList.cpp` in today's `tu-trail-mgr`: 198/216, 180 differing bytes.
