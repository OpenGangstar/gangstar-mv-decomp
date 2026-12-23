# FileStream.cpp TU with Load and Exist absorbed (staged for got-tools v3.7.7)

This is the absorbed form of the unit `tu-file-stream` (FileStream.cpp#16478). It
adds `FileStream::Load` (0x369cd1, 148 B) and `FileStream::Exist` (0x369dc5,
108 B) to the 15 functions that `tu-file-stream` already selects, 17 in all.

- `FileStream.cpp` replaces `src/game/persistence/FileStream.cpp`.
- `tu-file-stream.json` replaces the `tu-file-stream` entry in
  `config/android-arm.json`. `got_generic suggest` generated it from the measured
  build, and its `source` already points at `src/game/persistence/FileStream.cpp`.

With this unit staged in place, `tryunit --measure` shows no byte differences in
any of the 17 functions. A local compare also shows no differences.

## Why it is staged here

`tools/build.py` (v3.7.5) requires any unit that selects `FileStream::Load` or
`FileStream::Exist` to use their dedicated profiles. A TU unit that selects them
fails with this error:

    MISMATCH (ValueError): FileStream Load requires its dedicated verification profile

got-tools v3.7.7 retires those profiles.

## Redo steps once v3.7.7 is on main

1. Copy `FileStream.cpp` over `src/game/persistence/FileStream.cpp`, and the
   unit from `tu-file-stream.json` over the `tu-file-stream` config entry.
2. Delete the bespoke-profile units `file-stream-load` and `file-stream-exists`:
   - their entries in `config/android-arm.json` and `objdiff.json`;
   - their lines in `config/tu-legacy-units.txt`;
   - their sources, `src/game/persistence/FileStreamLoad.cpp` and
     `src/game/persistence/FileStreamExists.cpp`.
3. Delete `tests/test_file_stream_load.py` and `tests/test_file_stream_exists.py`.
   They test only those two units, and they read the deleted sources.
4. Leave the profile tooling (`tools/file_stream_load.py`,
   `tools/file_stream_exists.py` and their context JSON) to the profile cleanup.
5. Run tryunit on `tu-file-stream`, which must print EXACT for all 17, then run
   `TU_BASE_REF=origin/main python -m tools.check_repository`.
6. Delete this directory.
