# RetroEffect::draw2d (nonmatching)

Source: [RetroEffectDraw2d.cpp](RetroEffectDraw2d.cpp), the whole `tu-retro-effect` source with draw2d added.

| Symbol | Address | Size | Result |
| --- | --- | --- | --- |
| `_ZNK11RetroEffect6draw2dEv` | 0x2bd2c8 | 592 | 588 B, `non_reloc_diff=305` (`tryunit --measure`) |
| `_ZThn4_NK11RetroEffect6draw2dEv` | 0x2bd2b4 | 20 | not measured; its parent does not match |

Six attempts. The operations, calls, frame size and block order agree. What differs is register allocation:
retail keeps the driver in r7, the constant 1 in r8 and 0.0f in r9; this source keeps the driver in r8 and the
constant in r7. Retail also computes the address of `areas` after the two float conversions, this source before.

What the attempts showed:

- `SColor` must assign a, b, g, r in that order and be copied as one word (union). That block then agrees.
- The body that draws only at `i == 2` needs `if (i < 2) continue;`. With `if (i == 2) { ... }` GCC places
  the loop increment before the drawing code instead of after it.
- Retail calls a local clone of the two-argument `IVideoDriver::setMaterial` (0x2bd294, 32 B). GCC makes such a
  clone from an ordinary class-body definition with `-finline-limit=60`. At 80 it is inlined; at 40 the
  constructors in this unit stop matching; with `noinline` there is no clone.
- `areas` as an initialized array and as three assignments gave the same size and the same visible code up to
  the point compared.

Next step: find a form that gives the driver a higher allocation priority than the constant 1.
