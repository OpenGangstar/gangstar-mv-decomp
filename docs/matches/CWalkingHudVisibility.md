# Walking HUD visibility

The three Thumb functions in `walking-hud-visibility` cover 152 bytes of Miami game code. Each compiler section and each ordinary link at its original address matched the complete retail symbol. No relocations, external bindings or additional data are required. Both raw and linked Objdiff comparisons against the stock reference measured 100% on both sides for each function.

| Method | Thumb entry | Bytes | Behavior |
| --- | --- | ---: | --- |
| showMinisave | 0x2b7ea1 | 60 | Manager +124, bit 32 |
| showCash | 0x2b7f19 | 32 | Bit 13 only |
| showSprint | 0x2b7f39 | 60 | Manager +112, bit 34 |

The 60-byte gap belongs to the separately verified `showSpyGauge`. The cash function includes 26 flow bytes, one alignment halfword and the mask literal `0xffffdfff`. The first diagnostic failed to resolve an absolute Windows path. The successful comparisons used relative project paths with the same binaries.

For minisave and sprint, enabling calls the child show slot only when the HUD is visible and always records the requested bit. Disabling calls hide before clearing the bit. The manager pointer is at +16. Two observed words at +8 and +12 support a 64-bit visibility mask interpretation. The original member type, complete class layout, concrete child types and original return declarations remain uncertain.

The WCH reference is `src/game/hud/CWalkingHud.cpp` at `69988911f45f44aa0abe5305ed57be7161e1d984`. Its cash method uses bit 15. The Miami-only minisave and sprint methods combine the visibility check in WCH `nearCar` with the toggle pattern of `showSpyGauge`. Both games were checked through Ghidra MCP and against their respective retail spans. The [MIT notice](../../src/game/world/WCH-LICENSE.txt) covers the adapted source.

The GCC 4.4.0 flags follow `walking-hud-show-spy-gauge`. The private comparison used the same source with a final CRLF. Repository line endings are LF. The registered LF source subsequently passed the full retail record verification, full retail rebuild, and installed retail-free replay. All three functions reproduced the same 152 bytes. The eight fresh runtime products across this cohort matched their accepted compiler and linker artifacts; no reference targets were regenerated during replay. See the [cohort verification record](../../DECOMP_TASKS.md#cohort-185-local-record-and-validation-recovery) for the preserved controller stops and independent recovery audit.
