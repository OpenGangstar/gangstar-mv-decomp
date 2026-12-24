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

Forms 1 to 3: both values as nested expressions; the clip index and the quotient as named
temporaries (the clip temporary fixed the first loop); the state table declared const (same
bytes).

Form 4 reuses one `long long duration` for the length and the quotient. GCC then loads the pointer
between the two library calls and keeps it in r8.

Form 5 (this file) makes that variable unsigned, so the quotient needs a conversion and GCC no
longer substitutes it into the store. The pointer load now follows the division as in retail. What
is left is register choice: the pointer is in r3 (retail r7) and the loop end in r7 (retail r8).

Retail's use of r7, a callee-saved register, suggests that the pointer load does precede a library
call when registers are assigned and that the second scheduling pass moves it down. In form 4 the
allocator ranks the loop end (priority 1425) above the pointer (1280), so the pointer gets r8. A
form that reverses this order should match. Attempts so far: 5.

## Round 21 (worker r21-d11)

No proposal (0x31ff78). Retail loads the `duration` pointer (r7) before a library call when registers are allocated, and keeps
the loop end in r8. In the saved form the loop end (cost 12832) and the pointer (12800) are almost equal at the spill
choice. No form that reverses them was found. Attempts so far: 5.

Free recheck 2026-12-25 (not counted): `DayTimeAdjustTime.cpp` in today's `tu-day-time`: 276/276 bytes, 25 differing bytes.
