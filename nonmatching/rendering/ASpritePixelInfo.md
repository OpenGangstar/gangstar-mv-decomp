# ASprite::GetPixelInfoInFrame: near match (6/6 attempts used)

Retail `_ZN7ASprite19GetPixelInfoInFrameEiiiRiS0_`, Thumb 0x3636b9, 460 bytes,
no calls, one PC literal (0x00ffffff). Zero credit.
Source: `ASpritePixelInfo.cpp` (adapted from WCH ASprite.cpp:572-624). Usual
Thumb flags with `-mtune=xscale -fno-strict-aliasing`.

Size is 460/460; the whole body matches up to +0x19e. The only remaining
difference is the palette-entry address order:

    retail:   lsls r2, r0, #2 ; adds r1, r1, r2 ; ldr r2, [r1, r3]   (data + pixel*4) + paletteOffset
    compiled: adds r3, r2, r3 ; ...                                 (data + paletteOffset) + pixel*4

Attempts: 1 ternary min/max rect (444 bytes, sunk compares); 2 swap-validate
rect (420); 3 WCH Rct<int> with virtual dtor and inline _validate (460,
register allocation differs); 4 WCH-style per-iteration `data` reloads
(differs at +0xec); 5 pixel offset loaded first (same); 6 row folded into the
line pointer, column as index (differs only at +0x19e).

Next (expected to match): compute the colour as
`*(const unsigned int*)((bytes + pixel * 4) + paletteOffset)` — the same
"element first, section offset second" order verified for ASprite records.
