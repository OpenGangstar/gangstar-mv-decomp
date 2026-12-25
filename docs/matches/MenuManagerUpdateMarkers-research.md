# MenuManager::updateMarkers (nonmatching)


## Update 2026-12-25 (r30-w6): matched

`MenuManager::updateMarkers(int)` is in `src/game/ui/MenuManager_Map.cpp` and is byte-equal (392 bytes); the whole unit is
exact. Attempts 8 and 9, 9 in total.

| # | Change | Size | Differing bytes |
| --- | --- | ---: | ---: |
| 8 | the window test in an inline member `isInWindow(x, y)` that returns the whole condition | 396 | 147 by position, one exchanged operand pair when aligned |
| 9 | attempt 8 with the texture width converted to float before the inverse scale is computed | 392 | 0 |

Causes: the bool of the inline function joins the four tests before the branch estimates are made. Jump threading separates them
again, but the tests keep 50% each instead of the call and else-arm estimates, so the references of `top`, `y` and the
marker arm weigh less. `x` is then coloured before `y`, the texture height gets r9, and the frame drops to 36 bytes. The
second point is the operand order of `width * inverse`: the value with the lower SSA version comes first, so the float width must be
named before the inverse. The text below is the earlier history.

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

## Attempt 7 (worker r22-x7, 2026-12-24; attempts so far: 7)

The user approved one more form, the text of `rollout/r21/ask-2/0x358560.md`. It was compiled once in
`src/game/ui/MenuManager_Map.cpp` with the flags of `tu-menu-manager-map`: `MenuManagerUpdateMarkers-attempt7.patch`. The unit has its
own `std::list` for the touch points, so the iterator view of MiniMap.cpp is a specialization of it for `TrackedObject`.

- 392 of 392 bytes (attempt 5: 400), 91 bytes differ outside relocation fields. The six other functions of the unit keep their
  bytes (object comparison).
- Equal now: the four map bounds loaded together (+0x4e), and the whole marker loop (+0x112 to +0x150) apart from the register that
  holds `elapsed` (r8 in retail, sl here).
- The frame is 44 bytes, retail's is 36. The texture height is still spilled (sp+4); retail keeps it in r9. Two words are saved in
  retail: this one and one that shifts the two position vectors.
- Retail holds `top` in r9 and `left` in sl after their compares, and `x` in r5. Here `x` is in r8 and `top` in r7.
- `markerY` is subtracted before `TargetMarker::getInstance` (+0x162); retail subtracts after the call (+0x16a). The expectation
  that GCC moves the subtraction behind the call was wrong for this form.
- `markerX`: retail computes `(offsetX - left) + x` completely before the call; here the last addition comes after it.

Another form needs the user's permission.

## Round 24 (r24-d3): diagnosis, no proposal

Attempt 7 was compiled again unchanged: 392 bytes, differences as above. Attempts stay at 7.

All remaining differences are one register allocation difference; the source order is right:

- The IRA dump colours `y` (r205) before `x` (r194). `y` takes r5, `x` moves to r8, and no register is left for the texture height. If `x` came first, the
  registers worked out by hand are retail's throughout: `x` r5, `y` r7, `elapsed` r8, `left` and the X ratio sl, `top`, the height and its product r9, with
  only `maxY` and `position.Y` spilled (frame 36).
- The place of `y - top` follows from that. In the RTL the subtraction is behind the call here too. With `top` in r7 the second scheduler moves it up
  in front of the call; with `top` in r9 it needs a scratch register and stays.
- `y` is pushed late because the spill selection passes it over: its priority would be 106 to 129 when candidates with 120 to 172 are taken. Why it is
  passed over is not explained, so I know of no source change that would turn the two round.
