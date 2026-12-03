# CHudManager::hide research

Miami exports the 66-byte Thumb function at `0x2b56f5`. The retail SHA-256 is `40a6982486a91682c1b84308ee27848d201b8417c3d0c1d32876a27eab0a3bd1`. Live Ghidra at `0x2c56f4` covered all 33 instructions. The following `c046` alignment sits outside the selected extent.

The manager reads its active HUD at +4 and the reset range at +212 and +216. It computes the unsigned element count and reloads both endpoints after each reset callback. Reset dispatch consumes HudElement primary byte slot +32. Active hide dispatch uses IHud byte slot +4. The manager writes 1 at byte +233 after active hide. The recovered declarations describe those accesses and slot prefixes. Complete class layouts and the original counter type remain unknown.

The matched WCH source is `src/game/hud/CHudManager.cpp:187` at `69988911f45f44aa0abe5305ed57be7161e1d984`, Thumb `0x323d69`, 64 selected bytes. Miami adds the trailing byte store and uses its own observed storage offsets. WCH Git blobs and retail ELF establish the reference. Live WCH MCP was unavailable. The WCH MIT notice is retained at `src/game/world/WCH-LICENSE.txt`.

| Candidate | Selected bytes | Raw objdiff, both sides |
| --- | ---: | ---: |
| C1, WCH-style unsigned index | 66 | 99.545456% |
| C2, signed index against the same unsigned count | 70 | 90.69697% |

C1 matches 31 of 33 instruction encodings. At +0x2e C1 compares count against index and at +0x30 branches with BHI. Miami compares index against count and branches with BLO to the same loop target. The only differing bytes are +0x2e and +0x31. Pointer loads, callback sites and final state write agree exactly. WCH uses the same comparison orientation as C1. C2 adds a second zero initialization and a backedge copy to maintain separate addressing and comparison state. It retains count-first BHI. The final active hide and visibility write still agree, at offsets shifted four bytes.

Both scores came from separate raw objdiff calls against an independent reference that preserved all 66 retail bytes and the Thumb mapping. Its exterior alignment was verified independently of the symbol and contributes zero credited bytes. C1 is preserved byte-for-byte as inactive source. This pass ended after two original compiler invocations and earns zero function, data, dependency or unit credit. Linked and production verification are pending an exact reconstruction.

From the Miami repository root, set `$gcc` to the pinned Android NDK r4b GCC 4.4.0 `arm-eabi-gcc.exe` and run the original flags against the inactive source.

```powershell
New-Item -ItemType Directory -Force build/hud-hide-repro | Out-Null
& $gcc -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -c nonmatching/hud/CHudManagerHide.cpp -o build/hud-hide-repro/hud-manager-hide.o
```

To reproduce C2, copy the source separately and change only `unsigned int index` to `int index`. Use the same compiler, flags and basename with a separate output directory.
