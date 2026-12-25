# Wheel::draw2d (0x2c0e18, 512 B) and its thunk (0x2c0e04, 20 B): research record

Update 2026-12-25: both matched in `src/game/vehicles/Wheel.cpp` (round 29, 2 attempts for draw2d).

The missing part was the initialiser in the matrix constructor, `CMatrix4() : definitelyIdentityMatrix(false)`, which the matched units
`tu-moto` and `tu-target-marker` already have. The store itself is dead: the flag becomes true after the `memset`, and the RTL dead store
pass removes the first store. Its zero stays, because the first common subexpression pass has already given the same register to the
store in `setTranslation` and to the stack argument of `PaintFrame`. That register is now live from the start of the block, finds no
free hard register, and is loaded again at each use, as in retail. Z' then gets sl.

The four ones are separate statements, M[0] first (as in `tu-target-marker`); the chained assignment stores them in reverse order.
The thunk follows from the match.

# Earlier notes (the source files and patches they name were removed)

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

## The thunk as a selection beside an open extra (not possible yet)

The thunk calls only `Wheel::draw2d`. Since got-tools v3.7.17 an unmatched function may be compiled
in its unit as an `open_extras` entry, but only at its retail size. The saved form does not have it:
its symbol is 516 bytes (one more instruction and a padding `nop` before the literal words), and retail
has 512. Ported unchanged into `src/game/vehicles/Wheel.cpp` with the flags of `tu-wheel`, draw2d has
the same object code as the saved file, and the other 14 selections keep all bytes outside relocation
fields (object comparison only). The port is not kept.

Retail materialises the zero for PaintFrame's stack argument again (`movs r2, #0`); the saved form
copies the flag's zero through `sl`, which costs one more instruction, and the `nop` follows from that.
Six older drafts of the
vehicles worker were compiled again unchanged: the four with the translation written as an explicit
component vector have 508 bytes, the two with `operator+` have 516. One of the latter has the same code as
the saved source. Together that is seven source variants with four different outputs, so the limit
of 6 is used up. A form of draw2d with 512 bytes would release
the thunk even if the registers still differ.

## Diagnosis r21-d5 (saved form recompiled unchanged)

In the ira dump the zero of the flag store (r274) is shared with the last argument of PaintFrame and gets sl; Z' then gets r9. In retail Z' has sl and the zero has no register, although r9 is free after the last use of -y. So retail's zero is either not shared with the flag store, or it is live from before that last use, when all high registers are taken. No source form is known that gives this. No proposal; no attempt used.
