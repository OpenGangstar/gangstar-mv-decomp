# DayTime::UpdateNeonObjects (nonmatching)

- Symbol: `_ZN7DayTime17UpdateNeonObjectsEv`, retail 0x31fcf0, 536 bytes,
  area world. No WCH counterpart.
- Flags: `-fno-data-sections`. The function-static
  `sProgressivePattern[6][5]` lives in .data (`local_data`).
- Attempts: 4 of 6. Best: 528/536 bytes, diff_bytes=354,
  non_reloc_diff=268.
- What helped: reading `gNeonTransition` before the second conversion,
  and `__builtin_expect(... , 1)` on the fade-in condition. Together they
  give retail's block order up to the pattern compare.
- Remaining:
  - Retail keeps the chosen pattern in two registers on every incoming
    edge: sl for the final `m_neonPattern` store and r3 for the compare and
    table index. The draft uses r8 for all of them, so the tail blocks shift
    by 8 bytes.
  - The draft schedules the 3600000.0f literal load one instruction early.
  - Moving the time-state logic into an inline helper did not change the
    result, and neither did moving the declaration of `pattern`.
