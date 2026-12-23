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
| `PVRTDecompress.cpp` | PowerVR SDK | 2 | 592 | exact |
| `PVRTDecompressFull.cpp` | PowerVR SDK | 3 | 1,318 | 24 bytes exact, two functions open |

Three more have no file here: the IGP operators `_ZnajPKc` (0x57d200) and `_ZnwjPKc` (0x57d224) were
never attempted, and `Destruct<vox::StreamInterface>` (0x5499bc, exact) is described in
`PlacementNewChecked.md`.

PVRTDecompress.cpp is the PowerVR SDK texture decompression helper, Copyright (C) 2000-2008 Imagination
Technologies Limited. Its open functions, `TwiddleUV` and `PVRTCDecompress`, need no more work.
