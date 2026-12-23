# Cash::updateCounter (nonmatching)

- Symbol: `_ZN4Cash13updateCounterEd`, 0x2b98f8 (Thumb 0x2b98f9), 436 bytes. Uses the usual Thumb GOT flags (`gs-menu-state-dtors`).
- Literal 0x74c is the `Player::money` offset. 0xbb8, 0x1194 and 0x5dc are the times 3000, 4500 and 1500, not GOT slots.
- Sources:
  - `CashUpdateCounter.cpp`, form 7: 436 of 436 bytes, 246 different when compiled in the unit
    `tu-cash`. The count is high because one block sits elsewhere and three registers rotate.
  - `CashUpdateCounter.early-return.cpp`, an earlier form: 432 bytes, 300 different.

## What form 7 settled

- The two copies of the `start = now + 3000; end = now + 4500; duration = 1500` block need no
  helper. GCC merges them only when reload gives both the same registers. Retail's registers
  (r2, r0, r1 against r0, r1, r2) show that the `counting` branch comes first in the source and
  the `!counting` branch last.
- `counting && now >= endTime`, followed by a separate `!counting` test, puts the SetCash(0) block
  on the fallthrough path.
- `duration = endTime + 3000 - now; endTime += 3000;` puts the subtraction before the store.
- `delta + player->money` loads the money first, as retail does.

## What is left

1. Retail loads `CHudManager::s_hudManager` once (r7) for both `getColor` calls and reads only
   `cash` again. The compiled code reads the global again for the second call.
2. Retail keeps the player in r8, 128 and `duration` in r9, and 136 in sl. The compiled code has
   the player in r9, 128 and `duration` in sl, and 136 in r8.
3. Retail puts the block that extends a running count before the `color == 2` block. The compiled
   code puts it last.

Next hypothesis, not tried: keep the manager in a local pointer for the two `getColor` calls. That
explains difference 1. Whether it also settles 2 and 3 is not known.

## Attempt count: 7 (limit 6, plus one form allowed by the user)

The six earlier forms: early-return, if/else, if/else with the sum operands swapped,
`__builtin_expect` on `!counting`, color-2 operands swapped, and nested now-range tests.
