# ASprite::PaintAFrame checkpoint (C6)

- Symbol: `_ZNK7ASprite11PaintAFrameEiiiii`, retail 0x364825 (Thumb), 76 bytes.
- Source: `ASpritePaintAFrame.cpp` (attempt 5, the closest form).
- External: `_ZNK7ASprite10PaintFrameEiiii` (0x3647c5).
- Flags: standard Miami Thumb set (`-O2 -march=armv5te -mthumb -fPIC -ffunction-sections
  -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables
  -mtune=xscale -fno-strict-aliasing`), GCC 4.4.0.

## Attempts (6/6, budget used)

1. Packed 12/9-byte record views, `GetAnim`-style entry `(anims + animation)`,
   `flags ^ (unsigned char)(f << 4)`: entry summed `idx*12 + animations` then `+data`;
   mask emitted as `lsls #28; lsrs #24` (retail: `lsls #4; movs #255; ands`).
2. WCH offset form `bytes + animation*12 + animations`, mask `(f << 4) & 0xff`: mask fixed;
   offsets reassociated, record base no longer hoisted.
3. WCH `bytes + (animations + animation*12)`: same reassociation as 2.
4. Frames pointer first, entry `(char*)((Anim*)bytes + animation) + animations`:
   record path correct; entry still `idx*12 + animations` then `+data`.
5. Locals `frameOffset`, `animationOffset`, `animationBase = bytes + animation*12`:
   address arithmetic now matches retail order exactly. Only remaining diff:
   the `animation*2` temporary is allocated to r6 instead of r7, so the prologue is
   `push {r4,r5,r6,lr}; sub sp,#8` instead of `push {r4-r7,lr}; sub sp,#12`
   (same 76-byte size, register numbering differs throughout).
6. Reordered the two offset loads before the frames pointer: identical to 5.

## Next hypothesis

Retail keeps `animations` (r6) live across the `animation*2` temp, i.e. the
load is ordered before the multiply at RA time. Try an inline `GetAnim()` /
`GetAFrame(int)` helper pair as in `ASpriteConstGetters.cpp` (both already EXACT
there), or a `const` member access through `this->data` twice, to change the
pre-RA live ranges.
