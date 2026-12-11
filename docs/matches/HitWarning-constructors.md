# HitWarning constructors

| Miami entry | Thumb address | Retail bytes | Retail SHA-256 |
| --- | --- | ---: | --- |
| `_ZN10HitWarningC1EP7ASpritei` | `0x2ba719` | 72 | `526e1e8175c291fb67b83ed5a401181769c17082af857ae8bb6cb1ab82249b8f` |
| `_ZN10HitWarningC2EP7ASpritei` | `0x2ba761` | 72 | `26484b9e98793ec21b84f6f2547372357a766ff1c75ceeed186345843205ec3f` |

Both Miami entries call `HudElement::HudElement(ASprite*, int, bool)` C2 at `0x2ba7ad` with the final argument set to `true`. Both entries set `r3` to 1 at offset +2 (`0x2301`). The bodies assign three vptrs, clear four timer words at offsets 88–100 and store four consecutive frame indices at offsets 104–116. The allocator in `CHudManager::load` supplies 120 bytes for the C1 path, and its nearby plain `HudElement` allocation establishes the observed 88-byte base extent. The primary Ghidra audit uses the pinned Miami ELF and image bias `0x10000`.

The source adapts the WCH unit from commit `69988911f45f44aa0abe5305ed57be7161e1d984`. Both WCH constructor names resolve to the same retained 72-byte Thumb body and that body calls the WCH base C1. Miami emits two separate entries. The base storage and some interface types remain provisional. The constructor translation unit uses a partial class declaration for an isolated body proof. Complete class ownership across the separate HUD and HitWarning units remains unverified. The complete upstream MIT notice is stored beside the constructor source in `src/game/hud/WCH-LICENSE.txt`.

GCC produced two distinct selected sections, each with 60 fixed bytes and three REL records for the base call, GOT origin and vtable GOT slot. The stock GNU link at the original addresses reproduced all 144 selected bytes. Both named map contributions come solely from the untouched compiler object. The dedicated checker verifies all GOT/PLT bytes, 3,497 relocation roles, the seven ordered DSO identities, both seed paths, all LOAD bytes, and the exact dynamic table including the zero tail. The vtable is an absolute context anchor at `0x643460`. Retail resolves GOT slot `0x675e20` through `R_ARM_RELATIVE` and the three vptr address points are `+8`, `+84`, and `+112`. All vtable storage and helper code remain context with zero credit.

| Preserved artifact | Basename | SHA-256 |
| --- | --- | --- |
| Production compiler object | `hit-warning-constructors.o` | `44c62345356a3b126794fa778ea60484ce95ffa5fba582feb370d23467c51aac` |
| Production ordinary linked ELF | `hit-warning-constructors.elf` | `380c38573d45165acdd6870ebe4a51175fb481224503a874af2d15688d6d1d43` |
| Retained private normal-link map | `context.map` | `5048a21c95e388853ef4b39e6d0e7c2db6eaf574fcabea66753720420a5c7fd8` |
| Private normal-link proof | `normal-link-proof.json` | `5848e5ce837646b1838823128b47fbdaada204d11d491c0312c5629da36e6b87` |
| Independent actual normal-link audit | `actual-normal-link-v2-review.json` | `222c9c5f59d80ad524c67ee6e235068197b08eacd50d8cf1bee571bb5dd05f47` |
| Corrected Ghidra comment readbacks | `confirmed-ghidra-comments-v2.json` | `79c2c29890b4205d7fa77ec56b347b72799a5f1530927738042d34b4201208fb` |
| Successful production record terminal | `terminal.json` | `5fb6893d4a0e6f6e35b78da74a9524d686dd4514263d1db7faabcc0b8c3d2035` |
| Production record evidence | `android-arm-evidence.json` | `a0d4de9b97a7c06f534b08e2277e23a1bda50741789afe7f4b94a33503beb512` |
| Independent production preservation audit | `independent-string-hud-persistence-record-v8-v2-review.json` | `08abff2639253eae953271843ffc7649fa83d31ec8c297877b77a33f20c919ea` |
| Official stock Objdiff target | `hit-warning-constructors.o` | `54e9102f2a1a1141da790ff9d8390cb676ea224115672b21cb6f421554f06e74` |
| Official linked Objdiff view | `hit-warning-constructors.objdiff.elf` | `bcf658d521444fdc378ac76800774eaf2666ddf0c461f32510d66fd5ad7001de` |
| Linked Objdiff report | `objdiff-linked.json` | `7e7ecd434891a02e37434a64df180df9dfff3ba5c7630cb7545dccd3bccfc251` |
| Raw Objdiff stderr | `raw.stderr` | `bcd3297e83c462f4f16b22e9ad3e40ce9582f85f54ffdd7415b8a6e8eb70aeaf` |
| Objdiff terminal | `terminal.json` | `908b0eb072e0a4c72049a7fdeac32de30ab144895bd8b530051cf1ae84296d80` |
| Independent cohort Objdiff review | `independent-diagnostics-review.json` | `3db4e67bd5d5be575275ff83bd099ab7b2418733a7b4caf394bfcced95c3c845` |

The independent normal-link audit verified both map contributions, imported symbols, all seven program headers, and the ordered dynamic table with 21 active rows followed by five zero rows. It rejected seven in-memory mutations of the linked ELF. The successful V8 retail record covered 173 units and 250 selected verification symbols, preserved all 170 predecessor specifications and evidence entries, and added six spans totaling 448 code bytes across the cohort. The production HitWarning object and full linked ELF reproduced their retained private counterparts byte for byte.

Raw Objdiff exited 1 on unsupported implicit ARM relocation type 25 (`R_ARM_BASE_PREL`) and produced no JSON report. Both raw scores are null for each constructor. The official selected linked view scored 100.0% on each side for both C1 and C2, with 72 bytes and 33 rows per side for each constructor. The unmodified ordinary ELF remains the basis of the complete original-address proof. Both Objdiff Jobs reached zero active processes. The cohort counts only the 144 selected HitWarning code bytes from the ordinary link. The GOT, PLT, vtable, helper, generated context, and Objdiff results contribute zero additional code, data, or complete-unit credit.

The closed `miami_hit_warning_ctors_v1` profile in `config/android-arm-hit-warning-constructors-context.json` verifies the `hit-warning-constructors` unit. With the pinned retail ELF and toolchain, regenerate the configured reference object and the linked view from the repository root.

```sh
python -m tools --baselib /path/to/libGangster2.so record
objdiff-cli diff -p . -u hit-warning-constructors -o objdiff-linked.json
```

The full regression suite passed all 756 tests with zero skips. The canonical 173-unit retail rebuild passed, preserving the recorded evidence and producing report SHA-256 `464013c2f6d04c00ce982f1454667eecf9b0f47ddc4fec4ff135dd6e08d08e99`. Its independent review is `3d8e0b660d74571dae4110a124981617fd8d7770f291b772b0cd1b9fddfe3680`.

The installed replay passed with `retail=None`, reproducing all three cohort compiler objects and ordinary linked images byte-for-byte. Its terminal receipt is `f739c219ea1cbf5548b16c941d763db88e2d1da4344f1ecbbb765fec31f65ee1` and its independent review is `95aee12148b240e40f35a3d4a704c8ecfab6e41fe317dddf4be66b8f8a5c1eab`. The guard covers Python opens and recognized explicit native path operands, without an operating-system filesystem sandbox claim. Independent clean clone and exact-commit CI still gate publication.
