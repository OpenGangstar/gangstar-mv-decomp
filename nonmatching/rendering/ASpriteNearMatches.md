# ASprite near matches (rendering worker, cross-game reuse batch)

Zero credit. Sources adapted from gangstar-wch-decomp
69988911f45f44aa0abe5305ed57be7161e1d984 src/game/rendering/ASprite.cpp.
Flags: `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
-mtune=xscale -fno-strict-aliasing`. Stopped at the task's stop condition,
not at the attempt budget.

Key Miami finding (verified EXACT in ASpriteAFrameRecords.cpp): records are
packed (bytewise 16/32-bit loads), and frame/module/animation record
addresses are formed as `(blob + index*stride) + sectionOffset`
(`sectionRecord<T>` helper); frame-module records use the typed-array order
`(blob + frameModules) + index*8`.

| Source | Symbol | Retail | Attempts | Remaining difference / next step |
| --- | --- | --- | --- | --- |

GetNumberOfFrameMarkers/GetFrameMarkers later matched (round 2) with the
nested-frame test written `((flags & 15) << 4) & 0x80`; see
src/game/rendering/ASpriteFrameMarkers.cpp.

PaintFModule is exact in the TU source: `transform` is `flags << 4` and is masked with 0xff at each
call. PaintFrame is exact in the TU source: the count is a `const int` read from the
frame record before the loop.
