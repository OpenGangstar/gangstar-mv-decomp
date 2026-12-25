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

## Round 29 (r29-w5): diagnosis, nothing new compiled

The saved form was rebuilt unchanged with the IRA dump. Attempts stay at 5; one is left before the limit.

- Why the load stands after the division in retail: if the pointer has a low register, nothing ties the load to the division, and the call has the
  higher scheduling priority, so sched2 can move the load below it. If the pointer has r8, the load goes through r3. It must then come before
  the arguments of the division, as in forms 1 to 4. So the pointer has to be live across the division (as in forms 1 to 4) **and** get r7.
- Why it gets r8: at the choice of the spill candidate in the second loop, both values have two references in the loop (12800) and the same number of
  conflicts. The loop end has 32 more, the cost of its move at the loop entry (12832), so the pointer is pushed first and is coloured last.
- Retail therefore needs 33 more on the pointer or 33 less on the loop end. The loop end would lose 64 if it were spilled outside the loop, but then the
  frame would be larger than retail's 60 bytes. A pointer that is also live at the loop entry would only draw level. No source form was found for
  either.

## Round 31 (r31-w6): dumps read again, no form compiled

Attempts stay at 5. The second loop is a region of its own for the allocator. There the priorities are 12832/9 = 1425 for the loop end and 12800/9 = 1422 for the
pointer of forms 1 to 3. The 32 is the cost of the one move at the loop entry (allocator frequency 8), so it only disappears if the loop is entered less often than once in
1000 block executions. It cannot be removed through the loop's estimate.

Two things would give the pointer the higher priority and are left to try: one conflict less than the loop end, or a third reference that disappears after register allocation. A local
`int* duration` that is also read by `start += *duration` gives the third reference, but retail loads the pointer again for that read, so this form is ruled out.

## Round 32 (r32-w3): no form compiled, 5 attempts in total

A second explanation of retail's r7, from the listing only and not tested: the `duration` pointer may have had no register at all. The two library calls are constant calls for GCC,
so a pointer loaded before the multiplication may be marked as equal to its memory at `[r4, #4]`. If the allocator then leaves it without a register, reload
loads it from there directly in front of the store, into a scratch register of its rotation, and r7 is one (retail also uses it as scratch for the loop end at 0x32002a).
That gives `ldr r7, [r4, #4]; str r0, [r7]` after the division without any move by sched2, and it leaves r8 for the loop end.

To check on the next visit: put a form with the pointer load before the multiplication (forms 1 to 3) through the IRA dump, look for a `REG_EQUIV` note on that load, and
compare the memory cost of the pointer with its register cost. The question is then what makes memory cheaper, not which of the two values has the higher priority. The saved form
cannot show this, because it loads the pointer after the division.
