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
| ASpritePaintFModule.cpp | `_ZNK7ASprite12PaintFModuleEiiiii` | 0x364681, 322 | 4 | Attempt 4 (`int transform = (flags & 15) << 4; if (transform & 0x80)`): 316 vs 322 bytes. Addressing matches; compiled masks once (`lsls #4; and 255; tst 128`), retail keeps the unmasked `flags << 4`, tests bit 7 with `lsls #24; bmi`, and applies `& 255` separately at each call site. Next: `int transform = record->flags << 4;` tested as `transform & 0x80`, passing `flags ^ (transform & 0xff)`. |
| ASpriteNameLookup.cpp | `_ZN7ASprite10GetAnimIdxEPKc`, `_ZN7ASprite11GetFrameIdxEPKc` | 0x3639a1/0x3639fd, 90 each | 2 | 78 vs 90 bytes both times. Attempt 2 hoisted the typed section base before the loop: GCC then walks one pointer IV (`r4 += 12`) and computes the base before the count test; retail computes `section + blob` after the count test, keeps it in sl and steps a separate byte offset (r5 += stride) plus index r4 (6 registers, r3 pushed). Next: base as `section + (int)blob` integer arithmetic, or an explicit byte offset variable. |
| ASpritePaintFrame.cpp | `_ZNK7ASprite10PaintFrameEiiii` | 0x3647c5, 94 | 2 | Attempt 2 (`sectionRecord<Frame>` order, retained source) is 94/94 bytes and identical except the loop test at +0x4e: compiled `cmp r4, r5; blt` (i < count), retail `cmp r5, r4; bgt`. Next: `int count` instead of `short`, or a `count > i` / down-counting loop form. |

GetNumberOfFrameMarkers/GetFrameMarkers later matched (round 2) with the
nested-frame test written `((flags & 15) << 4) & 0x80`; see
src/game/rendering/ASpriteFrameMarkers.cpp.
