# MenuManager::updateMarkers (nonmatching)

Source: [MenuManagerUpdateMarkers.cpp](MenuManagerUpdateMarkers.cpp). This is the best of 6 forms.

| Symbol | Address | Size | Best result |
| --- | --- | --- | --- |
| `_ZN11MenuManager13updateMarkersEi` | 0x358560 | 392 | 400 B; logic and call sequence equal; one extra stack spill |

Flags: the usual Thumb set, mode `miami_got_generic_v1`.

Unit context:
- Externals:
  - `Map::getInstance`, `TargetMarker::getInstance`, `AnimObject::UpdateFrame(float)`
  - `__aeabi_fdiv`, `__aeabi_fmul`, `__aeabi_fsub`, `__aeabi_i2f`, `__aeabi_f2iz`
- GOT globals: `Player::s_player` 0x6763cc and `CHudManager::s_hudManager` 0x67702c.
- The full unit JSON is in ui-2's `build/ui-2-tools/updatemarkers_unit.json`.

Recovered facts:
- The position comes from the player's second base (+4, vtable slot +92). The vehicle
  (primary vtable +68) overrides it.
- The vehicle position goes through a temporary and an assignment. Retail's
  temp-plus-3-word copy needs a vector3d with user-defined constructors, copy constructor
  and operator= (irrlicht style). This part now matches.
- Scaled map size is computed inline. GCC sinks the y-path arithmetic past the x < left
  check; the height load stays early.
- TargetMarker: visible flag at +16, x at +20, y at +24.
- Minimap markers whose flag (+16) is set get `UpdateFrame((float)elapsed)`.

Remaining difference:
- Retail loads the map bounds in the order +48, +52, +44, +56. It keeps the texture
  height in r9 and spills only maxY and position.Y (36-byte frame).
- GCC loads +44, +48, +56, +52 and spills the height as well (44-byte frame).

Forms tried:
1. Plain assignment from the vehicle call: GCC writes straight into the position, with no temporary.
2. An explicit temporary: GCC scalarized the position.
3. operator= only.
4. Constructors only (same bytes as form 1).
5. Constructors, copy constructor and operator=: closest, kept.
6. Form 5 plus a WCH-style `rect<float>` bounds object: further away.

## Diagnosis, round 21 (2026-12-24, r21-d16)

Only the saved form was compiled, unchanged. All differences have a cause, and
`rollout/r21/proposals/0x358560.md` in the pool folder holds a complete body (medium confidence):

- `maxX` has one use, so its load moves behind the first subtraction and the Map pointer has to live across the
  call. The `rangeX = map->maxX; rangeX -= minX;` form of `_positionMapOnPoint` keeps all four loads together.
- `y - top` must be computed before `TargetMarker::getInstance`. GCC moves the subtraction behind the call, but uses the
  `top` already loaded for the condition.
- The marker list is the STLport list of MiniMap.cpp (`begin()` before `end()`), advanced separately in both branches.
