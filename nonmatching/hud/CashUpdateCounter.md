# Cash::updateCounter (nonmatching)

- Symbol: `_ZN4Cash13updateCounterEd`, 0x2b98f8 (Thumb 0x2b98f9), 436 bytes. Uses the usual Thumb GOT flags (`gs-menu-state-dtors`).
- Literal 0x74c is the `Player::money` offset. 0xbb8, 0x1194 and 0x5dc are the times 3000, 4500 and 1500, not GOT slots.
- Sources:
  - `CashUpdateCounter.cpp`, if/else on `counting`: 420 bytes, 271 non-relocation bytes differ.
  - `CashUpdateCounter.early-return.cpp`: 432 bytes, 300 differ.
- The arithmetic, field layout, libcall order (i2d, ui2d, ddiv, ddiv, d2iz) and the order of all loads and stores match. What differs is the block layout:
  1. Retail tests `counting` with `bne` and puts the `!counting` block (SetCash(0)) as the fallthrough.
  2. Retail makes `color == 1` the fallthrough. Ours emits `beq; b`.
  3. Retail keeps two copies of the `start = now + 3000; end = now + 4500; duration = 1500` block, one for `!counting` and one for `counting && now < start`. GCC cross-jumps ours into one copy, which is 12 to 16 bytes shorter.
- Forms tried (6): early-return, if/else, if/else with the sum operands swapped, `__builtin_expect` on `!counting`, color-2 operands swapped, and nested now-range tests.
- Next hypothesis: the planning code was a separate inline helper called from both branches (for example `startCount(now, 1500)`). That would keep the two copies distinct before cross-jumping, or it could be a switch on `counting`.

## Attempt count: 6 (limit 6)

The list of forms above has six entries. Untried idea: put the planning code in one inline
helper that both branches call.
