# operator new(unsigned, void*, unsigned) (_ZnwjPvj, 0x510908, 64 B)

Source: `src/game/core/thread.cpp`, unit `tu-thread`. The retail file is thread.cpp (STT_FILE #38254).

The flag is a WEAK byte in `.bss` at 0xae0185, in the run that `config/tu-data.tsv` gives to
MemoryProfiler.cpp. `check_repository` refused the unit for that reason until tools v3.7.16, which
accepts the byte as a `weak_statics` entry (docs/BUILDING.md). The evidence in retail:

- `$t` of thread.cpp marks the start of the function (0x510908).
- thread.cpp (#38254) is linked between MemoryProfiler.cpp (#38238) and console.cpp (#38371), and no
  local `.bss` symbol follows 0xae0184 before console.cpp's.
- The only aligned literal of the flag's GOT slot in retail code is at 0x51093c, inside the function.

Attempts: 1 form, from the pool worker persist-core.
