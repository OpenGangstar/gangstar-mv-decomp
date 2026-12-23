# operator new(unsigned, void*, unsigned) (_ZnwjPvj, 0x510908, 64 B): engine code, not counted

Source: `PlacementNewChecked.cpp`. The retail file is thread.cpp (STT_FILE #38254).

The function is exact after linking (trial unit `tu-thread`, 2026-12-24, sha256
7e74249ba6896f5e10913caa674b66a62ad2a34fa35dc3ebb1ac6da5e23f8b43), but it must not be selected: it is
glf's checked placement new. Its assert string names `lib\glf\...\source/iConfig.hpp`, and every other
function of thread.cpp is glf library code. `config/functions.tsv` calls it game code only because a
general pattern in `config/areas.json` covers all allocation operators.

`Destruct<vox::StreamInterface>` (0x5499bc, 10 B) is the same case. It is exact too, but its file,
vox_internal.cpp, is part of the vox library.

Attempts: 1 form.
