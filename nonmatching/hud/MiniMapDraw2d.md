# MiniMap::draw2d (Miami 0x2bc800, 1340 B): nonmatching

Also covers the thunk `_ZThn4_NK7MiniMap6draw2dEv` at 0x2bc7ec (20 B), which the
compiler emits with the member and which cannot be credited before it.

`MiniMapDraw2d.cpp` is the whole candidate unit (tu-mini-map flags). It compiles to
1332 B, with 548 of retail's 575 instructions aligned (attempt 5: 1346 B and 459).
Attempts: 6 of 6. Forms 4 and 5 compile to the same bytes. Unlinked object comparison.

What settled each region:

- `rect<float> bounds = map->bounds`, the pixel offset and the marker centre must be
  objects built by inline constructors. On ARM a constructor returns `this`, so its
  inlined body ends in a label and starts a new basic block. Out-of-SSA then cannot
  sink the values into their later uses. Plain local variables are sunk.
- The clip rectangle is filled member by member, not through a constructor.
- The icon loop needs the STLport iterator shapes of EventManager.cpp: `begin()` and
  `end()` return iterators and `operator!=` takes a `const_iterator` by value. This gives
  retail's sentinel-first compare and keeps the `s_type` GOT load inside the loop. The
  open MiniMap list functions should use the same shapes.
- The word at LevelObject+16 must be a pointer, which lowers the isVehicle path.
- `rotateQuarterTurn` stands in for retail's LOCAL `rotateXYBy(...).clone.0` at 0x2bc044
  (104 B). It needs a `local_extras` entry once the function is selected. A second
  caller, `_calculateXYOffset`, would let GCC create the clone itself.

Attempt 6 replaced the combined entry test with two early returns, and the type 24, kind 5, wanted
level and unlocked tests with nested single `if` statements. That removed the duplicated `sceneNode`
block and gave the icon loop retail's registers.

Remaining differences, all before the loop:

1. 0xa8 to 0xc8: the two products `mapX * width` and `mapY * height` pass their operands to
   `__aeabi_fmul` in the opposite order, and `pixelX` and `pixelY` have exchanged places (retail keeps
   `pixelX` at sp+8 and `pixelY` in sl).
2. 0x17e to 0x230: `border` is in r4 where retail has r7, and the clip address and a zero
   constant are set up at different points. This probably follows from 1.

## Round 21 (r21-d20)

The saved form was compiled again without a change: 1332 bytes. The order of the two products is decided in the front end: GCC puts a plain variable last in a
product, and `mapX` and `mapY` are plain variables. Members of a position object keep retail's order. A complete proposal
with `position2d<float> mapPosition` and `Point pixel` exists (rollout/r21/proposals/0x2bc800.md). The exchange of `pixelX` and `pixelY`
between the stack and sl is not explained with certainty. It has not been compiled. Attempts: 6, unchanged.
