# CDrivingHud::toggleAttackButton research

Miami Thumb `_ZN11CDrivingHud18toggleAttackButtonEb` at `0x2b4e11`, 196 bytes (including a
20-byte literal pool). Reconstructed from Miami retail assembly. Flags: the usual Thumb set.
No direct calls; the show/hide calls are virtual slots +16 and +12.

Behaviour: if IHud+4 (visible) is set, read the manager throttle mode (manager+32).
- 0x70000: set or clear visibility bit 0x10000, then show or hide manager+96.
- 0x300008: bit 0x100000, manager+104.
- 0xc004: bit 0x4000, manager+52.

The archived candidate C1 uses an if/else-if chain inside `if (show)`. It is exactly
196 bytes, and every instruction except the branch displacements matches retail. Only
the order of the five out-of-line arm blocks differs:
- Retail: show-300008, hide-300008, show-c004, hide-70000, show-70000.
- C1: show-c004, show-70000, hide-70000, show-300008, hide-300008.
The first mismatch is the displacement byte at +0x16.

Attempts: 3. C2 used a switch over the mode with an if/else inside each case; it came
out 180 bytes with a different structure. C3 put the hide chain first (`if (!show)`); it
is 196 bytes but the branch at +0xa is inverted. Next hypothesis: two separate if-chains
with a shared helper, or the mode stored in a local first, may reproduce the retail block
order.
