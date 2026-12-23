# DrivingControlHandler / FlyingControlHandler::handleEnterCarButton (nonmatching)

- 0x2c18d0 `_ZN21DrivingControlHandler20handleEnterCarButtonEPK15EvVirtualButton` (204 B)
- 0x2c2380 `_ZN20FlyingControlHandler20handleEnterCarButtonEPK15EvVirtualButton` (172 B)
- Source: `VehicleEnterCarButton.cpp` (former unit `input-vehicle-enter-car-button`), measured under got-tools-v2.

Both compile to the retail size. Instructions, registers, GOT loads and the vtable slots
(Vehicle slot 75 `releaseOccupant(bool, ExitInfo*)` at +300; Character slot 31 at +124)
match. Only the placement of the two success tails differs:

- Flying: retail orders the out-of-line blocks teleport, `stopDriving(false)`, `stopDriving(true)`.
  GCC emits teleport, `stopDriving(true)`, `stopDriving(false)`. The diff is the two swapped
  `movs r1, #0/#1` lines plus the branch offsets.
- Driving: retail puts the `stopDriving(true)` tail before the boat/`isInWater` block and the
  `stopDriving(false)` tail after it. GCC puts both tails after that block.

Five forms were tried and none changed the order: if/else-if chain, early returns, nested
if/else, a shared tail with a bool, a `for (side = 1..0)` loop, and gotos. The last three were worse.
The next thing to try is reordering the boat/water test, or changing branch probabilities without `__builtin_expect`.

Update: the Flying function is matched in `src/game/input/FlyingControlHandler.cpp`.
`__builtin_expect(releaseOccupant(true, ...), 0)` on the first call puts the `stopDriving(true)` tail
last. The Driving function is matched too, in
`src/game/input/DrivingControlHandler.cpp`, on its sixth form: `__builtin_expect(isBoat, 0)` and
`__builtin_expect(releaseOccupant(false, ...), 0)` give the retail order (true tail, boat block, false tail).
