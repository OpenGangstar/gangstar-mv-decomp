# CHudManager::setThrottleMode verification

The selected game function is `_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE` at Miami Thumb `0x2c201d`. The original candidate 2 compiler object reproduces every one of the 148 retail selected bytes, with SHA-256 `8bc92bbd24cad9a25ccc1f1bbdeff329005b93e52ce7d2761c765bf6dac18d8e`. The default normal link reproduces the complete retail extent, and raw and linked objdiff both report 100% on each side. Coordinator production verified both live retail and retail-free replay. Full-project gates and publication remain pending.

## Retail behavior and shared source

Miami live Ghidra and the independently pinned retail image agree on all 128 instruction bytes and 20 selected literal bytes. Ghidra models all 64 instructions. The extent contains no direct calls, relocation overlaps or caller GOT lookup. The three register calls use the confirmed primary HUD slots +8 for visibility, +4 for hide and +0 for show. Four caller windows, both loaded HUD tables and the retail constructor relocation join establish the consumed receiver. Complete live caller bodies and direct live constructor GOT readback remain unverified.

The source uses the observed driver pointer at manager+12 and mode field at manager+32. It preserves the mode guards, two-stage flag updates, selected throttle value and subsequent refresh. The two-word visibility flag representation at driver+8 reconciles the register lifetimes and the conditional retained high-word store. Related verified driving and walking HUD code use the same 64-bit source representation, and the driving show routine checks bit 32 in the upper word. The successful candidate establishes a compatible implementation. The original declared class types, exact qualifiers and complete class layouts remain unestablished.

WCH commit `69988911f45f44aa0abe5305ed57be7161e1d984` records the same weak symbol as matched Thumb at `0x2ebc9d`, size 140, with source at `src/game/hud/CHudManager.cpp` line 396. The adapted Miami mode values, flags and store timing follow the independent native evidence. The WCH Git source, headers, match metadata, image and [MIT notice](../../src/game/world/WCH-LICENSE.txt) are pinned. WCH live Ghidra was unavailable.

## Original objects

Both candidates used GCC 4.4.0 and the existing 11 stock Thumb flags. Candidate 1 modeled the observed upper-word access with a local volatile reference and retained the exact extent, mappings, calls and mask literals. It differed by 13 selected bytes in the grouped mode branches. Candidate 2 used an ordinary 64-bit visibility field and completed successfully with empty streams. Both objects and their input/output closures remain preserved.

Candidate 2 original ELF SHA-256 is `83f03244de13a64f2c2f847ddee162502b7093892bb66ca656f4345672e9a9bb`. The sole nonempty allocated section holds the weak Thumb function with Thumb mapping at 0, data mapping at 128, all five literal words inside the selected extent and zero ELF relocations. The unit uses the default verifier with no external bindings. The default link placed the unmodified object at even address `0x2c201c`. It preserved the sole 148-byte allocated section, weak selected symbol, full Thumb/data mapping and zero relocations. The linker used the original object and no binding object.

## Normal link and reference

The linked ELF SHA-256 is `d39323ee8de650807e440dde11c999af5740be047035e671ae884a08208da76e`. The independent reference ELF SHA-256 is `067ad7257b3bbc7d02ff91451622a5bd96bb0367fd90d685789dc98343c68e04`. Reference assembly and each mapping normalization stage reproduce the complete selected extent. All seven linker, reference and objdiff commands completed successfully with empty stdout and stderr. The confirmed selected literals contribute no separate data bytes. No helpers or unit completion receive credit.

## Production live and replay

The configured production verifier ran once with live retail and once from the frozen retail record. Both passes reproduced the same original object and normal ELF, including all 148 bytes, weak symbol binding, Thumb and literal mappings, and zero relocations. The two compiler version checks, two compiles and two links completed on the first attempt with empty stderr. No external definitions or separate literal data earn credit. The 148 selected game bytes are the only accepted increment, subject to the pending project gates and publication.

## Project record and rebuild

The full 126-unit retail record and rebuild pass at 187 game functions,
19,414 code bytes and 256 data bytes. Both preserve every prior unit and
all 375 earlier original, linked and reference containers. The record has
872 successful commands and one terminal Cygwin fork failure retried with
unchanged arguments; the rebuild has 872 successful commands without an
external retry. All diagnostic streams remain in local receipts.

Both reports have SHA-256
`d1bf62dd7757c61d4e0de43bf5c23c623e0600515cc9a4244045658954282ac8`.
All 8,045 function rows remain present across 228 viewer units. The sole
function change is the throttle method under the original
`input/FlyingControlHandler.cpp` grouping, from 0% to 100%. Its weak symbol
and native source attribution are preserved. All 600 tests passed in 30.463 seconds after an unchanged-suite rerun
following a terminal Cygwin vfork failure. Both logs are preserved.
Clean-clone and publication gates remain separate.
