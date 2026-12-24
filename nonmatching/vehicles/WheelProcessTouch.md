# Wheel::processTouch(long) near miss

- Symbol: `_ZN5Wheel12processTouchEl`, retail 0x2c0a34 (Thumb), 220 bytes, GLOBAL.
- Thunk: `_ZThn8_N5Wheel12processTouchEl`, 0x2c0a20 (ARM), 20 bytes. It is exact and selected in `tu-wheel` since round 17.
- Source: `src/game/vehicles/Wheel.cpp`, where the function is an uncredited open extra of `tu-wheel` (the code of the
  former unit `wheel-hud`, unchanged).
- Result: compiled size 220/220. Everything is identical except the register allocation of the final
  `if (m_flags & 1) m_flags |= 2;` tail.
  - Retail: `ldr r2,[r5,#12]; lsls r3,r2,#31; bpl; movs r3,#2; orrs r3,r2; str r3,[r5,#12]`
  - Ours:   `ldr r3,[r5,#12]; lsls r2,r3,#31; bpl; movs r2,#2; orrs r3,r2; str r3,[r5,#12]`
- Fixed during the work:
  - The `getTouchPosition` sret temporary must be a non-POD 8-byte type; this fixes the stack slot order (event at sp+0, point at sp+16).
- Tried without effect on the tail:
  - `m_flags = m_flags | 2`, `2 | m_flags`, `(m_flags & ~2) | 2`
  - a local copy of the flags, `(m_flags & 1) != 0`, a reference alias
  - signed `int` flags, `isEnabled()` inline, bitfields (worse)

## Diagnosis r19-diag2 (saved form recompiled unchanged; no new form compiled)

The difference is in the register allocation, not in scheduling. In the ira dump the flags value (r133) is popped
before the constant 2 (r191) and the result (r192), and it is tied to the result by a constraint copy, so it takes
r3. Retail has the constant and the result in r3 and the flags in r2: the `orrs` destination is tied to the
constant. The forms already listed (including `2 | m_flags`) do not give that tie. There is no proposal.

## Diagnosis r21-d18 (no changed form compiled; attempts unchanged: 6)

This replaces the conclusion of r19-diag2 that there is no proposal. The tie of the `orrs` destination is a result of
the allocation order, not its cause.

The exact sister AnalogStick::processTouch has the same tail with retail's registers. Its body stands inside
`if (flags & 1) { ... }`, followed by a second `if (flags & 1) flags |= 2;`. The saved Wheel form returns early
instead. With the enclosing `if`, jump threading takes the false edge of the first test past the second one, but the
`|= 2` block keeps its old, higher frequency (5177 against 1386 for the test in the AnalogStick dump). The constant and
the result are then allocated before the flags and get r3. Expected weights for Wheel: 1018 each against 757; in the
saved form 204 each against 436.

The simulator gives retail's block order with the new frequencies. The registers of the body are reasoned to stay the
same, not measured. The full text is in the round 21 proposal 0x2c0a34 (confidence high).
