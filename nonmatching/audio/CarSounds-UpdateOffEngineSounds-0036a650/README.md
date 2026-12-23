# CarSounds::UpdateOffEngineSounds (0x36a650, 608 bytes) - nonmatching

- Symbol: `_ZN9CarSounds21UpdateOffEngineSoundsEv`, Thumb 0x36a651. WCH
  counterpart: CarSounds.cpp.
- Mode: `miami_got_generic_v1`. GOT globals: `CarSounds::s_SoundCallbacks`,
  `CarSounds::s_onOffCrossFadeDuration`.
- Flags: usual Thumb set plus `-fno-rtti`.
- Attempts: 6 of 6 (1 legacy-b, 5 r8-weapon). At the limit.
- Best (this file): 608 vs 608 bytes, 185 differing bytes outside relocations,
  measured inside `src/game/audio/CarSounds.cpp` (unit `tu-car-sounds`), where all
  54 selected functions stay the same.

## Layout

| Offset | Field |
|---|---|
| +248 | offEngineCount |
| +252 | ids[8] |
| +284 | channels[8] |
| +316 | offEngineGain |
| +320 | referenceRpm[8] |
| +352 | lowerRpm[8] |
| +384 | upperRpm[8] |
| +416 | offFade |
| +420 | offEngineActive |

## Forms measured in the unit

| Form | Size | Differing bytes |
|---|---|---|
| WCH body verbatim (pointer to the lower-rpm table) | 592 | - |
| `offEngineLowerRpm[i + 1]` instead of the table pointer | 600 | - |
| the same, reading `rpm` directly with no assignment in a condition | 608 | - |
| nested range tests that `continue` (this file) | 608 | 185 |
| the range result in a `bool`, the stop in the else branch, `channel` loaded first | 600 | 471 |
| the stop inside the test, then the `bool` | 612 | 491 |

Established: indexing the member array shares `i + 1` with the loop counter, as
retail does. An assignment inside a condition makes GCC store the whole condition
in a temporary, which retail does not show. Loading `channel` before `id` gives
retail's registers for those two values (id in r9, channel at sp+12).

## Remaining difference

1. `id` and `channel` are swapped in this file. The order `channel`, `id` corrected
   it in the fifth form, but was not measured together with this file's tests.
2. Block order at the end of the volume ladder. After `rpm < nextLower` retail falls
   through to `rpm < upper` and joins after `volume = 0`; this file places the join
   first. In GCC's block reordering the last ladder edge has frequency 316 here and
   needs 444. Retail's source therefore gives the volume ladder a higher estimated
   frequency than the nested tests do.
