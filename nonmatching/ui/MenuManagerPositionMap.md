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

## Attempts (3)

1. Straight locals: compiled 229 instructions vs 237. Map bounds loaded lazily.
2. WCH-style variable reuse (`normalizedX -= minX`, `textureWidth += ...`):
   227 instructions. The first-level `f2iz(normalizedX * textureWidth)` and the
   Y equivalent are substituted (TER) into the later offset statements.
3. Diagnostic only: `optimize("no-tree-ter")` reproduces retail's statement
   order (pointX computed right after its multiply, `i2f(width)` before
   `i2f(pointX)`), confirming the remaining difference is temporary expression
   replacement, not semantics. Not usable as a solution.

## Next hypothesis

Find a source shape that blocks TER for `pointX`/`pointY` without extra code:
a reused variable whose partition is redefined between definition and use
(e.g. one shared texture-size float, or the int result assigned to a reused
local), or a basic-block boundary between the conversion and the offset.
