# Player::updateLockTarget (0x32ab68, 348 B): research record

## Update 2026-12-25: matched (round 29, 2 attempts)

Both causes named in round 19 were right:

- The first section tests `locked` and `locking` through an inline accessor (`hasLock`, name inferred). The accessor's own return makes the test
  50 %, which puts the `delockTarget()` block at the end.
- The last test needs 39 % on the edge to `aim(true)`. GCC's early return predictor gives that value when the block with the `aim` call
  jumps to the return instead of standing directly before it. So the `drawWeapon` branch is the last block of the source:
  `if (lockTime) { ... aim(...); } else { drawWeapon(); ... }`. An inline helper for the condition is not enough, because GCC
  inlines it before the profile pass and drops its prediction (attempt 1, one branch different).

`isBusy` in the notes below is `isInSnipingHUD` (slot 5), and the player's `isDead` is `isCovered` (slot 34).

# Earlier notes (the source files and patches they name were removed)

Source: `PlayerLockTarget.cpp` (unit `player-lock-target`, removed from config).
Flags: the standard Miami GCC 4.4.0 Thumb flags.

Best result: the size matches (348 B) and the instructions are the same.
Only the basic-block layout differs:

- The `target == NULL` path (`delockTarget(); goto manual/sticky check`)
  sits at the end of the function in retail. GCC puts it before the
  second `isInAVehicle` block.
- In the final `aim(!(isInAVehicle() || isBusy()))`, retail tests
  `isBusy` with `movs r1,#1; cmp; bne <r1=0 block>`. GCC emits
  `beq <r1=1 block>; b <r1=0 block>`.

These forms gave identical bytes: `!a && !b`, `!(a || b)`, and an explicit
bool local with an if. Neither an int return type on isBusy nor the
`if (!target) ... else if` ordering changed the output. The
`if/else aim(true)/aim(false)` form is worse because it changes register
use.

Field notes: +0x650 lockedTarget, +0x66a aimBlocked, +0x678 lockWithoutAim,
+0x679 manualLock, +0x67a stickyLock, +0x688 weaponDrawTime. Character
base is at +4. Player vtable: +20 isBusy, +72 getWeapon, +136 isDead.

## Diagnosis, round 19 (no new attempt)

The block orders below come from a simulation of GCC 4.4's block reordering on the CFG in the `-fdump-rtl-bbro`
dump of the saved form, recompiled unchanged. The simulation gives the real order of the saved form. The proposed
form itself has not been compiled.

Two differences remain.

1. Position of the `delockTarget()` block. It has frequency 195, and the chain that starts with the second
   `isInAVehicle` block has 122. Retail needs the chain to be the hotter one. With 50% instead of 29% on the
   `manualLock` test the chain's frequencies rise by a factor of 1.73, and the simulation gives retail's order. An
   inline accessor `locked || locking` would give 50% there.
2. The last test. Retail's `bne; b` needs less than 50% on the edge to the `aim(true)` path; the saved form has
   exactly 50%. A `return !(a || b)` in an inline member adds the early return predictor and gives 39%.

Both together give retail's order and branch in the simulation.

Proposed change to the saved form (accessor names invented):

```cpp
    bool isLocked() const { return stickyLock || manualLock; }
    bool canAimOnFoot() { return !(character.isInAVehicle() || isBusy()); }

    // first section
        if (!isLocked()) { /* as saved */ }
    // last statement
    character.aim(canAimOnFoot());
```

Prediction: covers both differences. Confidence: about 45%. No verified code has either accessor. The simulation holds
only with the measured frequencies; when it recomputes all frequencies it does not even give the order of the saved
form. The evidence for item 2 is a snippet that is close to the tail of this function.

Free recheck 2026-12-25 (not counted): PlayerLockTarget.cpp in today's tu-player: 348/348, 53 differing bytes.
