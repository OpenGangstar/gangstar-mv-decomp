# Widgets::Controls::UpdateLocalization research

Inactive source for `_ZN7Widgets8Controls18UpdateLocalizationEv` (0x35e431, 312 bytes). No credit.

## Build

- Generic GOT mode (`miami_got_generic_v1`).
- No stack protector.
- GOT globals, named by the pinned context:
  - `_ZN7Widgets8Controls17s_choiceSteeringsE` (slot 0x676ad8)
  - `_ZN7Widgets8Controls17s_choiceThrottlesE` (slot 0x676050)
  - `_ZN11CHudManager12s_hudManagerE` (slot 0x67702c)
- Four string arrays at 0x5c3c40, 0x5c3c64, 0x5c3c88 and 0x5c3cac.

## Miami data

- selection at +20, previousSelection at +24.
- HUD steeringMode at +28, throttleMode at +32.
- Throttle 0x300008 is remapped to 0xc004.
- Text ids 0x101f and 0x1020.

## Attempts (6)

Attempt 1 matches everything except 2 bytes. In the throttle loop, retail compares `cmp r3, r1` / `cmp r3, r2` (throttle first); ours compares `cmp r1, r3` / `cmp r2, r3`.

| # | Variant | Result |
|---|---|---|
| 1 | Kept body | 2 bytes off, as above |
| 2 | Source operand swap | canonicalised, no change |
| 3 | Ternary remap | worse |
| 4 | `continue` form | same as attempt 1 |
| 5 | Inline getter in the loop | worse |
| 6 | Enum-typed mode with an int cast (kept source) | same as attempt 1 |

## Next hypothesis

The operand order follows SSA versions of the remapped phi. Try a remap written as a nested helper returning by reference, or an `else`-assignment form.
