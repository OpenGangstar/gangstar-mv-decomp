# StringManager::formatAmount and loadPackSheet - research history

## Update 2026-12-25 (round 32): matched

Both functions are EXACT in `tu-string-manager` (`src/game/persistence/StringManager.cpp`): `formatAmount` 0x365f78 (452 bytes, attempt 21) and
`loadPackSheet` 0x366594 (986 bytes, the form of attempt 11). The scratch source of the older sections is in the Git history.

| Form of `formatAmount` in this visit | Size | Differing |
| --- | ---: | ---: |
| `case 1:` and `case 3:` as two equal blocks | 444 | 242 |
| `case 5:` alone, and pack 0 left to the default (matched) | 452 | 0 |

- Two equal blocks for packs 1 and 3 fail as feared: the second `amount > 9999` lifts `amount` above the base of the switch table in the allocation (priority 318 against 289).
  Splitting packs 0 and 5 into two blocks could not work either: one more `','` block shifts reload's rotation of r2 and r3 for good.
- The cause was the edge order of the switch, not the threshold. The edges stand in the order default, then by lowest case value, and the first edge is removed by moving the last one into its
  place. With `case 0: case 5:` this gave A, D, C, B and block reordering took the equally frequent blocks as B, C, A. With pack 0 in the default the list has pack 5 at the
  end, the blocks enter the queue as C, B, A and come out as A, B, C, which is retail's order. The number of blocks, the frequencies and the registers stay the same.
  The result is measured; the edge order is inferred from the dumps of the earlier form.
- Unit flags: `-fdata-sections` became `-fno-data-sections`, because retail addresses all statics from one `.bss` base (0xaa8adc), and `-fstack-protector` was added, because
  `loadPackSheet` checks `__stack_chk_guard`. All 23 older selections stay exact. The literals are named arrays with their own sections, since retail keeps some of them
  in the strings of other files.

The sections below are the notes from before the match.

Source: `StringManagerFormatAndLoad.cpp`, on the class view of
`src/game/persistence/StringManager.cpp` (unit `tu-string-manager`, flags with
`-fsigned-char`).

| Function | Retail | Ours | Compiles |
| --- | ---: | ---: | ---: |
| `formatAmount` 0x365f78 | 452 | 452, 36 bytes differ | 19 |
| `loadPackSheet` 0x366594 | 986 | 986, all bytes equal | 11 |

- `formatAmount`: all instructions, registers and stack slots equal retail since round 31. Only the order of three `switch` cases
  inside the loop differs. Read the round 31 section below; the older sections explain forms that are out of date.
- `loadPackSheet`: all bytes equal retail since round 29, but it cannot be added to `tu-string-manager` before `formatAmount`
  matches (see round 31).

Free recheck 2026-12-25 (not counted): `formatAmount`: `StringManagerFormatAndLoad.cpp` in today's `tu-string-manager`: 472/452, 346 differing bytes.

## formatAmount, round 29 (2026-12-25): 6 attempts, parked again (total 13)

`formatAmount` needs `-fno-data-sections` (the guard, the size and the buffer are addressed from one `.bss` base, retail 0xaa8adc). With that flag
the unit's own literals have to be plain string literals, or `getFontName`, `formatURL`, `isURL` and `GetLanguagePackId` change; with plain literals the 23 configured
selections stay exact, but the literals are then no longer separate rodata objects.

| Form (all with `-fno-data-sections`) | Size | Differing |
| --- | ---: | ---: |
| `% 10` and `/ 10`, one `&&` condition; named literals | 496 | 352 |
| the same with plain literals | 496 | 350 |
| older form (`break` on a zero quotient) with plain literals | 472 | 332 |
| separator test at the top of the loop, `switch` for the first `$` | 480 | 345 |
| the same, `while` loop not in an `else` | 484 | 313 |
| older form with `switch` for the first `$` (saved) | 472 | 331 |

Confirmed: `case 0: case 3:` in a `switch` gives retail's test order (0, then 3) for the first `$`; `||` tests 3 first, as one combined test.
The quotient form (`remaining - quotient * 10`) is right, `%` calls `__aeabi_idivmod`.

Open causes: retail increments the digit counter before it tests the quotient. In every form here the tree sink pass moves `digits + 1` behind the test, because
its only use is the `== 3` test in the next block. The missing form must keep a use in the first block, or have the counter test in a loop header
that is not threaded at that moment. Retail also puts the `$` store directly after its first test, and the original `amount` on the stack
with the switch table base in fp; the allocation should follow from the loop form.

### Round 30 (2026-12-25, r30-w3): no new attempt, still 13 in total

The saved form was rebuilt with dumps (472 bytes, 331 differing). What the sink pass allows narrows the search for the counter:

- It leaves `digits + 1` in the digit block only when a use sits there, or when the value goes into a PHI on an edge that starts in that
  block. A test at the top of the loop would give such a PHI, but dom1 threads the entry edge (`digits` is 0) through the test and turns the
  loop round, after which the test follows the digit block again. The form has to survive dom1 and lose the test at the entry later.
- `if (quotient && digits == 3)` with two local variables becomes one AND in the first block. Expand splits it into retail's two tests, with the
  increment before both. But then the false edge does not know whether the quotient is 0, and the loop test stays. Retail has no such test.
- A nested loop over three digits does not help: both tests are in the inner loop, so the sink pass treats them as before.

No form was found that follows from these points, so nothing was compiled.

### Round 31 (2026-12-25, r31-w3): 6 attempts, 19 in total, parked

