# displayNumberWithHUDSprite<int/unsigned/float> (nonmatching)

Source: `HudSpriteNumber.cpp`, one template with three explicit instantiations. Results are from the standalone probe with `-fstack-protector`; no unit was created.

| Symbol | Address | Size | Diff lines |
|---|---|---|---|
| `_Z26displayNumberWithHUDSpriteIiEvT_iiPKc` | 0x2891f4 | 480 B | 22 |
| `_Z26displayNumberWithHUDSpriteIjEvT_iiPKc` | 0x28d418 | 480 B | 20 |
| `_Z26displayNumberWithHUDSpriteIfEvT_iiPKc` | 0x28d220 | 504 B | 24 |

What the function does:
- Formats the value, clamped to 0 or more, with sprintf into `char text[12]`. The format comes from the caller, or "%i" when none is given.
- Draws the text with the CHudManager sprite (+36). Digit frames are the function-local `static const int frames[11] = {66..76}`; any other character uses frame 76.
- A negative x/y means 4 px from the edge, 0 means centred, and a positive value means 4 px from the far edge.

How the source is built:
- Retail uses the stack protector, so the unit needs `-fstack-protector`.
- The frames object is WEAK in retail and is not constant-folded.
- The screen dimensions are fetched straight into the final position variables, as retail reuses those stack slots.
- Height and width come from inline `ASprite::GetFrameHeight/GetFrameWidth`, which read bottom/right first.
- The right-aligned y path computes the height into a local first.
- Both loops are index loops.

Only block placement is left. Retail places the cold blocks in this order: posX=4, posY=4, the centred-y block, the centred-x block. GCC emits the centred blocks before the `=4` blocks, with matching r0/r1 swaps in the frames[0] loads.

Seven arrangements of the y/x if-chains were tried (nested `>=`, `>0`-first, `!=0`). None improved on the source as written.

2026-12-24: compiled once more, unchanged, inside `tu-application` with its flags and the file's
data layout (`nonmatching/app/ApplicationFrame.patch`), instantiated by `_Draw`. Bytes that
differ outside relocations: int 68 of 480, unsigned 64 of 480, float 214 (508 bytes, retail 504).
Not selectable.
