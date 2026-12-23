# tu-transformation: Transformation.cpp

TU unit for `Transformation.cpp` (file symbol 13304, Game/Gangstar), source
`src/game/characters/Transformation.cpp`.

All 17 selectable functions, 512 bytes, already verified on main. They come from
transformation and transformation-deleting-destructor, which were absorbed whole.
`_GLOBAL__I_` (28 bytes, `vHalf`) is matched.

Notes:

- `grabSceneNode` is the key function, so `_ZTV14Transformation` is emitted here as an
  uncredited extra. The LevelObject slots follow the retail vtable (52 slots).
  `grabSceneNode` now reaches `GetPosition`/`GetRotation` through ordinary virtual calls.
- The constructor initialises a zero position and an identity rotation.
- tests/test_got_generic_v3.py used the removed transformation-deleting-destructor
  unit as a fixture. It now keeps that unit's last spec inline. That fixture and the
  test_got_generic.py destructor fixture now point at `Transformation.cpp`.
- Flags: the Vehicle.cpp TU set.

Verification: `tryunit tu-transformation` prints EXACT for all 17 symbols, rc=0
(got-tools v3.7.5).
