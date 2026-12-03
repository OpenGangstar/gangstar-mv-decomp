# MiniMap::update research

Miami Thumb `_ZN7MiniMap6updateEd` at `0x2bbae5` spans 204 bytes and 92 instructions. Its SHA-256 is `6f4e00aa45fe521d1f12aa665503da3e87190fa2f5ec0cb499cc3bc02ba1c72f`. Live Miami Ghidra memory agrees with all 204 bytes. Ghidra models 158 bytes and six calls, and warns at the first `__aeabi_fsub`. The remaining five sites were independently identified from the full native bytes and verified PLT import bindings. The graph and prototypes were left as observed.

The same-symbol matched WCH source is `src/game/hud/MiniMap.cpp:100` from `69988911f45f44aa0abe5305ed57be7161e1d984`. Its Thumb function is 170 bytes at `0x3294b9`. The source supplies the enabled guard, speed-scale interpolation and sentinel traversal. Miami adds the float elapsed argument in `AnimObject::UpdateFrame(float)`. The WCH Git blobs, retail ELF and match metadata were pinned. Live WCH MCP was unavailable. The WCH MIT notice is retained at `src/game/world/WCH-LICENSE.txt`.

Miami's 148-byte allocation and initialization establish the flag word at +12, list sentinel at +92, followed object at +100, scale at +108, and thresholds and scales at +128 through +140. The borrowed LevelObject-relative speed slot is +140. Vehicle and Character tables agree with the speed dispatch. Player uses its Character-relative pointer at object +4 and secondary vtable address point +0xb8. Tracked registrations allocate 20-byte nodes with next at +0, marker at +12 and a flag at +16. The update reads next after the callback. Complete class layouts and original local declarations remain open.

| Candidate | Selected bytes | Raw objdiff, both sides |
| --- | ---: | ---: |
| C1, named interpolation intermediates | 206 | 76.95652% |
| C2, nested WCH interpolation expression | 206 | 77.88043% |
| C3, branch-local tracking advances | 204 | 85.76087% |
| C4, local float accumulator | 206 | 91.95652% |

Each score came from a separate CLI comparison of the original GCC object against an independent 204-byte retail reference. Its sole Thumb mapping is at offset 0 and it has no relocations. The `c046` suffix in C1, C2 and C4 sits outside the selected symbol and earns zero credit.

C2 recovers the retail subtraction order and multiplication arguments. C3 recovers the tracking loop and both tracking call offsets. C4 recovers the float-add arguments and call offset and scores highest on both sides. It still holds the manager in r4 and the speed value in r5, the opposite assignment from retail. The extra manager copy at +0x96 shifts the otherwise equivalent tracking loop by two bytes. C3 remains the equal-size specimen. Preserve both original objects for this distinction. The first pass ended after four compiler probes. Further reconstruction requires new type or compiler evidence.

The inactive archive contains the exact C4 input bytes. No linked or production match is established. This work earns zero function, data, dependency and unit credit. To reproduce the archived object from the repository root, set `$gcc` to Android NDK r4b GCC 4.4.0 `arm-eabi-gcc.exe` and run the retained flags.

```powershell
New-Item -ItemType Directory -Force build/minimap-update-repro | Out-Null
& $gcc -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -c nonmatching/hud/MiniMapUpdate.cpp -o build/minimap-update-repro/minimap-update.o
```
