# WeaponManager::nextWeapon (nonmatching)

0x2c7c0c, 94 bytes (compiled 94), 6 attempts, at the limit. The saved form differs from retail in one
instruction: `cmp r3, r4` where retail has `cmp r4, r3` (+0x24, the test of `i` against `infos.current`).

`addWeapon`, `unlockWeapon` and `isWeaponUsableFromVehicle`, which used to be here, match and are in
src/game/combat/WeaponManager.cpp, unit `tu-weapon-manager`. The function needs only externals: the
Weapon predicates and WeaponManager::isWeaponUsable. Flags are those of the unit.

## The layout, solved by attempt 6

Attempts 1 to 5 (for(;;) with breaks; do/while with separate wrap ifs; inverted found-test with continue;
`while (true)` with `else if (i <= 0)` for the second wrap and a break at the end; a `done` flag as the loop
condition) all tested `isLocked() || !isWeaponUsable()` in one condition. With calls in the operands GCC 4.4
stores that condition in a temporary and tests it once more. Jump threading removes the second test, but
the compare block at the end of the loop keeps the frequency 1450 of 10000. Block reordering rotates a loop
only when its back edge has more than 4/5 of the header's frequency, so it did not rotate this one.

Two nested `if` statements have no temporary. The compare block then has frequency 9869, the back edge
8490, and the loop is rotated so that the step is its last block. That is the retail layout.

## The next form

The compare is the only difference left. In `if (i == infos.current) break;` the front end puts the
member first. The `do { ... } while (i != infos.current);` of the earlier forms gave `cmp r4, r3`. The same
nested tests inside that `do`/`while` have the same control flow, so they should give retail's bytes:

    do {
        ... wrap i, then the two nested ifs with the store and break ...
    } while (i != infos.current);

It would be the seventh form, so it was not compiled.

## isWeaponUsableFromVehicle (0x2c7b78), matched with the fourth form

The cause was the same. `a && b` with calls gets a temporary, so the call after it is not seen as a block that the
first test guards. The first test then gets 13.7% (constant compare and guarded call), and the block of the
second test has frequency 1371. As nested `if` statements both successors of the first test contain a guarded
call, the two predictions cancel, and the block gets 2800. Block reordering takes it one round earlier,
before the `isTwoHanded` chain, as in retail.
