# displayNumberWithHUDSprite<int/unsigned/float> (nonmatching)

Source: `HudSpriteNumber.patch`, a patch for `src/game/app/Application.cpp` (unit `tu-application`):
one template with three explicit instantiations. Attempts so far: 9 (8 before, and the form the user
allowed on 2026-12-24).

| Symbol | Address | Size | Differs outside relocations |
|---|---|---|---|
| `_Z26displayNumberWithHUDSpriteIiEvT_iiPKc` | 0x2891f4 | 480 B | 0 |
| `_Z26displayNumberWithHUDSpriteIjEvT_iiPKc` | 0x28d418 | 480 B | 0 |
| `_Z26displayNumberWithHUDSpriteIfEvT_iiPKc` | 0x28d220 | 504 B | 0 |

Status: object match, not selected and not credited. The unit's other functions stay equal in the same
object. The linked bytes were not compared. The string `"%i"` blocks the selection. GCC puts it into
`.rodata.str1.4` together with "debugNPCAnimation" and "Animation" of the NPCDebugs constructor. Retail
has it at 0x5b78f4 and those two at 0x5b7cb0, so the pool is not contiguous and the unit cannot place it.

Next step: a named array for the string (`kIntegerFormat`, with `STRING_SECTION`, at 0x5b78f4) used in the
`sprintf` call. That changes the body, so it needs the user's approval. The unit also needs the three
symbols in `kept_weak` until `_Draw` is matched, the three `frames` objects as external globals or extra
definitions (GOT slots 0x675da4, 0x6758a4 and 0x6763b4 for int, unsigned int and float), and the external
functions `ASprite::PaintFrame`, `ASprite::GetFrameBoundingRect`, `__aeabi_f2d` and `__aeabi_fcmplt`.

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

Block placement: both if-chains test below zero, above zero and zero, in that order. GCC predicts `> 0` as
likely, so the centred blocks become rarer than the `= 4` blocks and move behind them. Earlier forms tested
`== 0` or `!= 0`, which gives no prediction, and their centred blocks came first.
