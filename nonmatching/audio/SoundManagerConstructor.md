# SoundManager C1/C2 (0x36fd28, 0x3701c8, 912 B each) and getPlaylistIndexFromString (0x36f9b0, 348 B)

Source: `SoundManagerConstructor.cpp`, the whole `SoundManager.cpp` translation unit with the three
functions added. Build it as `src/game/audio/SoundManager.cpp` with the flags of unit
`tu-sound-manager`.

## Constructor: 912/912, 6 of 400 instructions differ

- Near the start, retail copies `this` to r7 before the first `looping` store and loads
  `s_playFreqs[0]` between the second and third; the object does both slightly later. Only the
  scheduling differs.
- In the loop that constructs the SoundInfo array, retail compares `cmp r1, r4` and the object
  `cmp r4, r1`. The DataHandle loop matches.
- What fixed larger differences: the DataHandle fields belong to a non-polymorphic base, so the vtable
  pointer is stored after them, and `SoundInfo::loaded` is assigned in the constructor body.
- Forms tried without gain: assignments in the body instead of member initializers (46 differ),
  chained `looping` zeroes (11), no `lowFpsMusic` initializer (11), the frequency sum repeated (40),
  an unsigned array count (6, same bytes), a base class for `looping` (6, same bytes), all SoundInfo
  fields assigned in the body (87), the sum in reverse order (7).

## getPlaylistIndexFromString: 328/348

- The logic, calls and strings match: the name and each playlist are compared over their first 127
  characters with `compare(0, 127, playlist, 0, 127)`.
- Retail loads both strings' finish pointers and the playlist's start-of-storage pointer before the
  first small-string test, and places the "found" block after the loop. The object loads them later
  and tests the result with the opposite branch.
- Forms tried: `size()` in the arguments (340 B), a local start pointer (308), range checks first
  (340, same bytes), finish and start locals (312), finish locals with repeated start tests (336),
  leaving the loop with `break` (328, the form kept here), and the storage pointer read first (340).
