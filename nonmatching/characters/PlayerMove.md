# Player::move (nonmatching)

| Symbol | Address | Size | Source |
| --- | --- | --- | --- |
| `_ZN6Player4moveEff` | 0x3297a0 | 656 | [PlayerMove.cpp](PlayerMove.cpp) |

Compiled inside `src/game/characters/Player.cpp` with the flags of unit `tu-player`; the object is
660 bytes. Everything agrees except one flag test and the zero that follows it. Zero match credit.
The thunk `_ZThn4_N6Player4moveEff` (0x32978c, 20 bytes) waits for this body.

```text
retail: ldr r3, [r4, r3]; lsls r0, r3, #15; bmi ...; movs r3, #0; str r3; strb r3
here:   movs r3, #0x80; lsls r3, r3, #9; ands r3, r2; mov r8, r3; bne ...; mov r0, r8; str r0; strb r0
```

After the `movementFlags & 0x10000` test GCC knows that the masked value is zero and stores that
register into `drivingState` and `coverFlag`, so the mask cannot fold into the shift.

Forms tried (6): the plain condition with `if (time == 0) ... else if`; the same with the branches
swapped (this fixes the block order); `__builtin_expect(..., 1)` on the pair, which is the form
`Player::toggleInCover` matches with 0; an inline test through a `bool` local; a bitfield (668
bytes, loads a byte); `~movementFlags & 0x10000`. All but the bitfield give the same flag test.

`Character::drawWeapon`, `Character::getInVehicle` and `Player::initDriving` have a related
difference on their 0x10000 tests.
