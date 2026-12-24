# TaxiSideMission::pickUp (0x2e4954, 404 bytes) - nonmatching (block placement only)

- Symbol: `_ZN15TaxiSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi`, Thumb
  0x2e4955. Area: missions. WCH counterpart: TaxiSideMission.cpp.
- Mode: `miami_got_generic_v1`. Globals (base 0x673b88):
  - `Player::s_player` at +0x2844
  - `PhysicAttributes::MATERIAL_TYPE_SIDEWALK` at +0x1b2c
  - Calls `__aeabi_fadd` through the PLT.
- Flags: usual Thumb set (`-O2 -march=armv5te -mthumb -fPIC -ffunction-sections
  -fdata-sections -fno-exceptions -fno-unwind-tables
  -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`).
- Attempts: 6 (legacy-b, Round 9); budget exhausted.

## Result

The source here gives 404/404 bytes and matching registers. The only
difference is the placement of the `pickupDelay <= 0` test in the
out-of-range early return:

- Retail: `beq` to an out-of-line block (`ldr [r4,#36]; cmp; bgt cont;
  b return_false`) placed right after the return-false epilogue.
- Ours: the test is inline (`bne cont; ldr; cmp; ble return_false`).

Required (each confirmed by the measure):
- The immobilized branch is written first, with
  `__builtin_expect(pickupDelay <= 0, 0)` on its completion path.
- Character vtable +0x108 is setVehicle (66 slots before it).
- getRange takes (300, 400, 600, 700).
- Script 79 runs at pickup and script 78 at completion.

Tried without success:
- `__builtin_expect(!isInCheckpointRange(...), 0)`, alone or nested. This
  puts the block at the far end (beyond `beq.n` range) and swaps r5/r6.
- Expect on the whole condition.
- A goto form.

## Next hypothesis

Retail may have a different condition shape that lets bb-reorder put the
block next to the epilogue, for example `if (isInCheckpointRange(...) ||
pickupDelay > 0) { ...whole body... } return false;`.

## Diagnosis r21-d5 (saved form recompiled unchanged; the proposed form is not compiled)

Both successors of the range test have 50 %, and GCC then follows the block with the lower frequency. `if (isInCheckpointRange(...) || delay > 0) { whole body } return false;` lowers the frequency of the body to 3898, and the simulation gives retail's order below about 4500. The exact `dropOff` has the same shape.

Attempts: 6, and 1 for a changed port with an inline `playerVehicle()` (396 bytes) compared with retail, plus 4 counted for reduced snippets that repeat part of this function (the condition). The limit is reached.
