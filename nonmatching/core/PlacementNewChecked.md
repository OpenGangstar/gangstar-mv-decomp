# operator new(unsigned, void*, unsigned) (_ZnwjPvj, 0x510908, 64 B): exact, not selected yet

Source: `PlacementNewChecked.cpp`, unit: `PlacementNewChecked.patch`. The retail file is thread.cpp (STT_FILE #38254). No credit.

The function is exact after linking. On 2026-12-24 a trial unit `tu-thread` passed tryunit:

    EXACT tu-thread _ZnwjPvj size=64 sha256=7e74249ba6896f5e10913caa674b66a62ad2a34fa35dc3ebb1ac6da5e23f8b43

Its settings were `miami_tu_v1` with the flags of `tu-vox`, `kept_weak` for the function,
`external_functions` for `glf::Assert` (0x515a9d), GOT slot 0x674068 for the flag, `.rodata.str1.4` at
0x5e0720 (72 B) and the extra definition `_ZZnwjPvjE14isIgnoreAssert`.

The flag is a WEAK byte in `.bss` at 0xae0185, in the run that `config/tu-data.tsv` gives to
MemoryProfiler.cpp. `check_repository` refused the unit for that reason until got-tools v3.7.16, which
accepts the byte as a `weak_statics` entry (docs/BUILDING.md). The evidence in retail:

- `$t` of thread.cpp marks the start of the function (0x510908).
- thread.cpp (#38254) is linked between MemoryProfiler.cpp (#38238) and console.cpp (#38371), and no
  local `.bss` symbol follows 0xae0184 before console.cpp's.
- The only aligned literal of the flag's GOT slot in retail code is at 0x51093c, inside the function.

With the patch, `tryunit` prints the line above again and `check_repository` returns 0.

To select it: copy `PlacementNewChecked.cpp` to `src/game/core/thread.cpp`, apply the patch (config and
objdiff entry), and verify. The ledger row still belongs to persist-core, so this was not done here.

Attempts: 1 form (the trial units used the same function).
