# MiniMap::draw2d (Miami 0x2bc800, 1340 B): nonmatching

Also covers the thunk `_ZThn4_NK7MiniMap6draw2dEv` at 0x2bc7ec (20 B), which the
compiler emits with the member and which cannot be credited before it.

`MiniMapDraw2d.cpp` is the whole candidate unit (tu-mini-map flags). It compiles to
1346 B with every call, constant, stack slot and statement in retail order.
Attempts: 5 of 6. Forms 4 and 5 compile to the same bytes.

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

Remaining differences:

1. The block that tests `object->sceneNode` is duplicated after the unlocked-item test
   (+6 B). Block reordering copies it because the edge to the isVehicle call has
   frequency 271, above a tenth of the entry frequency (2569). Retail does not copy it
   and still places the isVehicle block before the GetFront block (frequency 261). Both
   hold only if the two entry tests let less than about 34.5% through; ours let 35.1%
   through (pointer, call and early-return predictors combined).
2. Register allocation. Retail keeps the GOT pointer in r9 and the first map coordinate in
   r7; ours has the GOT pointer in r7 and the coordinate in r8. In the loop retail has
   `this` r8, GOT r9, flag/marker r10 and clip r11 with the direction pointer spilled;
   ours has GOT r8, flag/marker r9, `this` r10 and direction r11 with the clip pointer
   spilled. The spill costs of clip (5660) and direction (5760) are very close.

Idea for the last attempt: nest the type 24 and kind 5 tests as two `if` statements. That
raises the frequency of the projection call enough to reverse the clip/direction choice.
Combine it with an entry test whose predictors give a lower pass probability.
