# FileStream::Seek(int, int) — 0x369aa1, 52 bytes — nonmatching

Source: FileStreamSeek.cpp (adapted from WCH FileStream.cpp Seek; Miami maps
origin to glf::ios::seek and dispatches to an optional glitch::io::IReadFile at +0x570,
else the embedded glf::FileStream at +8).

Flags: -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections
-fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale
-fno-strict-aliasing. Externals: _ZN3glf10FileStream4SeekEiNS_3ios4seekE (0x512e61).

Attempts:
1. `switch (origin)` -> GCC switch-conversion emitted a GOT-relative byte table (size differs).
2. if/else-if chain -> all bytes equal except the final tail: retail
   `adds r2, r3, #0; adds r0, #8; bl glf::FileStream::Seek`, ours
   `adds r0, #8; adds r2, r3, #0; bl ...` (two instructions swapped, +0x2a).
3. Inverted condition (`if (!alternateFile) file.Seek(...) else ...`) -> identical output to 2.

Next hypothesis: argument/this evaluation order differs in the original, e.g. glf
member reached through a reference/pointer local, or mode passed via a helper
(static inline conversion function) so `mode` is materialised before the `this` adjust.
