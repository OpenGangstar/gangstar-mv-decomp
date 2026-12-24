# SoundManager::getPlaylistIndexFromString (0x36f9b0, 348 B)

Source: `SoundManagerGetPlaylistIndex.cpp` (until 2026-12-24 `SoundManagerConstructor.cpp`), an older copy of the
whole `SoundManager.cpp` translation unit with this function and the constructor added. Build it as
`src/game/audio/SoundManager.cpp` with the flags of unit `tu-sound-manager`. The constructor is matched since
2026-12-24 in that file: `s_playFreqs` had to be const. Its saved form here is obsolete.

## getPlaylistIndexFromString: 328/348

- The logic, calls and strings match: the name and each playlist are compared over their first 127
  characters with `compare(0, 127, playlist, 0, 127)`.
- Retail loads both strings' finish pointers and the playlist's start-of-storage pointer before the
  first small-string test, and places the "found" block after the loop. The object loads them later
  and tests the result with the opposite branch.
- Forms tried: `size()` in the arguments (340 B), a local start pointer (308), range checks first
  (340, same bytes), finish and start locals (312), finish locals with repeated start tests (336),
  leaving the loop with `break` (328, the form kept here), and the storage pointer read first (340).

## Round 22: the approved extra attempt (attempts so far: 8): miss, 344 of 348 bytes

The count is the seven forms above and this one. The user approved one compile of the round 21 text. It is saved with
`_getReadySound` in `SoundManager-getReadySound-0036f2cd/round22.patch` and was compiled once in `src/game/audio/SoundManager.cpp` with the
flags of `tu-sound-manager`. 159 bytes differ outside relocated fields, the first at +0x0c (a literal offset).

Confirmed:
- `extern template class basic_string<char>` delays the inlining of `compare`: both finish pointers and the second storage end are
  loaded before the first small-string test, as in retail.
- The found block is behind the loop, and the frame is 100 bytes as in retail. The start of the function matches up to the literal
  offsets and the set-up of the loop.

Remaining differences:
- Loop counter: retail has it in r6, ours in fp. The GOT base and the guard slot are in fp and r9 in retail, in r9 and sl in ours.
- The second storage end is copied to r8 in retail and stays in r1 in ours. The order of the first loads differs: retail loads the
  storage end of the playlist, then the finish of the name, then the finish of the playlist.
- The length test before the found block ends in `bgt` back to the loop in retail and in `ble` to the found block in ours. Retail also
  saves the index before the destructor call there, ours after it.

## Round 24 (r24-d4, no new attempt; attempts so far: 8)

The round 22 patch was rebuilt unchanged: 344 bytes, 159 differ, the first at +0x0c, as noted above. The start is the same up to the set-up
of the loop at +0x6a. The remaining differences were not traced to their causes. No proposal.
