# All game data matched and linked

This change defines the game data that the matched code still left open. Every
stored data object that the retail library assigns to a game file is now
compiled from source and compared at its retail address, and no unit refers to
an undefined symbol that lies in game data.

| Measure | Before | Now |
| --- | ---: | ---: |
| Stored game data, matched | 102,164 of 142,180 | 141,252 of 141,252 |
| Stored game data, linked | 101,908 of 142,180 | 141,252 of 141,252 |
| `.bss`, by placement only | 4,361,871 of 4,374,690 | 4,374,629 of 4,374,629 |
| Fully linked report units | 147 of 314 | 297 of 297 |

## Data

West Coast Hustle showed how the tables, vtables and globals are declared. The
values are Miami's. Vtables come from their key functions where the class has
one. Section attributes give a definition its own section, named as GCC names
it, in units that are built with `-fno-data-sections`. They change no byte.

`AdpcmDecoder.cpp` is new. Retail kept only its two tables, so its unit
`tu-adpcm-decoder` selects data and no function.

## One unit per source file

Sixteen small units that held single functions or constructors are merged into
the unit of their retail source file. `file-manager-names` stays for one
function, `FileManager::_GetFirstIdFromPrefix`, which needs `-fno-ivopts`
while the rest of the file does not. `libpng-probe` is a third-party check.

The bespoke verification profiles that these units used are removed with their
context files and tests. Every game unit is now verified by `miami_tu_v1` or
`default`.

## The total is 928 bytes smaller

None of these bytes is game data:

- 488 bytes: 16 library strings that counted because a word in game code points
  into their middle. Most of these strings end in text that game code also
  uses: `"title"` of `MenuManager.cpp` is the end of `"sub_title"` in
  `cIGP.cpp`. The retail linker stored such text once, inside the library's
  string. The game's copies are still compiled and compared, but earn no credit.
- 428 bytes: the tails of wide strings such as `L"vector2d"`. The catalogue read
  every character as a string of its own. Only library code refers to them.
- 8 bytes: the initializers of `ResumeManager.cpp` and `PDomain.cpp`. All
  functions of these files belong to glitch and its particle system. Four `.bss`
  objects of `ResumeManager.cpp` (53 bytes) leave the total too.
- 4 bytes in `.rodata`, and 8 in `.bss`: gaps that align the next object.

[DATA.md](../DATA.md) has the rules. The excluded rows stay in
`config/data.tsv` with their origin.

## Inferred

The retail library proves names, sizes, values and addresses. It does not prove
the following:

- Types of globals that no function uses, such as `m_bGamePause`, `g_xcoord`,
  `g_ycoord`, `mIsDemo` and `ThrowBar::y`.
- Names of file-local string arrays and constants, and expressions such as
  `180.0f / PI`. Field names in `gFlickerIntervals` and `SpawnConstants` are
  guesses or marked unknown.
- Strings from headers that no code in the file uses, in `SoundManager.cpp`,
  `EnvZone.cpp` and `Character.cpp`, are kept with `__attribute__((used))`.
- Some constants are declared as named arrays, or not `const`, because the
  compiler only then puts them where retail has them.
