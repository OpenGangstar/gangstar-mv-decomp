# FileManager constructors

The pinned Miami image contains two Thumb entries for `FileManager::FileManager(bool)`. The verified compiler object emits separate C1 and C2 sections from one C++ constructor definition. West Coast Hustle's corresponding ABI names alias one 284-byte body at `0x2d39f5`. The WCH implementation and declarations were consulted at commit `69988911f45f44aa0abe5305ed57be7161e1d984`. [WCH MIT notice](../../src/game/rendering/WCH-LICENSE.txt)

| Miami symbol | Thumb address | Span | Retail SHA-256 |
| --- | --- | ---: | --- |
| `_ZN11FileManagerC1Eb` | `0x281cbd` | 328 bytes | `081798ac598b1a8a31742b35441daebf09ea3754ff3e203d7f7d1ce44c55cc9d` |
| `_ZN11FileManagerC2Eb` | `0x281e65` | 328 bytes | `a5930ba9b18afe5ec04a73f5a8c63494bb5b77f05ecb6f2eb210018b1fbeadd0` |

Both Miami callers allocate a 12-byte FileManager and call C1 with different boolean values. The constructor does not read the boolean. The observed receiver fields are an index pointer at +0 and a resource-state array pointer at +8. The role of the +4 member and the three resource-state tail bytes remains unresolved. The two-pointer filename entries use an 8-byte stride. Each resource state clears its reference count, data, size and loaded flag with a 16-byte stride. The allocation API modeled in the reconstruction uses the observed byte counts and exact line/category tags for three CustomAlloc calls.

The constructor loads `./Res.array`, wraps the allocation in the 1056-byte BufferStream and 16-byte DataStream stack storage, and reads two strings per mapping. It closes both streams, releases the file data and initializes the resource states. The established Stream declarations model the observed Stream vtable address-point restore. The stack protector uses the imported guard at GOT slot `0x676a50` and a direct Thumb BLX into the ARM `__stack_chk_fail` PLT entry at `0x27e850`. These declarations describe only the observed ABI and accessed fields.

The original GCC 4.4.0 compile used the flags in the closed configuration. Its wrapper preserved an object and a stopped receipt after two Cygwin fork failures generated six host diagnostics and an empty stackdump. The driver exited successfully and its Job reached zero active processes. A separate read-only continuation and independent review validated the untouched 2,884-byte compiler object. Both 328-byte definitions contain 19 exact REL entries and 252 fixed bytes that match their respective retail extents. The production source preserves basename and body and changes only the private source's final CRLF to LF.

The ordinary link placed both constructor sections independently at their normal addresses and matched both complete 328-byte bodies. It also proved the sole compiler-owned 76-byte string pool at `0x5b730c`, including three trailing zero bytes, and the 96-byte executable alignment gap between C1 and C2. The closed verifier checks all ELF and loader metadata, ordered libraries, GOT/PLT bytes and relocation identities, seed paths and sole linker-map ownership. It requires the resulting whole-image and normalized map hashes. The string pool, dependencies, alignment and generated context receive zero credit.

| Preserved evidence | SHA-256 |
| --- | --- |
| Original compiler object | `8c262fe60fcb1924bdc28658316fab81eedb54424822b279fc7729d5b07b0253` |
| Original stopped receipt | `09aaaa96539b36ecd0496792979a4a8e7efd24a439eae034741cba2adfd24718` |
| Private source | `c68887f3f4dd7b20b783e3d9d5661b03fd489e6e626fdb28fa2e9f4e8a9ba4c6` |
| Canonical production source | `9dda2fac685638d0f1e01e759616cb4a313a64ecc8bcff811f805757f1ca7a6d` |
| Ordinary linked ELF | `88731d9150e024fd8d48c9d42c72cfcd896ee1c317139736fc4573ac1a86a0c8` |
| Portable normalized linker map | `4a829c6d817cb95d7038925ac6db0f64827808ac12813aa83ddb362d860dc578` |
| Independent actual normal-link review | `67a42d032313687762cdf55ee33aff9e4d98027f61a5248bfd4dc1bafbfcb74c` |
| Production record preservation proof | `8dc52d4bcf02775c6344ca4ac4ee289b51c32738562d99325bd66a9ac5499fe9` |
| Production record report | `94f236341319d643ef40770e9aa040e714f5e6b42dc1dc910de36f2454bd731d` |
| Official Objdiff linked view | `f3ece8fb796045611462ff96d87b4a0136391efa67d6ba5ad349efdd3e126dd0` |
| Official Objdiff retail target | `a588a1a53dabb98b0971e86e8e6d43b5794ffde6564ed65b4c3e0c17766c6be6` |
| Official Objdiff view provenance | `a2c11fe32bc46d34077deb74d4852f591247852a50d18af6dde7b50eb66a6ff0` |
| Official Objdiff linked report | `10176d1a19e11bbeb4051fe3f6b3ac64976530c5109ac02e7475dd3d755fb22d` |
| Official Objdiff diagnostic proof | `6404cccb6b4d3d06a8755faab4cfeabdb210f1e765fc035c4c041ad285ca0475` |
| Official Objdiff terminal receipt | `729832d1751a7e9db62be2d1daecb405288c200bdcbc8486a4d4854465e1ac18` |
| Independent actual Objdiff review | `7f818f7f8c4455697d0b0d21583ecebb75aa414be12bd3e9e66a9af93320452e` |

The retail record succeeded for 170 units and 244 selected verification symbols. The preservation proof confirmed that the production FileManager compiler object and ordinary linked ELF match their retained private counterparts in full.

The raw Objdiff invocation exited 1 on the original compiler object and reported unsupported ARM implicit relocation 25. It emitted no report, so both raw scores are null for each constructor. The official selected linked view scored 100.0% on both sides for both C1 and C2. Each comparison covered all 328 bytes through 142 rows per side, comprising 134 Thumb instructions and eight literal words. The diagnostic used the production-generated view and retail target. The complete normal-address ELF supplied the independent byte and loader proof. Both Objdiff Jobs finished with zero active processes. The diagnostic adds no game or data credit.
