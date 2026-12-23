# Engine and third-party functions, not counted

These sources reproduce retail functions that `config/areas.json` once labelled as game code. They
belong to engine or third-party libraries, so they are outside game progress and no unit selects them.
All were relabelled on 2026-12-24 after a review of the files they come from.

| Source | Library | Functions | Bytes | State |
|---|---|---|---|---|
| `gameswf_allocator.cpp` | gameswf | 4 | 32 | exact |
| `vox.cpp` | vox | 2 | 120 | exact |
| `AdpcmState.cpp` | vox | 4 | 28 | exact |
| `PlacementNewChecked.cpp` | glf | 1 | 64 | exact |
| `app.cpp` | glf | 9 | 488 | exact |
| `AndroidTouchEvent.cpp` | glf | 1 | 168 | exact |
| `PVRTDecompress.cpp` | PowerVR SDK | 2 | 592 | exact |
| `PVRTDecompressFull.cpp` | PowerVR SDK | 3 | 1,318 | 24 bytes exact, two functions open |

Three more have no file here: the IGP operators `_ZnajPKc` (0x57d200) and `_ZnwjPKc` (0x57d224) were
never attempted, and `Destruct<vox::StreamInterface>` (0x5499bc, exact) is described in
`PlacementNewChecked.md`.

## Evidence

A function is labelled as engine or third-party code only when that is confirmed for the function itself.
The retail symbol table gives the source file of each one.

| Functions | Evidence |
|---|---|
| gameswf allocation operators | defined in gameswf_allocator.cpp, where every other function is in the `gameswf` namespace; they take a gameswf memory hint |
| `GetTimeDT`, `_GetTime` | defined in vox.cpp, whose other 103 functions are all in the `vox` namespace; only vox code calls them |
| `Destruct<vox::StreamInterface>` | emitted in vox_internal.cpp for a vox type; only vox code calls it |
| `AdpcmState` | defined in AdpcmState.cpp among the vox objects; only the vox IMA ADPCM decoders call it |
| `operator new(unsigned int, void*, unsigned int)` | its assertion names `lib\glf\...\source/iConfig.hpp`; emitted in the glf file thread.cpp |
| `_ZnajPKc`, `_ZnwjPKc` | defined in GLMemory.cpp; all 191 calls to them come from IGP files |
| PVRTDecompress.cpp | the published PowerVR SDK file has the same name and defines the same helpers; only the glitch engine calls it |
| app.cpp | retail built this file as `lib\glf\...\source\app\app.cpp`, the path that its `glf::App::Run` names; the game's own files are under `sources\` |

`SetOrientation(glf::Event)` (0x28374c) has a similar name but is defined in the game's Application.cpp. It stays
game code.

PVRTDecompress.cpp is the PowerVR SDK texture decompression helper, Copyright (C) 2000-2008 Imagination
Technologies Limited. Its open functions, `TwiddleUV` and `PVRTCDecompress`, need no more work.
