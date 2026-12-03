# Vehicle::getCollisionRect research

The Miami Thumb entry `0x347f25` has 692 bytes with SHA-256 `cf945b512aadd0a3c320755ded41ad52c8000dc591c30dce4cef24fd4a3d7a2d`. Live Ghidra memory agrees byte for byte with the pinned Miami ELF and retained listing. The graph covers 516 bytes, 226 instruction starts and 32 direct calls. The retained listing covers 296 instructions across 684 bytes and 46 direct calls. The final eight bytes contain binary32 100.0 and 3.0. The target depends on three real Thumb LevelObject methods and three ARM float PLT entries.

## Source and ABI evidence

Miami callers pass the Vehicle receiver in r0, caller-owned storage for four 12-byte corner vectors in r1, and the float margin in r2. The selected function’s callers consume the corner storage and discard r0. The LevelObject direction getters return their 12-byte vectors through hidden result pointers in r0 with the original receiver in r1. Their scene-node matrix access uses a reference return. These observations support the source’s narrow declarations and leave complete class layouts and cross-unit ODR compatibility unresolved.

The observed Box2D prefixes place the body pointer at Vehicle+592, translation at body+4/+8, and rotation words at body+12/+16/+20/+24. The shape list begins at body+100, with the next pointer at shape+8 and polygon XY vertex pairs at +88, stride 8. Miami snapshots the six transform words before traversing the list. Each shape overwrites the same four scratch points, which the enabled path assumes were initialized by a valid nonempty list. The retained source preserves the ordered scale, margin and corner sign operations.

WCH commit `69988911f45f44aa0abe5305ed57be7161e1d984` supplies the matched 752-byte Thumb function at `0x30ae3d`, with selected SHA-256 `4e9155cc2ef322c961684a0f6f8099ad454aee79daadec0fa3f31238bb2c4965`, in Vehicle.cpp:2027 and Vehicle.h:81. Its signature encodes `irr` where Miami encodes `glitch`. The source and Physics.h provide a lead for the guard, shape traversal, transform, and directional corner expansion. Miami snapshots transform words directly and has no observed angle access. The WCH source includes dead reads and an overwritten angle assignment. The full Miami ELF SHA-256 is `ad52892fa12bcf00574e1d0f51df7642802ca648c2bdc2f79372f9aa478c5b21`. The pinned WCH ELF SHA-256 is `b322b642d365a34c48e140234b7ef4efd965d1e81acd2b95d9034e2f4386ea8a`. WCH provenance comes from these Git objects and the ELF.

- `src/game/vehicles/Vehicle.cpp` uses Git blob `c917e890f322ae165c97c99deaf36d3f91abcb63` and SHA-256 `cc9b130453f74c3d92b179ae97b345fb0d8460dc8de2c0c819435766d8aa5431`.
- `src/game/vehicles/Vehicle.h` uses Git blob `7ca84a122126f4f4d1b596b782f0b893dbbbc2a4` and SHA-256 `150c446840f2fcc405624271ae3585f5cd9c483288a8f06e7594dfb45b3113d2`.
- `src/game/core/Physics.h` uses Git blob `61f13b770dab02c1100bd5e42ff280f171c9651a` and SHA-256 `dab9ad53a1292d554ddb1f662186542c08e07ceeaacec03ccf39f482dbdfee4a`.
- `src/game/world/LevelObject.h` uses Git blob `344941d004589397e372c72be1ac4575f67bde6a` and SHA-256 `98c4a53d9d9ab19ca5331d68b890fac201fa09fa266f069868e44307e12d0e39`.
- `config/matches/vehicle-cleanup.json` uses Git blob `268a679cd9b6a0b1ab3787701d199f05da906a01` and SHA-256 `e41644aa4580e75bd11266260dc41f1b9881f5b33c42e753725f7be1b5c073c0`.
- `config/functions.tsv` uses Git blob `914b980d90c56e53668dc27190ba6476e1e9a932` and SHA-256 `47fa40285d96ca8f515d0b718f15ea3c13dcdced48e9f67ce6090adf81e69603`.
- `src/game/core/Vector3.h` uses Git blob `33a2b60aa12c076dec493c5a675028c3660344c7` and SHA-256 `e193f8b2b2a0b0901c6b9fedb63356cd375d7e94aa38427cdbb379fc12836973`.
- `LICENSE` uses Git blob `6b521b892340623c3b8d036dfd6dcbd6edd39ecf` and SHA-256 `4f57777cc109646744bda82380007a229bd351019fc4e03c046376352bdc669d`.

## Bounded compiler pass

All five original objects retain the same 46 call identities and counts. The table counts exact offset and identity pairs against the retail listing. The raw scores apply to the selected original object and its independently verified retail reference, with the same score on both objdiff sides.

