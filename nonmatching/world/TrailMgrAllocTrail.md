# TrailMgr::AllocTrail bounded research

Matched 2026-12-25 in `src/game/world/TrailMgr.cpp`; see `docs/matches/TrailMgr-AllocTrail-research.md`. This file is kept as history.

Miami exports the 70-byte Thumb function at 0x2e2ac5. The full retail bytes and all 35 Ghidra instruction rows agree. The observed direct caller is Vehicle::UpdateCarTireTrails, which stores the returned pointer and tests for null. The selected function has no runtime calls, data symbols or relocations.

The function snapshots its signed count at manager +360 and walks inline 88-byte Trail slots beginning at +4. It checks the flag byte at manager +356 plus the index before reading the Trail's points pointer at +36 and the signed remaining lifetime of the first point at +24. A positive lifetime rejects the slot. The first eligible slot gets flag byte 1 and yields its borrowed inline pointer. An empty or exhausted range returns null. The consumed layout and storage precondition come from native evidence. Complete original class declarations remain open.

The same-symbol matched WCH lead is src/game/world/TrailMgr.cpp:97 at 69988911f45f44aa0abe5305ed57be7161e1d984, Thumb 0x349231 with 62 selected bytes. WCH uses a dynamic pointer array. The source retains the WCH MIT notice at src/game/world/WCH-LICENSE.txt. Live WCH MCP was unavailable.

| Probe | Selected bytes | Raw objdiff on both sides | Change tested |
| --- | ---: | ---: | --- |
| C1 | 68 | 61.971428% | WCH-derived scan with Miami inline slots |
| C2 | 68 | 54.142857% | Rejection-oriented loop |
| C3 | 68 | 74.0% | Exact C1 source with one tested -fno-reorder-blocks option |
| C4 | 68 | 71.542854% | Preincrement in the test with the C3 flags |

C3 scored highest on both sides. It recovers retail's two rejection edges and success fallthrough. Its loop latch still follows success. Retail puts the latch before lookup and skips it on initial entry. The reference selects all 70 retail bytes and has no relocations. Its exterior c046 halfword is outside the symbol and receives no credit.

C1's GCC command succeeded before its comparison worker rejected an empty external binding map. The retained object passed an independent relocation-free read. The original raw diagnostic completed all three reference commands before a guard rejected the reference's 72-byte section. A later guard rejected string-encoded sizes in the first successful objdiff report. The retained reference and report were reused after those checks were corrected. All three reference commands and four objdiff comparisons have preserved zero exit statuses, with no repeated commands.

The inactive source archive removes one surplus trailing newline to satisfy
the repository whitespace check. Every compiled input remains unchanged in
the frozen history; its raw SHA-256 is recorded separately from the archive
source hash. No C++ tokens, declarations or statements changed.

The experimental flag is a tested setting. The original native build flags remain unknown. No linked or production verification was attempted. This inactive archive adds zero function, code, data, dependency or complete-unit credit.

To reproduce C3 with the pinned ARM GCC 4.4.0 on PATH, run from the repository root.

~~~sh
mkdir -p build/nonmatching
arm-eabi-gcc -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -fno-reorder-blocks -c nonmatching/world/TrailMgrAllocTrail.cpp -o build/nonmatching/trail-mgr-alloc-trail.o
~~~

## Attempt count: 6 (limit 6)

C1 to C4 are above. The ledger has one more claim by worker misc-2 without a recorded form; it
is counted as one. The sixth form uses the member arrays of TrailMgr.cpp and
`__builtin_expect(!allocated[i], 0)`: 68 of 70 bytes, 53 bytes different, with the step and the
return block both misplaced. The null-return heuristic gives a free slot 90 percent and the hint
gives about 0, while retail's layout needs a value in between.

## Round 21 diagnosis

The free-slot test gets 90 percent here, from the null return heuristic. In the bbro simulator, a value from 15 to 39
percent gives retail's block order with every other probability unchanged, and 50 percent does not. The call
heuristic alone (29 percent) would fit, for example a dead-trail helper that is still a call at prediction time,
but the null return heuristic would combine with it to about 79 percent. No form was found that avoids that.

Free recheck 2026-12-25 (not counted), `TrailMgr::AllocTrail` (0x2e2ac4): `TrailMgrAllocTrail.cpp` in today's `tu-trail-mgr`: 68/70, 53 differing bytes.
