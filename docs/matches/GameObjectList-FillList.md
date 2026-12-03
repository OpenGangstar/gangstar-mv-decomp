# GameObjectList::FillList local match

The Miami Thumb symbol `_ZNK14GameObjectList8FillListERK18IterationConditioniPP11LevelObjectRib` occupies 100 bytes at `0x29d5a1`. Primary Ghidra and the pinned ELF agree on all 100 bytes and 48 instruction starts at loaded address `0x2ad5a0`. The preceding halfword and the next function start lie outside the selected extent. Ghidra records one external entry-point reference and no direct callers. No selected instruction uses a global, literal pool, or indirect call.

The receiver, condition reference, signed capacity, and output pointer array enter in r0 through r3. The stack carries the count reference and boolean flag. The function clears count, calls GetFirst, and iterates with GetNext. It returns zero when an object remains and count equals capacity. It writes the object only when the output array pointer is present, then increments count. A null object ends traversal and returns one.

Both iterator calls receive the same local context address without a preceding store. Each helper reads a nonnull context word before calling the condition's first vtable slot. The reconstruction preserves that observed interaction. The historical context value, complete class declarations, and original return-type metadata remain unestablished. The selected body uses no receiver fields.

| Offset | Direct Thumb target | Retail entry and extent |
| --- | --- | --- |
| `+0x24` | `GameObjectList::GetFirst(IterationCondition const&, bool, int*) const` | `0x29d561`, 62 bytes |
| `+0x44` | `GameObjectList::GetNext(IterationCondition const&, LevelObject const*, bool, int*) const` | `0x29d531`, 46 bytes |

## Original and normal verification

One pinned GCC 4.4.0 invocation returned zero with empty streams. Its untouched object has 92 exact nonrelocation bytes and two validated canonical Thumb call relocations at the offsets above. GNU assembly created two typed absolute Thumb bindings with zero allocated bytes. GNU ld placed the original object at `0x29d5a0` with Thumb entry `0x29d5a1`. The normal link and the independent retail reference contain the same full 100 bytes and neither has relocations. Five GNU commands and both actual objdiff runs exited zero with empty streams. Objdiff scored **99.791664% raw** and **100.0% linked** on both sides.

| Artifact | SHA-256 |
| --- | --- |
| C1 source | `1c1117187835f24da0fbfe2ef755e7541259bbe3cbbdbc0415523d7085e4e1f0` |
| Original GCC ELF | `54fcd7ac52e5406966bd3e04775e63d60c6eb8dc707b4e7e5b8e29575eeab817` |
| Original selected bytes | `2d38122c26fa63e90e47b74de66615f93224a800b0d852e5032d8e523869f39a` |
| Normal linked ELF | `80789e92bd0e038ff38c26c680fed180075363f0f9201b185e68e14536738c5f` |
| Linked selected and retail bytes | `4d6e0c79b74c0a7fe3f422138d33bd7c7dabdb7d609eca9e1a51a5957f0ab132` |
| Independent retail reference | `d69cd11b6a2562de6abe87fe41fd1f8795d1e422674f4d495d820634c04d11b3` |
| Zero-storage dependency bindings | `df537fc51a6c22b7edecff2f4a207c2ac89e11bcd0ad0543f60da23cc9e45a59` |
| Raw objdiff report | `e477b3af454c88d51f418ecefee7e360231e6ace46aaad6f398c849bb50d542c` |
| Linked objdiff report | `1f38b3f5a5d31980aca627b660f931468e20977dff72b2a3c42a5b3fe1a1128b` |

```sh
arm-eabi-gcc -O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing -c src/game/world/GameObjectListFillList.cpp -o build/game-object-list-fill-list.o
```

These are reproducible per-unit options. The historical shipping flags remain unestablished. The coordinator's full retail record, rebuild, and installed retail-free replay determine integration credit. Only the 100 selected bytes qualify. Both linked dependencies carry zero separate code or data credit.

## WCH Git provenance

The pinned WCH match at Thumb `0x314d4d` spans 106 bytes with SHA-256 `9bd89cddcaf16a91a9816f188a588f30071f253a288f5231daea689ba5c5808d`. The implementation and declarations come from `src/game/world/GameObjectList.cpp:141` and `src/game/world/GameObjectList.h` at `69988911f45f44aa0abe5305ed57be7161e1d984`. The repository retains the WCH MIT notice in `src/game/rendering/WCH-LICENSE.txt`.

| WCH path | Git blob | SHA-256 |
| --- | --- | --- |
| `src/game/world/GameObjectList.cpp` | `1eabfc61f84429075338766edd5de723e11d24a7` | `c2b37f603012983e9cf21182e57b4d75ac7f604eb9b226671176e655e0aab7b3` |
| `src/game/world/GameObjectList.h` | `3635890d8ae72801b2032b2882d7ff623f69dd5a` | `983f92ef73fa5348e33925b3423ce473ffae86a15f3a3814ab9aa59943146238` |
| `config/functions.tsv` | `914b980d90c56e53668dc27190ba6476e1e9a932` | `47fa40285d96ca8f515d0b718f15ea3c13dcdced48e9f67ce6090adf81e69603` |
| `LICENSE` | `6b521b892340623c3b8d036dfd6dcbd6edd39ecf` | `4f57777cc109646744bda82380007a229bd351019fc4e03c046376352bdc669d` |


## Production gates

The full retail record and rebuild both passed with 135 configured units.
Each phase completed 924 successful instrumented commands and preserved
all 134 prior units, all 233 prior database rows and all 618 prior production
binary containers. The record retained three unchanged Cygwin retries
(927 attempts); the rebuild retained one (925 attempts). Their reports are
byte-identical, SHA-256
`447c8b6f47bde774b7a0a0b6d140530ef8c9b6214d8b936fe6d6962b2b0b1cbe`.
The installed retail-free replay used the standard verifier with no retail
input and reproduced the original, binding and linked ELF hashes in four
successful commands. Only this function's 100 bytes receive new code credit.
Game coverage is 196 functions and 20,146 code bytes; data remains 256 bytes.
The separate inactive SceneNodeManager archive receives zero credit.
Clean-clone and CI publication checks remain required before integration.


The verified findings were appended to the Ghidra entry comment through MCP.
Live readback preserved all 100 bytes, 48 instructions, prototype, calls and
cross-references. Only the entry EOL comment changed. Persistence across a
Ghidra restart remains unverified.