| Candidate | Selected bytes | Exact call sites | Raw objdiff | Compiler stderr bytes |
| --- | ---: | ---: | ---: | ---: |
| 1 | 708 | 3 of 46 | Unmeasured | 605 |
| 2 | 672 | 6 of 46 | Unmeasured | 0 |
| 3 | 676 | 2 of 46 | Unmeasured | 0 |
| 4 | 692 | 23 of 46 | 60.550335 | 601 |
| 5 | 704 | 25 of 46 | 54.744965 | 0 |

Candidates 1–3 used GCC 4.4.0 with `-O2 -march=armv5te -mthumb -fPIC -ffunction-sections -fdata-sections -fno-exceptions -fno-unwind-tables -fno-asynchronous-unwind-tables -mtune=xscale -fno-strict-aliasing`. Candidate 1 has a cold address-setup block and a 708-byte extent. Candidate 2 hoists scratch bounds and uses a 92-byte frame. Candidate 3 restores a 100-byte frame with paired point values, and GCC merges the source and scratch cursors into one byte index. The first attempt at candidate 3 hit terminal Cygwin vfork before object emission. An unchanged-source, unchanged-option retry produced the measured object. The six top-level invocations produced five compiler objects.

Candidate 4 adds unit-only `-fno-ivopts` and restores independent loop cursors. Candidate 5 also adds `-fno-tree-loop-ivcanon` and restores a scratch-end comparison. Their original bytes still differ in stack-slot assignments, setup and spill order, and call placement. Candidate 4 shares the retail extent and mapping but differs at 471 compared non-relocated byte offsets. Candidate 5 places both direction getter calls at the retail offsets and leaves a 12-byte extent increase. Candidate 4 is the best among the two measured raw comparisons. The flags are diagnostic and the shipping flags remain unestablished.

| Candidate | Original ELF SHA-256 | Selected symbol SHA-256 |
| --- | --- | --- |
| 1 | `1731291626548a3696e286113243c089080b1c132948167bdff0740c5746a6e6` | `fa81f97018f2cd79e3be9e4c33cf239041a9831db3194452596d56a7ced42481` |
| 2 | `35106c86eb4521302005af4b368028b0c2952bdf8da775ea9ca0a18353f93dd8` | `24c00cbe5c83461698a408e4c7d192268e10303c6b53225162920922e36058ac` |
| 3 | `a275a2f577b8c4e22c298bfcd6486b533c8a966ef75d0215545433f8818eab82` | `5a251b918213e9a568153024b24645d1ade928d0c9b7118bcc677d59ed773c38` |
| 4 | `266a3e282e5c30787661679329a45458bfefdca4193940876504cb96352f177a` | `81ac1ad2d6e7703d5fb93163b92763a5523f8b8a0cd831b75a957d5253ea3a81` |
| 5 | `55b19c5d525632ab865f3dabb53bcfbbdbf55ba301c2f1bfa26e8596164cda3e` | `10868330076df85dd7053d1cd36d776ac2212fb338291f8b3c306f4166af9eb6` |

| Source version first used by candidate | LF source SHA-256 |
| --- | --- |
| 1 | `ae00a9c7d44695fba81fd3d298f75d0720cde98a4bf7023b1226487dbd4b648a` |
| 2 | `4433adc6c2580e520e2ef34b3130dc0c5b5373d1a95e8b34bc80658c61a58fa9` |
| 3 | `e7e94f4f91fab3c0801508b7d310dd5fdd4787a302d550af45eddab5a319a6f2` |

Candidates 3–5 used byte-identical LF source. The archived C++ uses Git blob `485dc85042a8e28a79d79d93f1c9e4fca43cfe78`. The final raw diagnostic ran four GNU reference-only commands and two objdiff comparisons. All six exited zero with empty streams. The reference has SHA-256 `3d28eff8bdfb84d6a8d8b6e063ffbbe910af9445e4f0823949bc0bd38466305b`, all 692 retail bytes, Thumb mapping at +0, data mapping at +684, and no relocations. The fourth raw objdiff report SHA-256 is `38e33db61ede64fff4eaf2de8ad3b98af3c80bddc1cdab625dec336861b65993`. The fifth raw objdiff report SHA-256 is `951bea32671983935ee09d810a6a628db1e351d50a7b3194dee52e3b46543c38`.

The bounded pass ended with an unresolved source candidate. The archive has zero function, code, data, helper and complete-unit credit. It adds no active verification unit.

The archived C++ intentionally retains its single blank line at EOF so its
bytes remain identical to the compiled input. This is a narrow whitespace
exception for the research artifact, rather than a source normalization claim.
