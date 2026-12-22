# Wheel::draw2d near miss

- Symbols:
  - `_ZNK5Wheel6draw2dEv`: retail 0x2c0e18, 512 bytes.
  - `_ZThn4_NK5Wheel6draw2dEv`: thunk at 0x2c0e04, 20 bytes.
- Source: `WheelDraw2d.cpp`, adapted from WCH Wheel.cpp:221. It uses a reconstructed glitch `CMatrix4<float>`:
  - The constructor does memset(64), then sets the identity flag, then sets M[0], M[5], M[10] and M[15].
  - `operator=` is memcpy(65).
  - `rotateVect` and `setTranslation` are inline. `setTranslation` clears the flag first.
  - The translation is computed with `vector3d::operator+`.
- What matches: the libcall sequence, stack layout, flag-store position and every store.
- Remaining difference, about 26 normalized lines: register allocation around the flag store.
  - Retail keeps Z' in sl and rematerializes the zeros for PaintFrame(frame, 0, 0, 0).
  - Ours keeps the flag's zero in sl and r8 and reuses it as PaintFrame's stack argument.
- Variants tried:
  - Identity stores in chain, separate and flag-first order.
  - setTranslation flag-first and flag-last.
  - An explicit component vector vs operator+.
