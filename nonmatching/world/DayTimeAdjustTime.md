# DayTime::adjustTime (nonmatching)

| Symbol | Address | Size | Source |
| --- | --- | --- | --- |
| `_ZN7DayTime10adjustTimeEv` | 0x31ff78 | 276 | [DayTimeAdjustTime.cpp](DayTimeAdjustTime.cpp) |

Compiled inside `src/game/world/DayTime.cpp` with the flags of unit `tu-day-time`. The object has the
retail size and frame; the first loop agrees. Zero match credit.

The difference is in the second loop. Retail computes the 64-bit quotient first and loads the
`duration` pointer afterwards (`blx __aeabi_ldivmod; ldr r7, [r4, #4]; str r0, [r7]`). GCC here
loads the pointer before the multiplication and keeps it in r8 across both calls, which also moves
the loop end pointer from r8 to r7.

Forms tried (3): both values as nested expressions; the clip index and the quotient as named
temporaries (this file; the clip temporary fixed the first loop); the state table declared const
(same bytes). GCC substitutes the single-use quotient into the store, so a form is needed that
keeps it as its own statement.
