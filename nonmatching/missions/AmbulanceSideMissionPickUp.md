# AmbulanceSideMission::pickUp (0x2e2fac, 340 bytes)

Status: nonmatching (block order only). Source is in
AmbulanceSideMissionPickUp.cpp.

Best result: right size, every relocation matches. The instructions inside
each block match.

Retail lays out the blocks as: main path, the shared epilogue, the
delivered block (script 78, `mobilize`, `forceDespawn`), then the
pick-up block (script 79, `immobilize`, `enableCheckpoints`). GCC emits the
pick-up block before the delivered block.

These four forms all gave identical bytes:

- `if (timer > 0) return false;`
- `if (timer <= 0) { ... return true; }`
- the negated passenger test with the pick-up block first
- a single `delivered` result variable with if/else

Fifth attempt (worker r4-ui): the early return written as a nested test before
`__builtin_expect(passengerAboard, 1)`. The delivered block now comes before the pick-up block, as
in retail, and the size is 340 against 340. The frame is 80 bytes instead of 72, because the
inline `calculateTime`/`calculateMoney` position temporaries get separate stack slots and two of
their addresses are spilled. Next idea: keep that block order with the position temporaries of
the source in this folder.
