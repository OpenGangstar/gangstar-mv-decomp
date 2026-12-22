# Widgets::Controls::OnEvent research

Inactive source for `_ZN7Widgets8Controls7OnEventERN8RenderFX5EventE` (0x36109d, 296 bytes). No credit.

## Build

- Generic GOT mode, with `-fno-short-enums`.
- Strings: btnRight, btnLeft, steering (0x5c45c0) and throttle (0x5c45cc).
- GOT slots: `CHudManager::s_hudManager` plus the `s_choiceSteerings` and `s_choiceThrottles` tables.

## Miami behaviour

- Sound 95 always plays through fireAndForget.
- Steering wraps modulo 3 and throttle uses `& 1`.
- Settings are saved through an 8-byte Preferences object, followed by vtbl+24 UpdateLocalization.

## Attempts (6)

The kept source uses the WCH else-if direction chain.

- With `-fno-if-conversion` the object is 296 bytes, the same size as retail, and non_reloc_diff is 104. The only structural difference is in the direction chain. Retail keeps `button` in r8 and `direction` in r7, setting `movs r7, #1` before the first strcmp. Ours uses r7 for `button` and puts the `direction = 1` block out of line.
- With default flags the object is 292 bytes: gcc if-converts the left case into negs/adcs.

| Variant | Result |
|---|---|
| `direction = 0` initialiser | no change |
| Nested else | no change |
| `direction = 1` with nested `!=` | worse |
| `-fno-if-conversion2` | no change |
