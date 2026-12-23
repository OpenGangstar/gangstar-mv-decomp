# RenderFX::SetColorFilter(gameswf::character*, int, unsigned int) (0x3b200d, 204 B)

Source: `RenderFXSetColorFilterCharacter.cpp` (adapted from WCH menufx.cpp,
Miami effect-copy shape). Externals: gameswf::array<filter>::resize and
::reserve, gameswf::character::set_effect.

Status: nonmatching. Same size (204) in the if/else-if attempt; the
switch form is 2 bytes off.

Matches: argument checks, effect copy (resize + 44-byte ldm/stm loop),
filter type dispatch (type 0 out of line, type 2 inline with the switch
form), set_effect, and the inline array destructor (resize(0), reserve(0)).

Remaining differences:
- Retail places the shared epilogue after the destructor calls, and the
  three early-exit tests (`filter < 0`, `!character`,
  `filter >= filters.size()`) branch forward to it. Ours puts the epilogue
  right after the checks and branches back to it from the end.
- The register copies of `color` in the two colour-store blocks differ
  (retail stores color[0] from a second copy of r8).

Tried: `||` combined `if`, the WCH `!character || filter < 0` order, nested
positive conditions, `||` vs else-if vs switch on the filter type.

## Attempt count: 6 (limit 6)

The forms named above: if/else-if, switch, combined `||`, combined if, the WCH test order and
the nested positive test.
