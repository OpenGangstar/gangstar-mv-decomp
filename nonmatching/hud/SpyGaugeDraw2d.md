# SpyGauge::draw2d (0x2beb40, 92 B): nonmatching, block order

[SpyGaugeDraw2d.cpp](SpyGaugeDraw2d.cpp) has the same size and instructions as
retail, but the blocks are ordered differently. Retail tests `Player::s_player`,
then `flags & 1` with `bmi` to the body, which comes after the shared `add sp;
pop` epilogue and ends with `b` back to it. Our GCC falls through into the body
and puts the epilogue last. Three forms gave identical bytes: a combined `&&`
test, an early `return`, and nested `if`s.

## Further attempts (misc-1, SpyGauge.cpp TU merge)

Built on the merged SpyGauge.cpp class view with the TU flags (`-O2 -mthumb
-fPIC -ffunction-sections -fdata-sections -fno-rtti -fno-strict-aliasing`).
All eight forms keep the body in line (`beq`/`bpl` to the shared epilogue at the end):

1. nested `if (Player::s_player) { if (flags & 1) { ... } }` (the form above);
2. two early returns, `if (!Player::s_player) return; if (!(flags & 1)) return;`;
3. one combined early return, `if (!Player::s_player || !(flags & 1)) return;`;
4. combined `if (Player::s_player && (flags & 1)) { ... }`;
5. early return on the player, then `if (flags & 1) { ... }`;
6. `if ((flags & 1) == 1)` nested under the player test;
7. `bool visible = flags & 1; if (visible == true)`;
8. `if (Player::s_player != 0 && (flags & 1) == 1)` and `if ((int)(flags & 1) == 1)`.

The +4 thunk `_ZThn4_NK8SpyGauge6draw2dEv` is verified (unit
hud-spy-gauge-draw2d-thunk) but can only be emitted with this body, so it stays a
residual legacy selection in the SpyGauge.cpp TU until draw2d matches or v3.7.7's
residual rule lands.
