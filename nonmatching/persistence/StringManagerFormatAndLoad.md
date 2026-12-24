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
