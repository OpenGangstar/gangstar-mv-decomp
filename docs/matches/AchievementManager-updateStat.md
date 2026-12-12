# AchievementManager::updateStat

The Miami Thumb entry at `0x2cd1a1` owns 88 bytes beginning at `0x2cd1a0`.
The linked function has 39 Thumb instructions including alignment and two
literal words at offsets 80 and 84. The complete span hashes to
`4c8e6f88441d0e784328a7ec4c8687677514ee59080d33f3ba73cdbbfc8239ce`.

## Source and layout

The loop follows `src/game/meta/Achievements.cpp` in West Coast Hustle
revision `69988911f45f44aa0abe5305ed57be7161e1d984`. Its source SHA-256 is
`f0d0acb75e13f232556085aa6cf408598be3abd38cfa533b6ec3562aafb67685`.
The shared Miami declaration describes a 28-byte stat record with rule ID
vector pointers beginning at offset 16. Only the count is captured before
the loop. The vector base is reloaded after each call to updateRule.

## Link evidence

The first GCC 4.4.0 object matches the 76 fixed bytes. The ordinary GNU
shared link resolves these three REL fields and attributes the entire
section to the unmodified compiler object.

| Offset | Relocation | Role |
| ---: | --- | --- |
| 62 | R_ARM_THM_CALL | Thumb updateRule at `0x2cd139` |
| 80 | R_ARM_BASE_PREL | GOT base at `0x673b88` |
| 84 | R_ARM_GOT_BREL | Slot `0x6756a4` for s_stats at `0xaa54a4` |

The four-byte s_stats pointer is a retail NOBITS object represented by
typed absolute metadata during linking. The profile assigns no data,
helper, table, padding beyond the symbol, or complete-unit credit.

## Retained observations

| Artifact | Bytes | SHA-256 |
| --- | ---: | --- |
| original_object | 1256 | `fff0207b9baf363f9f31236c1b038e9b399f4d946a5948e14935668f19402c02` |
| normal_elf | 4419552 | `bb46b691242f374bd7cd176e79902796ea92f4a30eecfe66591ca8b7b0538223` |
| diagnostic_target | 817 | `dccf75dc19ac916f4e5cf88e17e94b92eaf887bce3df73ee2251eaff74ad967e` |
| diagnostic_view | 4581 | `9abba759729ab22f877cc5917215ebe5a74225607c1c9f4a34f477ba32b09340` |

Objdiff could not load the raw compiler object because implicit ARM
relocation 25 is unsupported. It emitted no raw report or score.
Against the EABI4 stock target, the EABI5 diagnostic linked view scored
100 on both sides of the function comparison. All 41 rows cover the full
88 bytes. The diagnostic conversion emitted four empty-segment warnings
and preserved the original linked ELF. The normal link and map establish
byte ownership independently of the diagnostic comparison.

Fresh production compilation, recording, rebuild and retail-free replay
reproduced the complete products and all 88 selected bytes. Both existing
Achievement consumers of the shared header also reproduced their seven
retained products, including the unchanged updateRule and recorder bodies.
See [cohort 191 validation](../MATCHES.md#cohort-191-local-record-and-focused-comparison).
