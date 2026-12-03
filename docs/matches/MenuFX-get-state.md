# MenuFX::GetState verified match

The Miami game entry at Thumb 0x3b0dc1 covers all 68 bytes and 33 instruction starts. Live address 0x3c0dc0, retained listing and the pinned ELF agree. The integration had 127 verification units at capture, with no selected unit or research row for this function. Four distinct direct Thumb callers were verified across their full ELF bodies and actual branch anchors: MenuManager getState, draw and isCurrentState, and MenuFX SetMenu.

The signed registered-state count at MenuFX+264 is tested before loading the array pointer at +260. Each entry is a four-byte State pointer. The routine calls strcmp with state name at State+8 in r0 and the caller's const char* in r1. It returns the first matching State pointer, or null if the count is nonpositive or no match succeeds. No extra guards intervene before strcmp in the measured positive-count path. Valid State entries and C-string pointers are assumed on that path.

Fresh MenuFX C2 memory confirms registered-state words +260/+264/+268. Fresh RegisterState memory confirms the pointer record stride, append count and fallback to State+8. Fresh State C2 places the constructed name at +8 and the first weak-pointer words at +72/+76. WCH declares the 64-byte name over that observed interval. The standalone candidate consumes the array pointer/count and name address without supplying full class definitions.

The only call is Thumb BLX at +0x30 to the 12-byte ARM strcmp PLT entry at 0x27e85c, live 0x28e85c. The pinned PLT bytes, live readback, native instruction encoding and R_ARM_JUMP_SLOT at GOT 0x673d14 authenticate the import. The existing default retail binding validator returns precisely this dependency. No selected data or dynamic relocation remains.

Matched WCH menufx.cpp:538 at Thumb 0x3ecd89/60 provides the direct source lead, with the same signed indexed scan and first zero strcmp return. Pinned WCH source, declaration and manifests were checked against Git and the complete WCH ELF body.

## Original and normal verification

The first original GCC 4.4.0 compile used the eleven default flags. It emitted 64 selected bytes and advanced an array cursor before the next strcmp. The actual raw objdiff score was 83.63636% on both sides. The original attempt and exact inactive source are preserved in the separate research record.

The second original compile used the same LF source at the same path and added only `-fno-ivopts`. [GCC 4.4.0 documents](https://gcc.gnu.org/onlinedocs/gcc-4.4.0/gcc/Optimize-Options.html#index-fivopts) this pass as controlling tree induction-variable strength reduction, merging and elimination. The resulting 1,052-byte ELF restores the stable array base, shift by two and indexed read. The preserved raw object matches all 64 nonrelocated bytes and has one canonical strcmp relocation at the retail call site +0x30. GCC printed two internal Cygwin child-fork diagnostics before returning zero and writing the expected object. This is a verified per-unit setting; the original shipping flags remain unestablished.

The existing default ARM PLT link places the selected 68 bytes at 0x3b0dc0, with Thumb entry 0x3b0dc1. GNU ld resolves the canonical call directly to the real ARM strcmp PLT entry at 0x27e85c. The binding ELF contains the typed zero-byte absolute symbol and no allocated storage or relocations. All 68 selected linked bytes equal retail. The whole normal and reference ELFs have no relocations. The actual raw objdiff measured **98.181816% on both sides** and the linked comparison measured **100.0% on both sides**. All seven normal diagnostic commands exited zero with empty streams.

The default-flag history and failed exact comparison remain preserved. The coordinator full 131-unit retail record and rebuild pass. An independent six-command replay without loading retail reproduces both original and normal linked containers. Clean-clone and publication results are recorded in the pull request.

| Artifact | SHA-256 |
| --- | --- |
| Compiler ELF | `6b69fb69d69a093e335dc378c9dad85f5a43a1ee5fefeb4e33bc4029e07b73eb` |
| Normal linked ELF | `4fd9244901c4d89a0540254d74ae4816205812fd688a49afe84eb09a018e9c39` |
| Independent retail reference | `4d54369c97c7592d7cd0db2bdfc543654f802d053a12c2fe085c6f5520be5be0` |

To reproduce the original object from the repository root, set `ARM_EABI_GCC` to the pinned ARM GCC 4.4.0 executable and make its runtime DLLs available on `PATH`.

```sh
mkdir -p build
"$ARM_EABI_GCC" -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -fno-ivopts -c src/game/ui/MenuFXGetState.cpp -o build/menufx-get-state.o
```

The objdiff unit uses the normal linked ELF as its base so the configured retail strcmp interworking is resolved for display. The unlinked compiler object remains available for the independent raw comparison.

## WCH Git provenance

All entries are from `69988911f45f44aa0abe5305ed57be7161e1d984`.

| Relative path | Git blob | SHA-256 |
| --- | --- | --- |
| `config/functions.tsv` | `914b980d90c56e53668dc27190ba6476e1e9a932` | `47fa40285d96ca8f515d0b718f15ea3c13dcdced48e9f67ce6090adf81e69603` |
| `config/matches/menu-manager-helpers.json` | `626a9256ee063bc234cff755c6f3f9909d58a1b0` | `06892d7b2f6869c5123c0cd1f62827aa9641ed1444fe57bd5088a285ada2e1dc` |
| `config/matches/renderfx-animation.json` | `0b221087763b7a581ab2cf2c8cf84a11b0d3064e` | `b9068dc67335e0299550ef5fa01fa15b2e359dea36fbb32e4fc6e34a38b5ffde` |
| `src/game/rendering/menufx.cpp` | `d325dd177a4493333c4cd7456ff1dc316652ac80` | `c88f444a5feacfcf61b15ef0c6ed57b5f8572a39e1d686b1945b5df5ae6a8a4f` |
| `src/game/rendering/RenderFX.h` | `c42af178c0bed5eb05f1aa6d70487c07d062098b` | `95ba719b6a69f0e381f4f036f3b70ac1ba1c6be1cd48a6f701f11a49b2dc41ba` |
| `src/game/ui/MenuState.h` | `ff6fb003edf8d32e13a4f5c14898bc85f9fbcf38` | `e46ff8e0da1daaf76f45fa1537df35c4b041911c2bc32aca3b9c06ef9c52e7a0` |
