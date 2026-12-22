# Player::updateLockTarget (0x32ab68, 348 B): nonmatching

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
