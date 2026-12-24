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

## Round 21 (r21-d15): which allocation decides it

Only the saved form was compiled again (588/592); attempts stay at 6. The rival of the driver is not the constant 1 but
the address of `areas`. In the allocator dump the address has priority 1546 (cost 13920, length 9) and takes r7; the
driver has 1175 (cost 12928, length 11) and gets r8; the constant 1 (711) then shares r7. If the driver came first, it
would take r7, the constant r8 and the address r8, as in retail. With its address in a high register GCC also has to set
it through r3 at its place in the code, which explains why retail computes it after the two conversions.

The number of uses of both values is the same in retail. A live range of 12 instead of 9 points for the address would be
enough (1160 against 1175). So look for a form in which more values start or end between the first and the last store
into `areas`. No such form is known yet, so there is no proposal.

Free recheck 2026-12-25 (not counted): `nonmatching/rendering/RetroEffectDraw2d.cpp` in today's `tu-retro-effect`: 608/592, 388 differing bytes. The unit's flags were used, not the saved form's `-finline-limit=60`.
