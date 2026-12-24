# SoundManager::stopAllSounds (0x36fb0c, 124 B): near match

Source: `SoundManagerStopAllSounds.cpp` (unit `sound-manager-stop-all-sounds`,
GOT generic, removed from config).

obj_size 124 = retail, non_reloc_diff 82. There are two differences:

1. Retail tests `mode` in the order 0, 1, 2. `mode == 1` branches straight
   to the shared `paused = true` tail. A plain switch drops case 1. An if
   chain with `mode == 1 -> paused = true` keeps the compare in that order,
   but the case gets its own block.
2. Mode 2 is an STLport-style `vector::erase(begin())` loop (memmove of
   `[pos+1, finish)`, then `--finish`). Retail lays it out as a do-while
   with one copy of the `pos+1 != finish` test. GCC duplicates that header
   into the back edge. Tried: an explicit do-while, a `copyTrivial` helper
   returning `memmove(...)+n`, and `empty()`, `begin() != end()` or
   `end() != begin()` as the loop condition.

BRIEF suggests trying `-fno-tree-ch` for the loop next.

Round 19 retry: I added `-fno-tree-ch` to the switch and if-chain variants, with
`empty()` written as `!(start != finish)` and as `begin() != end()`. With
`-fno-tree-ch` GCC branches into a test at the bottom of the loop (`b .L15`
to `cmp`). Retail instead checks once, then runs a do-while whose back
edge is `cmp end, begin; bne`. The `mode == 1` compare still gets its own
block. Still a near match.

Round 21 (saved form recompiled unchanged, no new attempt): retail compares the mode with 0, 1 and 2 in a row. GCC tests the
middle value of a three-case switch first, so this is an if chain, or a switch that lost its order. The branch for 1 must still have
been a separate block when the RTL was made. An empty branch is removed before that. No source form was found.

Free recheck 2026-12-25 (not counted), `SoundManager::stopAllSounds` (0x36fb0c): `SoundManagerStopAllSounds.cpp` in today's `tu-sound-manager`: 124/124, 82 differing bytes.
