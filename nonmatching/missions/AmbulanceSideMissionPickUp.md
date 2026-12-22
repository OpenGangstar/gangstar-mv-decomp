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
