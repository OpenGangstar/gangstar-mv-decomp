# MiniMap::draw2d (Miami 0x2bc800, 1340 B): nonmatching

## Update 2026-12-25: matched

The function (1340 bytes) and its thunk (20 bytes) are byte-exact in `src/game/hud/MiniMap.cpp` (unit `tu-mini-map`), after 3 more
attempts (10 in all). The class view of `MiniMap.cpp` now calls the word at +104 `iconSize` and the word at +144 `northFrame`.

| Form | Change against attempt 7 | Size | Result |
|---|---|---:|---|
| 8 | `left` and `top` worked out before `clip` is written; `position2d()` sets both members to zero | 1340 | 9 bytes: only `border` in r5 instead of r7 |
| 9 | `offset.X` stored before `offset.Y` | 1340 | exact, as its own file |
| 10 | folded into the unit, with the unit's list and class names | 1340 | exact |

What decided it:

- Both causes given under "Round 24" below were right. The zero stores of the default constructors are deleted late, after the constant zero
  has become shared with the last argument of `PaintFrame`. So the zero is live in r4 while `border` is, and `border` cannot take r4.
- `offset.X` is stored first in the source although retail stores `offset.Y` first. The second scheduler exchanges
  the two stores, because the register of `offset.Y` is used again soon after. With the source in retail's order the two values
  live for different times and the allocator hands out r5 and r7 the other way round.

`rotateQuarterTurn` still stands in for retail's local `rotateXYBy(...).clone.0` (0x2bc044, 104 bytes). Its bytes are
checked as a local extra and earn no credit.

The history below is unchanged.

Also covers the thunk `_ZThn4_NK7MiniMap6draw2dEv` at 0x2bc7ec (20 B), which the
compiler emits with the member and which cannot be credited before it.

`MiniMapDraw2d.cpp` is the whole candidate unit (tu-mini-map flags). It compiles to
1336 B. Attempts so far: 7 (form 7 is the one the user allowed on 2026-12-24; it replaces the sixth form here, which
had 1332 B and is in the Git history). Forms 4 and 5 compile to the same bytes. Unlinked object comparison.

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

Differences of the sixth form, all before the loop:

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

## Attempt 7 (2026-12-24, r22-x3): miss

The position and the pixel position are now objects (`mapPosition`, `pixel`). The operand order of the two products is
retail's now, so item 1 above is explained and fixed. 552 of retail's 578 listing lines (instructions and literal words) align, against
576 in the build. Relocated fields are ignored. What remains:

- 0xb4 and 0xc8: retail stores `pixel.X` at sp+8 and keeps `pixel.Y` in sl. The build does the opposite. Making the
  pixel position an object did not change this.
- 0x180 to 0x232: `border` is in r7 in retail and in r4 here. Retail sets the zero constant in r4 at 0x1c2 and loads
  `add r7, sp, #184` at 0x230. The build sets that address at 0x180 and the zero at 0x22e. The clip corner sums at 0x1ec to
  0x204 follow these registers and are one instruction shorter.
- Everything after 0x232 is the same code, two bytes earlier. Retail has a padding `nop` before the last literals; the
  build does not need it.

The form was compiled as its own file, exactly as approved. The body reads `(*it).marker`, while the class view in
`src/game/hud/MiniMap.cpp` calls that member `icon`. A union with both names makes `registerForMapTracking` differ,
so a later match has to be folded into the unit with a rename. `MiniMap::update` is matched and does not depend on draw2d.

## Round 24 (r24-d3): diagnosis, one of two causes explained

Attempt 7 was compiled again unchanged: 1336 bytes, differences as above. Attempts stay at 7.

1. **`pixel.X` and `pixel.Y` exchanged: explained.** Both have the same cost, and the dump shows them level in the spill selection. `pixel.Y` conflicts with the
   address of `clip`, because it is read only after the first store to `clip`. Retail puts that address in sl, the register of `pixel.Y`, so there `pixel.Y` is
   dead before it. Both corner values must be worked out before `clip` is written:

   ```cpp
           const int left = pixel.X - (width >> 1);
           const int top = pixel.Y - (height >> 1);
           ClipRect clip;
           clip.UpperLeftCorner.X = left + border;
           clip.UpperLeftCorner.Y = top + border;
           clip.LowerRightCorner.X = width - border + left;
           clip.LowerRightCorner.Y = height - border + top;
   ```

   `pixel.Y` then has one conflict less, `pixel.X` is spilled first, and `pixel.Y` gets sl.
2. **`border` in r7, not r4: cause only narrowed down.** The zero constant (0x1c2) and `add r7, sp, #184` (0x230) follow from it: the second
   scheduler moves each up to the last use of its register. For `border` to avoid r4, the zero constant must already be live in r4 while `border` is. In our RTL
   it is set only before `PaintFrame`. An earlier zero whose stores are deleted later would do it, for example `ClipRect clip` with the zeroing default
   constructors of irrlicht's `position2d` and `rect`. Whether GCC deletes those stores late enough is not known (low confidence).

No proposal: the second cause is not certain. The first change alone would leave the register difference of `border`.

Free recheck 2026-12-25 (not counted): MiniMapDraw2d.cpp in today's tu-mini-map: 1544/1340, 854 differing bytes.
