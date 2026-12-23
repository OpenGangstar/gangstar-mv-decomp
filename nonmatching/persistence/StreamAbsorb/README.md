# Stream.cpp TU with Write(Stream&, int) absorbed (staged for got-tools v3.7.7)

This is the absorbed form of the unit `tu-stream` (Stream.cpp#16542). It adds
`Stream::Write(Stream&, int)` (0x36a09d, 160 B) to the 8 functions that
`tu-stream` already selects, 9 in all. It also adds `-fstack-protector` to the
unit flags. That flag affects only Write(Stream&, int), the only function with a
local array.

- `Stream.cpp` replaces `src/game/persistence/Stream.cpp`.
- `tu-stream.json` replaces the `tu-stream` entry in `config/android-arm.json`.
  It already holds the `__stack_chk_fail`/`__stack_chk_guard` bindings and the
  `_ZTV6Stream` COMDAT referrer digests.

With this unit staged in place, `tryunit --measure` shows no byte differences in
any of the 9 functions.

## Why it is staged here

`tools/build.py` (v3.7.5) requires any unit that selects `Stream::Write(Stream&, int)`
to use its dedicated profile `miami_stream_write_stream_v1`. A TU unit that
selects it fails with this error:

    MISMATCH (ValueError): Stream copy requires its dedicated verification profile

got-tools v3.7.7 retires that profile.

## Redo steps once v3.7.7 is on main

1. Copy `Stream.cpp` over `src/game/persistence/Stream.cpp`, and the unit from
   `tu-stream.json` over the `tu-stream` config entry.
2. Delete the bespoke-profile unit `stream-write-stream`:
   - its entries in `config/android-arm.json` and `objdiff.json`;
   - its line in `config/tu-legacy-units.txt`;
   - its source, `src/game/persistence/StreamWriteStream.cpp`.
3. Delete `tests/test_stream_write_stream.py`. It tests only that profile.
4. Leave the profile tooling (`tools/stream_write_stream.py` and
   `config/android-arm-stream-write-stream-context.json`) to the profile cleanup.
5. Run tryunit on `tu-stream`, which must print EXACT for all 9, then run
   `TU_BASE_REF=origin/main python -m tools.check_repository`.
6. Delete this directory.
