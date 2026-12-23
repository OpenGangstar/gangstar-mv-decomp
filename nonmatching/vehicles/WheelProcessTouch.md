# Wheel::processTouch(long) near miss

- Symbol: `_ZN5Wheel12processTouchEl`, retail 0x2c0a34 (Thumb), 220 bytes, GLOBAL.
- Thunk: `_ZThn8_N5Wheel12processTouchEl`, 0x2c0a20 (ARM), 20 bytes. Its compiled bytes are exact, but it is not credited because its target does not match.
- Source: `WheelProcessTouch.cpp`, a snapshot of the former unit `wheel-hud` (`src/game/vehicles/WheelHud.cpp`), which compiled the function as an extra definition without selecting it. The unit was removed when the rest of Wheel.cpp, including the EvWheelTurn destructors, joined `tu-wheel`.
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
