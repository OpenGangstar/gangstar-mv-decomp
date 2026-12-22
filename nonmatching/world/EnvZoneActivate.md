# EnvZone::Activate (nonmatching)

- Symbol: `_ZN7EnvZone8ActivateEib`, retail 0x320fa4, 228 bytes, area world.
- Mode: miami_got_generic_v1.
  - GOT: `_ZN7DayTime9s_dayTimeE`, `gEnvZoneNightStart`, `gEnvZoneDayStart`,
    `gPhonePerf`, `_ZN12StateMachine14s_isInMainMenuE`, `_ZN6Player8s_playerE`.
  - PLT: `__aeabi_fcmpge`, `__aeabi_fcmplt`.
- Best result (EnvZoneActivate.cpp, got-tools-v2): size 228/228,
  diff_bytes=44, non_reloc_diff=14, first_non_reloc_diff=0xa4.
- Remaining difference: register choice in the out-of-line checkPlayer
  block only. Retail loads `Player::s_player` into r2 and builds the 1416
  offset in r3; the compiled code swaps the two registers.
- Key fixes found:
  - Player is a view with two bases (the busy-state interface at +4), so
    `isBusy` stays a virtual call.
  - `__builtin_expect(checkPlayer, 0)` moves the block out of line.
  - `sound = currentSound` inside the block reproduces the retail reload.
  - Storing the handle after clearing `forceAmbient` gives the retail store
    order.
- Also tried, with no gain or worse: reading `Player::s_player` twice, a
  signed flags word, and a bit-field flag.
