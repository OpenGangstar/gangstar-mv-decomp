# StringManager::unloadPackSheet local match

The byte-verified Miami game function `_ZN13StringManager15unloadPackSheetEjj` occupies 128 Thumb bytes at `0x366499`. The primary Ghidra read and pinned retail ELF agree on all 128 bytes and 61 instruction starts at loaded address `0x376498`. The selected mapping is Thumb from offset zero. The target contains no literal pool, GOT access, or computed call.

Both constructors clear 416 bytes at receiver offset +8. The pack counter iterates eight packs, and `unloadPack(unsigned)` visits thirteen sheets per loaded pack. The separate `isPackSheetLoaded` method reads the same table slot and returns zero or one. Together these establish the consumed 8-by-13 table layout with four-byte pointers. The caller ignores the return register. The reconstruction uses the WCH void declaration and a partial storage view.

The selected method first tests the requested sheet. For each nonnull string entry it calls array delete, clears the pointer after the call, and advances. After that loop it reloads the sheet pointer. If the first entry was null it retains the first table pointer. It conditionally array-deletes the table and then clears the manager's sheet slot. WCH supplies the same cleanup structure and explicit slot reread. Miami uses thirteen sheets per pack and array-delete semantics for both deletion sites.

| Offset | Linked call | Retail Thumb entry and extent |
| --- | --- | --- |
| `+0x10` | `StringManager::isPackSheetLoaded(unsigned,unsigned) const` | `0x365e41`, 22 bytes |
| `+0x36` | `operator delete[](void*)` | `0x281419`, 10 bytes |
| `+0x5e` | `operator delete[](void*)` | `0x281419`, 10 bytes |

## Original and normal verification

One GCC 4.4.0 invocation produced the unchanged C1 compiler object. The process returned zero with empty stdout and 1,809 stderr bytes from internal Cygwin fork recoveries. The original object's 116 nonrelocation bytes equal retail. The three remaining four-byte groups are the validated canonical Thumb call relocations at the offsets above.

GNU assembly produced two typed absolute Thumb bindings with zero allocated bytes. The normal link consumed the original compiler object and placed its 128-byte section at `0x366498`, with Thumb entry `0x366499`. All selected bytes equal retail, including the three resolved BL instructions. The normal ELF and the independent retail reference have no relocations. Five GNU commands and two objdiff CLI commands passed with empty streams. Objdiff measured **99.7541% raw** and **100.0% linked** on both sides. The production objdiff entry uses the normal linked ELF.

| Artifact | SHA-256 |
| --- | --- |
| C1 source | `5b43982c8d3ab9bf5b728f9f5c692857be19442e1a5d45c5a25649470ecb8909` |
| Original compiler ELF | `12e6b712ce713734d1764ded8f779032a5a206667c1512f28412d3c6c2010d61` |
| Original selected bytes | `1df204fed307ece3a14be9ec0b996fccbbc676eff85adaea4873048a33507412` |
| Normal linked ELF | `b0ffac83d577f6201cf3310298d9ff4441f9db84f1d3392c4d17ff93772d6aa6` |
| Normal selected and retail bytes | `c22b9ea299b38e16c994aa3b8ad0b4a32963e38b8ce995cab30e8b0bec66d0f0` |
| Independent retail reference | `87c848ec852c93f0a41bd5c34bdf973b7a7f1b4f07e37f174eab8f20a6d9b082` |
| Zero-storage dependency bindings | `c79e32b6b3e58608492ade84c1d9d8b21e151220e364eeff5ab2de8696b18bf6` |
| Raw objdiff report | `a926241a17292f6a56ddf7510bb956048024a8957e61874a6ff7e20ad278de7e` |
| Linked objdiff report | `3ff02fb5cac3e6a82dd2cbff697abff791fb4dd4a18ef74587150b688cc22014` |

```sh
arm-eabi-gcc -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -c src/game/persistence/StringManagerUnloadPackSheet.cpp -o build/string-manager-unload-pack-sheet.o
```

The historical shipping flags, full original class declaration, and exact original return-type metadata remain unestablished. The coordinator completed the full retail record, rebuild and installed retail-free replay before accepting local match credit. Only the 128 selected game-code bytes qualify. Neither dependency contributes game or data credit.

## Coordinator validation

The full 134-unit retail record passed with 918 successful commands in 919
attempts. The rebuild passed all 918 commands on their first attempts. Both
retain all 133 previous unit configurations and recorded symbols, all 613
previous binary artifacts and the ordered 912 prior successful commands.
The installed-source replay performed four commands without loading retail
and reproduced the same original object, binding object and normal linked
ELF. All 603 regression tests passed with the required ARM fixtures; the
repository and generated-progress checks passed. Only the 128 selected code
bytes contribute new credit. Clean-clone and CI checks remain required for
publication.

## WCH Git provenance

The pinned WCH function at Thumb `0x34b5a5` has a 114-byte matched extent and SHA-256 `5ffdb75c344c75a772c41113da6120ae1f1bf933a5a0d0a6a2d68dd5ac91da37`. The reference source is at `src/game/persistence/StringManager.cpp:98` in commit `69988911f45f44aa0abe5305ed57be7161e1d984`. The repository retains the WCH MIT notice in `src/game/rendering/WCH-LICENSE.txt`.

| WCH path | Git blob | SHA-256 |
| --- | --- | --- |
| `src/game/persistence/StringManager.cpp` | `80c8a4f19fbb73eab4eba6ebd51e2b79874fc1d5` | `8ddcca1c4e5b2986f9c6a38432e840167f89f73b57eb3fd27287991f2c1230d8` |
| `src/game/persistence/StringManager.h` | `444bbaa183d9a4735ef2899a2dd3b3957a49c6da` | `85070b11fa12b9dd01abc3f5fff510a8b5477199c80b548ad5f864ced09530e8` |
| `config/functions.tsv` | `914b980d90c56e53668dc27190ba6476e1e9a932` | `47fa40285d96ca8f515d0b718f15ea3c13dcdced48e9f67ce6090adf81e69603` |
| `LICENSE` | `6b521b892340623c3b8d036dfd6dcbd6edd39ecf` | `4f57777cc109646744bda82380007a229bd351019fc4e03c046376352bdc669d` |
