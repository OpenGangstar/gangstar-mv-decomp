# HudElement::setAlpha() const (nonmatching)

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
