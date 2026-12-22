# Path::addWaypoint research

Inactive source for `_ZN4Path11addWaypointEN6glitch4core8vector3dIfEE`
(0x327299, 444 bytes). No credit and no WCH counterpart.
Flags: default Miami set. Externals: `CustomAlloc(unsigned)`, `CustomFree(void*, int)`,
PLT `__aeabi_fsub/fmul/fadd`, `__aeabi_f2d` (0x27ecdc), `__aeabi_d2f` (0x27eba4),
`sqrt` (0x27e730) and `memmove` (0x27e538).

## Layout and behaviour

- Path +0x68: STLport `vector<vector3df>` (waypoints).
- Path +0x74: `vector<float>` (cumulative distances).
- The function appends `distance = back(distances) + point.getDistanceFrom(back(waypoints))`, or 0 when the path is empty.
- Both `push_back` calls are inlined, including `_M_insert_overflow`:
  - The float vector uses the trivial path (memmove).
  - The vector3d vector uses the element-copy path, and its `_Destroy_Range` reduces to the pointer passed to CustomFree.

## Attempts (2)

1. A reduced STLport model (kept source): **same size, 444 bytes**. Block order differs: retail puts the distance computation out of line, with `count == 0` falling through to the pushes. Ours uses the r9/fp callee saves, and the overflow paths are ordered differently.
2. if/else spelling of the distance: no change.

Parked early (2 of 6) because the remaining gap needs the real STLport 5 `vector.h` / `_vector.c` code shape rather than a reduced model.

## Next hypothesis

Use the STLport `_M_insert_overflow_aux` and `__ucopy` / `_Destroy_Range` templates verbatim, with `__type_traits` for the user vector3d. The distance branch may come from an `empty()` test.
