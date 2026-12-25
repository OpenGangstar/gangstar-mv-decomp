# StringManager::formatAmount and loadPackSheet - nonmatching

Source: `StringManagerFormatAndLoad.cpp`, on the class view of
`src/game/persistence/StringManager.cpp` (unit `tu-string-manager`, flags with
`-fsigned-char`).

| Function | Retail | Ours | Compiles |
| --- | ---: | ---: | ---: |
| `formatAmount` 0x365f78 | 452 | 452 to 472 | 7 |
| `loadPackSheet` 0x366594 | 986 | 986, all bytes equal | 11 |

- `formatAmount`: retail keeps `amount` at sp+4 and the base of the language
  switch in fp; ours has the two the other way round, and the currency
  branches are laid out in another order.
- `loadPackSheet`: all bytes equal retail since round 29, but it cannot be added to
  `tu-string-manager` before `formatAmount` has 452 bytes (see below).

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
