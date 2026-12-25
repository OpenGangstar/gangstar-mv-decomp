# HudElement::setAlpha() const (0x2ba98c, 456 B): research record

Update 2026-12-25: matched in `src/game/hud/HudElement.cpp` (round 29, 3 attempts, 9 in total).

What was missing:
- Every corner reads the member `alpha` again: `colors[i].set(alpha, 255, 255, 255)`. The first read becomes a joined, already
  truncated value; the second is a real load after the stores of corner 0; the third and fourth reuse it. The old form read it once.
- `const float step = 255.0f / fadeDuration * s_dt; alpha = int(alpha - step);` in two statements. The front end cannot turn it into
  `alpha + (-255 / d) * dt`, and the division stays in front of the conversion of `s_dt`.
- `set` takes unsigned int arguments, as SColor does. With int arguments one comparison has its operands exchanged: the numbers of
  the SSA names that partial redundancy elimination creates come from the list of released names, and the operand with the lower
  number goes first.
- `CHudManager::s_hudManager` is a const pointer.

# Earlier notes (the source files and patches they name were removed)

- Symbol: `_ZNK10HudElement8setAlphaEv`, 0x2ba98c, 456 B.
- Source: `HudElementSetAlpha.cpp`. Results are from the standalone probe; no unit was created.

What the function does:
- Pressed (flags 0x20): sets the four corner colours to alpha 0xA0, RGB white.
- Blinking (0x10):
  - When clock bit 8 is set: alpha 255 and the 0x33-red tint.
  - Otherwise: alpha 200 in the sniper or camera HUD, else alpha = floor (+52).
- Fading ((flags & 6) == 4):
  - The timer (+64) runs up to the delay (+56) using `HudElement::s_dt`.
  - Alpha (+84) then drops by `255/duration(+60) * dt`, clamped to 200 in the sniper/camera HUD (only when the floor is > 0), else to the floor.
- In every painted case `ASprite::s_global_color = m_colors` (+68).

Two differences remain:
1. **Fade expression.** Retail keeps `fsub(f(alpha), fmul(fdiv(255, f(duration)), f(dt)))` with the 255.0f literal. GCC folds `a - (255/d)*dt` into `a + (-255/d)*dt` (literal 0xc37f0000). Two forms avoid the fold but get the wrong conversion order:
   - a separate speed variable computes the division first;
   - an inline `getFadeSpeed()` converts dt first.
   A file-scope `static const float` folds the same way as the literal.
2. **Shared colour-store tails.** Retail duplicates the colour-0 stores in the blink path and reloads `m_alpha` before colours 1–3. The single-parameter `setColors(alpha)` in the source is merged differently.

Six forms tried.

## Diagnosis r21-d4 (nothing compiled in a changed form, still 6 attempts)

The saved form was recompiled unchanged: 420 of 456 bytes.

- *Fade expression.* Retail converts alpha, converts the duration, divides, converts dt, multiplies and subtracts.
  Untested: three statements in that order (`float alpha = m_alpha; float speed = 255.0f / m_fadeDuration;
  m_alpha = (int)(alpha - speed * s_dt);`) should give this. The front end cannot fold the subtraction across statements.
- *Colour stores.* Retail uses one value of m_alpha for corner 0 and a second read for corners 1 to 3. The source
  therefore reads m_alpha at least twice, where the saved form passes it once. It is not explained why the blink path
  reads it again after the stores of corner 0 while the fade path has the value before them.

The second point is open, so there is no proposal.

Free recheck 2026-12-25 (not counted): `HudElementSetAlpha.cpp` in today's `HudElement.cpp`: 420/456, 117 differing bytes.
