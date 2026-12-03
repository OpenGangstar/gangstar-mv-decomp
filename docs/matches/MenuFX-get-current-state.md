# MenuFX::GetCurrentState local match

The Miami game entry at Thumb 0x3b0b51 covers all 28 bytes and 14 instruction starts. Live address 0x3c0b50, retained listing and the pinned ELF agree. Thirteen direct call sites across ten named Miami caller bodies were checked against the native Thumb encodings and complete live ELF-backed caller extents. They include the current-state name accessor, menu stack operations, device input and MenuFX GetStateHandler fallback. The entry has no callee, local literal or selected relocation, and the default unit omits external bindings.

The helper loads signed count at receiver+280. For a nonpositive count it returns a null State pointer without reading the array. On the positive path it reads the State-pointer base at +276, decrements the count and returns the four-byte entry at that index. The complete fresh MenuFX C2 body confirms the separate +276/+280/+284 stack fields. The standalone source describes only the two consumed stack words.

Matched WCH menufx.cpp:753 at Thumb 0x3ecaa9/26 supplies the same signed count guard and last-entry return. The same-mangled catalogue row, WCH references and complete 26-byte WCH ELF function were verified. At capture, the target was not selected in the 127-unit integration. It had appeared only as a native dependency in prior research.

## Original and normal verification

The compiler produced a pristine 952-byte original ELF with the full 28 selected Thumb bytes equal to retail. The selected section has one Thumb mapping, no other allocated payload, no alignment bytes beyond the symbol and no relocations in the whole ELF. GCC exited zero with empty streams. The compiled source has Git blob `dc869da744fcf8c0ed67bbc1fac7fd84de888088`.

The existing default no-binding link places the same complete selected body at 0x3b0b50, with the Thumb entry at 0x3b0b51. Four GNU commands produced this normal ELF and the independent reference. Both whole images have no relocations. The final reference maps only Thumb bytes from offset zero. The two actual objdiff commands measured **100.0% on both sides**, in both the raw and linked comparisons. All six native commands exited zero with empty streams.

| Artifact | SHA-256 |
| --- | --- |
| Compiler ELF | `46f6e59328c6abaed9011c76f6c41af993e077adb9b435afe6c5963f4682d5b3` |
| Normal linked ELF | `778f6ec536960cd91cc7f17648cfdbbf4dc2a838f23e134a7416be1ff118a6c2` |
| Independent retail reference | `ecb0b7850164676c9dc77df8bfc21c14dc6ad80e5807d64839b2dc354af4e27a` |

To reproduce the original object from the repository root, set `ARM_EABI_GCC` to the pinned ARM GCC 4.4.0 executable and make its runtime DLLs available on `PATH`.

```sh
mkdir -p build
"$ARM_EABI_GCC" -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -c src/game/ui/MenuFXGetCurrentState.cpp -o build/menufx-get-current-state.o
```

The coordinator ran the production verifier with the retail ELF and replayed it with recorded evidence. Both runs reproduced the complete compiler and linked ELFs above under the original source basename. The replay GCC printed three internal Cygwin child-fork diagnostics, then exited zero with the expected original ELF. The selected contribution is 28 game-code bytes with zero data and dependency bytes.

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


## Full project gates

The 129-unit retail record and rebuild pass at 190 game functions,
19,562 code bytes and 256 data bytes. All 378 prior original, linked and
reference containers remain unchanged, and all nine new containers are
reproduced. The record retains three terminal Cygwin retries and the
rebuild four; each retry uses unchanged arguments and all diagnostics are
preserved. Both reports have SHA-256
`ca418c677d1ce9d463c04c8b85bc66e0b8f6c09d31aed57925477fd11138a799`.
All 600 regression tests pass in 23.809 seconds. Clean-clone and publication
gates remain separate.
