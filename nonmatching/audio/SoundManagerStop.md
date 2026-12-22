# SoundManager::stop (0x36f650, 216 B): near match

- Flags: calibrated GCC 4.4.0 flags. No stack protector is needed.
- Size: 216/216. The harness reports `non_reloc_diff=8`, with the first difference at +0xb2.
- The only difference is in the STLport-style `vector::erase` tail:
  - Retail sets up memmove's arguments as `mov r1,r8; adds r0,r4,#0`. The object sets them up as `adds r0,r4,#0; mov r1,r8`.
  - After the memmove, retail reloads `finish` with its own `mov r8,r3` and branches to the shared `subs r3,#4` block. The object crossjumps into the `mov r8,r3` of the size==0 path.
- Erase forms tried, all giving the same tail:
  - `copyTrivial` with a conditional return;
  - an `if (size) memmove` form;
  - a templated `copyPtrs` wrapper;
  - an explicit `next` and size inside erase;
  - `end()` instead of `finish`;
  - a static inline helper.
- The same erase helper is involved in the nonmatching stopAllSounds (0x36fb0c). A fix for one probably fixes both.
