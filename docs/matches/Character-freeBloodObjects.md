# Character::freeBloodObjects

Miami's static cleanup method at Thumb `0x310055` occupies 88 bytes. Fresh Ghidra reads agree with the complete pinned retail extent at `[0x310054, 0x3100ac)`, SHA-256 `db5adef48563805aa1695a369d363d9b992fbd0f04238b5b4d469d0daca44757`. Its owned alignment halfword at +66 precedes five literal words at +68.

When the byte blood flag is enabled, the method first asks the scene-node manager to drop the puddle pool with a null node. The manager's null-node early return leaves that pool untouched. The method gets the singleton independently for the splash call, which passes the shared splash pointer and its pool ID. It ignores both return values and resets the IDs to −1 and the splash pointer to null. The disabled path returns without making calls or stores. The Miami selector uses `glitch::scene::ISceneNode*`. The WCH selector uses `const irr::scene::ISceneNode*`.

The source follows the matched WCH method in `src/game/characters/Character.cpp:445` at `69988911f45f44aa0abe5305ed57be7161e1d984`. The complete 88-byte WCH span at Thumb `0x2f185d` matches the retained WCH linked artifact and hashes to `8bf9fddf1aad74c06ec8fab120fb81834d29063b06ce2ddf4bc87ae7120d3354`. Its Character declaration supplies the four static types, with the Miami node namespace verified independently. The isolated Miami declaration has no receiver or instance layout dependencies. Existing Character and SceneNodeManager declarations are partial views for individual verification units and have no combined class ABI or ODR verification. [Reference MIT notice](../../src/game/rendering/WCH-LICENSE.txt)

## Original object and private link

The single private GCC 4.4.0 compile exited 0 with empty streams and verified Windows Job quiescence. Its original 1,508-byte object hashes to `1220c48fbd799fdcc7e4f9fe3a2506f379df08d818d649ed9d993a11522bb9c5`. All 52 bytes outside the nine relocation roles match retail.

| Offsets | Original relocation | Target and implicit addend |
| --- | --- | --- |
| +16, +32 | THM_CALL | SceneNodeManager::getInstance, −4 |
| +28, +48 | THM_CALL | SceneNodeManager::drop, −4 |
| +68 | BASE_PREL | _GLOBAL_OFFSET_TABLE_, 58 |
| +72, +76, +80, +84 | GOT_BREL | Blood flag, puddle pool, splash pool, splash node, each 0 |

The original native link made two clean metadata assemblies and one ordinary GNU shared link with empty streams. Its validator stopped at a dotted key lookup for the otherwise generated GOT and PLT. A separate read-only continuation reproduced that exact error and corrected the lookup against the original unchanged ELF and map. The original stopped terminal remains preserved. The continuation independently verified all 88 bytes at the retail address, the sole original-object map contribution, nine relocation resolutions, and all loader and storage gates.

| Evidence | SHA-256 |
| --- | --- |
| Original native stopped receipt | `500ab00a00e71c8db8696c07ca97c1fbec523fc479e7d3957d13c6712f20a630` |
| Unchanged linked ELF | `e06f8407a8c49d6c2b15f92ffe136b7f3d976be1e39ec66f266b32158662ad80` |
| Complete read-only continuation proof | `824ffb83648cbe601cda92c129ce1e3e7af794f661291a0e73ed129900d39c72` |
| Independent continuation review | `6bea21bca230efbf86b4d6d3b98e667d4d522b0eeb3c94de12d7ed0f93f0a388` |

Each of the four GOT slots is an original anonymous `R_ARM_RELATIVE`. The byte flag and two pool IDs originate in file-backed writable `.data`. Their initial bytes are `01`, `ffffffff` and `ffffffff`. The splash pointer originates in a writable `.bss` zero-fill range and has no stored bytes. The isolated link uses four typed absolute bindings with no duplicate storage. It proves the entire 14,000-byte GOT, 3,656-byte PLT, 3,497 loader relocations, 3,194 named GOT joins, 310 imports, 303 seed veneer paths and five file-backed PT_LOAD groups. Helper bodies, globals, metadata, and seeds earn zero credit.

Raw Objdiff 3.8.1 exited 1 on the actual implicit relocation type 25 and produced no report or score. The two linked byte-preserving views scored 100% on both sides for this function. The linked JSON hashes to `6d4aff65b27bba8cd1781c654b1dfb4b6ef9c6d8067a15592717c89137f668e2`. The independent diagnostic review hashes to `a760ba26c4ed3614915cc0eec06456cd95d6eeb8379c6c40737acc040afb77a2`. The independent original-address link supplies the byte match proof.

## Production profile

The versioned profile fixes one source, one Thumb span, the two direct helper bindings, and four global descriptors. It reconstructs ordered metadata from the existing GOT anchor with exact exclusions and the two displaced AnimObject declarations restored. It checks the production compiler's entire original object hash. The 1,081-byte canonical source has SHA-256 `a94b75aa0c2351fbb0a051385b8803e162cc5179ab0dce011894348ba8a8ae7c`. The 1,082-byte private compiler source has SHA-256 `89f0f500bd063b6251daa921dc15bf17bc25f5c74e3f6d1b36e6084a82982455`. The files differ only in the final CRLF, normalized to LF by the repository.

The full 155-unit retail record and rebuild passed. Installed retail-free replay also passed with retail-file opens forbidden. The entire 1,508-byte object and normal linked ELF remain byte-identical to the private artifacts above. The function adds 88 character code bytes. All global and helper bindings remain outside the selected extent, with zero additional data, dependency, or complete-unit credit.

The [cohort checkpoint](../MATCHES.md#callback-and-cleanup-production-checkpoint) records the report, unchanged predecessor matches and remaining publication gates. The closed loader check pins all seven program headers and the complete file-backed contents of all five LOAD segments, including gaps and padding.
