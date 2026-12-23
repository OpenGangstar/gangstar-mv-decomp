# MenuManager::_positionMapOnPoint research

Inactive source for `_ZN11MenuManager19_positionMapOnPointERN6glitch4core8vector2dIfEE`
(Miami retail Thumb `0x357b91`, 584 bytes). Earns no credit.

## Flags

`-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions
-fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`.
External bindings: Application::GetInstance, Application::GetScreenScaleFactors,
Map::getInstance, and PLT `__aeabi_idiv/fsub/fdiv/i2f/fmul/f2iz/fadd/fcmpgt`.

## Decoded behavior

Miami extends West Coast Hustle's routine with screen-scale-aware clamping:
left margin `width / 3`, top margin `height / 8`; right limit
`textureWidth + (scaleX - 1) * 480 + (width / 3) / 3`, bottom limit
`textureHeight + (scaleY - 1) * 320 + height / 8`. The minimap texture size is
read from `Map->texture + 36/40`; world bounds are `Map + 44..56`.

## Current result

584 bytes, the retail size, with `non_reloc_diff` 7. Every instruction and
register agrees. The only difference is two exchanged spill slots: retail
keeps `marginY` at sp+4 and `textureHeight` at sp+12, and GCC uses the reverse.
The source is written for the unit `tu-menu-manager-map`
(`src/game/ui/MenuManager_Map.cpp`).

## Attempts (6 of 6)

1. Straight locals: compiled 229 instructions vs 237. Map bounds loaded lazily.
2. WCH-style variable reuse (`normalizedX -= minX`, `textureWidth += ...`):
   227 instructions. The first-level `f2iz(normalizedX * textureWidth)` and the
   Y equivalent are substituted (TER) into the later offset statements.
3. Diagnostic only: `optimize("no-tree-ter")` reproduces retail's statement
   order. Not usable as a solution.
4. The map ranges are loaded into `rangeX`/`rangeY` and reduced in place, and
   the integer position goes back into `positionX`/`positionY` before the
   offset. Both reuses stop the substitution. 576 bytes, `non_reloc_diff` 241.
5. Named operands for the half extent, the extra size and the limit, which
   keeps the operand order of the additions. 588 bytes, `non_reloc_diff` 199.
6. The Y clamp tests `y >= -marginY` first. With the other order, the "early
   return" predictor weights the Y test 39/61, which moves the clamp blocks and
   exchanges r7 and r8. 584 bytes, `non_reloc_diff` 7. Kept.

## Next hypothesis

Reload gives out spill slots in pseudo-register order. `marginY` needs a lower
number than `textureHeight`, for example through a different declaration or
computation order of the two values.
