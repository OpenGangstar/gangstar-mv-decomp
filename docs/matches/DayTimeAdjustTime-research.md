# DayTime::adjustTime

## Update 2026-12-25: matched (r36-w7, attempts 12 and 13, 13 in total)

`_ZN7DayTime10adjustTimeEv` (0x31ff78, 276 bytes) is exact in `src/game/world/DayTime.cpp`, unit `tu-day-time`.

The allocator needs the entry of the second loop to weigh a little less than a quarter of its body. That happens when the first loop and the calculation
of `start` stand in the arm of a test that GCC removes after it has estimated the branches: the second loop keeps the full weight, its entry only that of the arm.

| Attempt | Form | Result |
| --- | --- | --- |
| 12 | first loop and `start` inside `if (animator)`, with `start = 0` in front | 276 bytes, 137 differing; the second loop has retail's r8 for the loop end, but the first loop is too cold at 85% |
| 13 | as 12, with a call in the `else` arm | exact; pointer (85%) and call (71%) give 93.3% |

From the allocator costs the arm has to weigh between about 92.6 and 99.5%. The animator was already used, so the test and the arm with the message leave no
code. Both are inferred, and so is the wording of the message; nothing in retail shows them.

The rest of this note is the history. The sources it names were removed with the match.

## History

| Symbol | Address | Size | Source |
| --- | --- | --- | --- |
| `_ZN7DayTime10adjustTimeEv` | 0x31ff78 | 276 | `DayTimeAdjustTime.cpp` |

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

## Round 33 (r33-w6): the cause of r7 and r8 is confirmed, 6 forms compiled, 11 attempts in total

All forms are 276 bytes unless a size is given. They were compiled standalone with the flags of `tu-day-time`. None matches.

| Form | Change | Differing bytes |
| --- | --- | --- |
| 6 | second loop walks `info` and `length` pointers | 268 bytes long; pointer in r7, loop end in r8 |
| 7 | index loop over the table, `*length++` for the lengths | 268 bytes long; pointer r7, loop end r8, but the exit test moves to `length` |
| 8 | both loops bounded by a static `dayStateCount` that is never written | 51; still predicted at 80%, because `lengths[4]` bounds the loop |
| 9 | second loop in a static helper with a `count` parameter | 51; inlined before the profile pass, no effect |
| 10 | the same helper as an `extern template` | 133; the second loop has retail's order, but the first loop is now too cold |
| 11 | both loops in the `extern template` helper (`DayTimeAdjustTimeLateHelper.cpp`) | 28; the whole second loop and its set-up agree with retail |

What the allocator dumps show (this corrects rounds 29 to 32):

- The pointer to `duration` has a register in retail. It is loaded before the multiplication and sched2 moves the load behind the division once the register is r7.
  The `REG_EQUIV` explanation of round 32 is wrong.
- In the second loop the loop end costs 8 L + 32 e + 32 and the pointer 16 L, where L and e are the frequencies of the loop and of its entry. The 32 is the exit edge, which GCC
  counts as 1 even where the value is dead. With 4 iterations (80%, L = 800, e = 200) that is 12832 against 12800, so the pointer is pushed first and gets r8.
  Any loop estimate with L / e above about 4.05 gives retail's r7 for the pointer and r8 for the loop end. Forms 10 and 11 prove it.
- `ldr r7, [sp, #20]; adds r7, #52; mov r8, r7` is the move at the loop entry: the loop end has r7 outside the loop and r8 inside it.

What is left in form 11, two causes:

1. The GOT base and the end of the first loop swap r9 and r10. The GOT base costs 72 e over 21 conflicts, the loop end 8 L + 8 e over 19. Retail's order needs L / e below about 7.1 for the
   first loop; form 11 has 10 (91%).
2. `stmia r7!, {r0, r1}` comes before the two loads of `total`. The first loop has to store through the array `lengths`, not through a pointer parameter (forms 1 to 5 and 8 agree there).

Next step: the first loop as in the saved form, with the array and its 80%, and the second loop with L / e between about 4.05 and 5.2 (a latch estimate of 80.3 to 84%). Above 5.2 the pointer to
the lengths outranks the pointer of the first loop and form 10's registers appear. No source form for such an estimate is known: a known count of 4 gives 80%, a
visible array bound of 4 also gives 80%, and an unknown count gives 91%.

## Round 34 (r34-w2): no form compiled, 11 attempts in total

The saved form (25 bytes) and form 11 (28 bytes) were rebuilt unchanged with dumps. Both reproduce, and the six call targets agree with retail. One cause is left in the
saved form (r7 and r8 in the second loop) and two in form 11, as listed above. The tools of ROUND34.md against the one cause of the saved form:

- The allocator needs L - 4e > 4 in units of the block frequency divided by 10. Both loops are predicted by "loop iterations", which overrides all other estimates (80%, 8000 against
  2000). Rounding down can add at most 3, so no change of scale (redundant tests before the loops, an early return, `if (count > 0)`) can reach it.
- Redundant tests, flags, separate `if` statements and calls inside the loop change only blocks that are merged again; the entry and the body keep the ratio 4.
- `do ... while` with the same count gives the same ratio (75% at the latch after the header copy). A `while` latch without a known count gives 86% or more, which is above the window of 5.2.
- A guess of 5 iterations (83.3%, ratio 5) would fit. It needs a count that GCC cannot see and an array bound of 5, but `lengths` has 4 elements by the frame size.
- Late inlining keeps the ratio when the count is known in the helper, and gives 91% when it is not.

A next form needs a reason for 5 guessed iterations, or a pointer cost that does not depend on the ratio (one conflict less than the loop end).

## Round 35 (r35-w8): no form compiled, 11 attempts in total

The saved form was rebuilt unchanged with dumps: 276 bytes, 25 differing, first at 0x9a.

The finding from `BehaviorManager::load` was checked (loops behind `if (count) p = alloc();` keep about 2.5 times more weight, because GCC threads the empty case past them). It does not apply here:

- It needs a test that has the same outcome as the entry test of the loop, and an edge that goes past the loop. Both loops here run four times. The entry test is constant, so there is no empty case to thread.
- With a count that GCC cannot see the entry test would exist, but then the loop gets the 91% estimate (L / e = 10, form 10), and threading only raises that ratio. The window is 4.05 to 5.2.
- The listing has no other condition between the two loops, and a joined test that disappears would need a source that nothing in the function suggests.

A static helper with one caller was considered as well. It is inlined before the estimates when it is this small (see `LevelObject-TestRay-research.md`, form 18), like the helper of form 9.

Next step: unchanged, a reason for 5 guessed iterations, or a pointer with one conflict less than the loop end.