| Form (each on top of the one before) | Size | Differing |
| --- | ---: | ---: |
| `do { ... if (quotient && digits == 3) {...} remaining = quotient; } while (remaining)` | 464 | 326 |
| `if (digits == 3 && quotient)`; `if (pack == 3 \|\| pack == 0)` for the first `$` | 456 | 320 |
| first `$` as `if (pack == 0) ... else if (pack == 3) ...`; `case 5` of the second switch apart | 464 | 371 |
| `*output = 0; strRev(szBuffer);` once, with an `if (currency)` before and after it | 480 | 333 |
| `while (remaining)`; `case 5` back with `case 1: case 2:` | 456 | 174 |
| `case 0: case 5:` directly after `case 4:` (saved) | 452 | 36 |

Established, each from the dumps and the result:

- The counter. `digits == 3 && quotient` becomes one AND in the digit block, so the sink pass leaves `digits + 1` there. The operands of `&` and `|` are ordered by
  SSA version, the later one first, so the *second* operand in the source is tested first: here the quotient, then the counter.
  The loop's own test is then removed: jump threading sends the zero quotient to the exit, and cse1 knows that it is not zero on the other path.
- The end. The two calls of `strRev` in retail are one call in the source. The second `if (currency)` is threaded, which copies the call; tree
  jump threading copies calls too. The store of `currency` in place of 0 comes from cse, not from the source.
- The first `$` has two equal copies, which crossjumping merges. That leaves retail's `beq; b; b` sequence at 0x3660d2.
- `while (remaining)` gives a loop entry of about 900 of 10000 instead of 1400. That puts `amount` below the base of the switch table in the allocation,
  so `amount` goes to sp+4 and the base to fp, as in retail.
- The order of the cases sets the reload registers (r2 and r3 in turn). With 4 = A, 2 = B, 1/3 = C and 0/5 = D, only A D B C, A C D B, B D A C and B C D A (the
  default last) give retail's registers.

What is left: retail lays the cases out as A, B, C, we get B, C, A, and the shared blocks for the space and for `strcat` go with them. Cause: in block
reordering the cases have frequency 910, just above the limit of round 1 (half of the entry frequency, 900). They are taken in round 1, in reverse order
of insertion. In the forms with frequency 1000 and limit 1400 they were moved to round 2, and there the order was A, B, C. The order of the cases in the source does not
change this, because the edges follow the values of the table.

Next form to try: `case 1:` and `case 3:` as two equal blocks (A D B C1 C3, default last). Six edges instead of five give 758 per case, which is below 900,
and crossjumping merges the copies before block reordering. Risk: the second `amount > 9999` raises the cost of `amount`; its priority is 254 against 310 for the table
base, and by estimate it rises to 290 to 326.

Correction for `loadPackSheet`: 452 bytes are not enough. The jump table of `formatAmount` (24 bytes at 0x5c4c98) is in the unit's `.rodata`, and placed sections are compared
with retail, so an open extra with another block order is refused. `formatAmount` has to have retail's block order. The literals need care too: "en", "es", "de", "it" and
"</font>" lie in strings of other files, so with `-fno-data-sections` they cannot be in one plain pool.

## loadPackSheet, round 29 (2026-12-25): exact in the scratch unit, waiting for formatAmount

5 attempts in this visit, 11 in total. The form in `StringManagerFormatAndLoad.cpp` gives 986 of 986 bytes with no difference outside relocations.
It was compiled with the flags of `tu-string-manager` plus `-fno-data-sections -fstack-protector`; the 22 configured code selections before the static
initializer stay exact in the same object. No match is claimed: the whole unit check has not accepted it.

What blocks it: the function addresses its statics from one `.bss` base, and retail has the 72 bytes of `formatAmount`'s guard, `nbspSize` and `szBuffer`
between `vHalf` and them. So `formatAmount` has to be compiled in its place, as an open extra. `docs/BUILDING.md` requires an open extra to have its retail size,
452 bytes, and the best form here has 472. When `formatAmount` has 452 bytes (exact or not), do this:

1. Copy both functions and the declarations to `src/game/persistence/StringManager.cpp`, with plain string literals.
2. Add the two flags to `tu-string-manager`, replace its `local_rodata` rows and the `.bss` row, and select 0x366595.
3. List `formatAmount` in `extra_definitions` and `open_extras` if it does not match.

| Form | Size | Differing |
| --- | ---: | ---: |
| saved form with both flags, plain literals (no attempt) | 962 | 515 |
| `strchrs` before the loop and again at its end | 968 | 495 |
| the same, `last = ++found` | 972 | 565 |
| the same, `size += sizeof(char)` (same bytes) | 972 | 565 |
| the same as the second, a separate `position` in the `?`, `!`, `;` case | 972 | 587 |
| the second, `switch (found[1])` with `++found` after the inner switch | 986 | 0 |

Causes, from the dumps:

- `last = ++found` makes `last` a copy of `found`. The two are different variables, so they are not coalesced, and retail's `adds r1, r6, #0` copies appear.
- `++found` after the inner switch is redundant after FRE, but the dead copy keeps the join block of the inner switch until the second mergephi pass is over.
  The join keeps its own PHI for `size`. That PHI is coalesced with the `size` of the loop body first (cost 1138, before the 2275 of the precomputed `size + 1`),
  so `size` has one register (r4) and `size + 1` its own (r2). Without the join block the order is the other way round, `size` gets two registers, and
  the basic blocks are also laid out differently, because the default edge needs a block for the copy.
