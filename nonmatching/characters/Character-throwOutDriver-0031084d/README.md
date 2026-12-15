# Character::throwOutDriver(bool) — nonmatching

- Target: `_ZN9Character14throwOutDriverEb`, Miami Thumb 0x31084d, 436 bytes.
- Source: `CharacterThrowOutDriver.cpp` (reconstructed from Miami retail assembly; WCH has only the native label).
- Flags: the standard Miami GCC 4.4.0 set (`-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`).
- Externals: 13 direct callees, bound by symbol (AnimationManager, PhysicAttributes::SetPhysicInfo, GameObjectManager::isCop, WantedLevelManager, Vehicle::immobilize/openDoorFromInside, Character::isCurrentPlayer/isSeatedInVehicle).

## Status

The compiled output is 428 bytes against 436 in retail. Every instruction sequence matches retail, but the basic blocks are placed in a different order:

1. Retail puts the `left` (animation 160, `ejectSide = 1`) path out of line and the `!left` (161, door check) path inline. The compiled output does the opposite.
2. Retail keeps the cop `WantedLevelManager::incrementMayhemPoints(7)` block inline. The compiled output moves it to the tail.

Because retail places more code before the epilogue, its two early-return branches need `bne/b` long-branch pairs. That accounts for the 8-byte size difference.

## Attempts (pool round 2026-12-15, worker audio)

1. `if (!left) { if (!slot77 || !seated) 161 else open } else 160`: 428 bytes, layout as above.
2. `if (left) 160 else if (slot77 && seated) open else 161`: identical object to attempt 1. The kept source uses this form.
3. Merged `if (!left && slot77 && seated) open else { anim = left ? 160 : 161 }`: the paths merge, which is worse.

## Next hypothesis

Both differences look like GCC's guarded-call (PRED_CALL) branch prediction applied to a different CFG. Investigate an inline helper boundary around the AI-reaction block (isCurrentPlayer/aiSetTarget/isCop) and around the two animation paths, which could change when prediction runs relative to inlining. Do not force the layout with `__builtin_expect`.
