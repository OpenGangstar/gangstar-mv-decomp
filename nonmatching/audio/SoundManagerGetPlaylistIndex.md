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
