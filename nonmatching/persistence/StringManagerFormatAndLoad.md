# StringManager::formatAmount and loadPackSheet - nonmatching

Source: `StringManagerFormatAndLoad.cpp`, on the class view of
`src/game/persistence/StringManager.cpp` (unit `tu-string-manager`, flags with
`-fsigned-char`).

| Function | Retail | Ours | Compiles |
| --- | ---: | ---: | ---: |
| `formatAmount` 0x365f78 | 452 | 452 to 472 | 7 |
| `loadPackSheet` 0x366594 | 986 | 962 | 6 |

- `formatAmount`: retail keeps `amount` at sp+4 and the base of the language
  switch in fp; ours has the two the other way round, and the currency
  branches are laid out in another order.
- `loadPackSheet`: retail keeps `size` in r4 for the whole function, ours uses
  a second register, and the loops are rotated differently. It also needs
  `-fno-data-sections` and `-fstack-protector`, and `vHalf` in `.bss`.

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
