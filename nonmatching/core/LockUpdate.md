# Lock::update (0x323234, 196 B), nonmatching

Candidate: `LockUpdate.cpp`. Under got-tools-v2 `--measure`, the size
matches (196 B) and `non_reloc_diff` is between 49 and 80. All remaining
differences are basic-block placement in the blink-timer section.

Retail compares `now` with `blinkStart + 750` first:

- **`now < blinkStart + 750`:** test `now >= blinkStart + 1000`; if true,
  reset the timer through block B. Otherwise call `setColor(false)` inline
  and fall through to the visibility update.
- **`now >= blinkStart + 750`:** test `now < blinkStart + 1000`; if true,
  call `setColor(true)`, placed out of line at the end. Otherwise fall
  into block B, which sets `blinkStart = timer->getTime()` and branches
  back.

Six structures were tried, from plain nested ifs to `__builtin_expect` on
each test. None gave this layout. The flat reset/750/else chain changes the
size to 184 B.

The rest of the function is settled:

- Drop the target during a cinematic, and when the target's health is not
  positive (that path also hides the node).
- After the timer section, hide the node while
  `Player::s_player->isInVehicle()`.

## Attempt count: 7 (limit 6)

Six structures and the flat chain (184 bytes) are recorded above.
