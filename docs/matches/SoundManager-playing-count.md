# SoundManager::getNumberOfPlayingSounds

Miami Thumb `0x36f3e1` (Ghidra `0x37f3e0`) spans 100 bytes and 49
instructions. The selected body has one direct call at +0x38 to
`CSound::GetStatus()`, Thumb `0x36d5dd`, 38 bytes. The primary capture
shows an external entry-point reference and no recovered internal callers.
There are no in-symbol literal loads, outgoing data references, or overlapping
relocations. The adjacent function starts outside the selection.

## Observed behavior

Bit 1 of the flags at receiver +0x230 enables traversal. With it clear,
or with the signed count at +0x254 initially nonpositive, the method
returns zero. The constructor allocates 16 bytes per row and stores the
base at +0x1c. Initialization and `_getReadySound` confirm four adjacent
pointers per row. The method visits rows and channels in ascending order,
reloads the base per channel, and rereads the signed count after each row.
For each non-null pointer, it calls `GetStatus` once and counts any
returned word other than 4.

`GetStatus` queries completion through the Vox emitter at +0x30. When
complete, it writes 4 at CSound +0x60 and may invoke the callback from
+0x78 with argument 4. It reloads status after that call. The neighboring
Play, Pause, Resume, and Stop bodies corroborate writes of 0, 1, 2, and 3
on their observed paths. The reconstruction therefore retains the helper
call and the subsequent field reads. The state names, complete enum and
callback type metadata remain unestablished.

## Source and verification

The [reconstruction](../../src/game/audio/SoundManagerGetNumberOfPlayingSounds.cpp)
adapts the matched 80-byte WCH loop at Thumb `0x352cad` from
`src/game/audio/SoundManager.cpp:264`, WCH commit `69988911f45f44aa0abe5305ed57be7161e1d984`,
Git blob `4e53fc6948ba96c2ab9cd575444a79f3d104002a`. The [WCH MIT notice](../../src/game/rendering/WCH-LICENSE.txt)
applies. The WCH declarations use a triple pointer and const `GetStatus`.
The Miami candidate models the observed flat four-pointer rows and
non-const helper mangling. These are partial per-unit receiver declarations.
The original return-type metadata, complete class declarations, and original
compiler options remain unestablished.

GCC 4.4.0 with the eleven unit options produces 96 exact nonrelocation bytes
and the canonical Thumb relocation at +0x38. The linker uses one typed
absolute Thumb declaration with zero allocated bytes. It places the original
object at the Miami address and reproduces all 100 selected bytes.
Raw objdiff is 99.89796% and linked objdiff is 100% on both sides.
Separate helper and data credit are zero.

| Evidence | SHA-256 |
| --- | --- |
| WCH selected routine | `958b0ae3a459eedef3690141582c43a0bd50b39a5b798f7388c6d495d946e6b3` |
| Candidate source | `b2e4e370a7692b21cf61bf4eb49313ec5a3e7c4022e05eda0c0ff3d1dbe858f6` |
| Original compiler object | `ebc4392a23e44a62457c8692876a0d92de065ab8b3fb80a8a543f45423ab2b2f` |
| Original selected bytes | `1eedbd8037bd08a7da41d8cfb93e7c9b77fe669c1c39c670eec802c47a932918` |
| Typed binding object | `205c0c901fdceffd60a7347b809c4f31757a98d3cf38ab2f786b0eea0064df86` |
| Normal linked ELF | `83ecefdb8a6357297ff2d1aa03960ae4515d3489e29e2475e2c2868dc5f17b92` |
| Full retail and normal selected bytes | `f0c7649e076f901d895751dafd5ad3bc6f5c0847979d9c9bd094a038c60780b8` |
| Independent retail reference | `110caa409106886d00275edd5e7c01a9e38f5594108b7d616e68e789dd51e6e9` |
| Raw objdiff report | `20a5d42e20579945b0a13bee2cc7c0b6bb20f097fba60dd3c0be9f0aa78a977b` |
| Linked objdiff report | `aaa0feb126b4efd5c596f5de94b4db2363df6117d4d9b83579892123c84b2deb` |
| Miami primary core | `1ba5c3755dd587d122b86d60a489649b0727cb279d64ec1a9f858eb524ae0b33` |
| Miami related context | `7fe754ef8472f71ad199350ea08a5affe52c823374494ea77acbe357731d2d3e` |
| Local normal proof | `3d30fc70f72d85415fee8579099dc4d7c18d5cf73bd50020f044ad9a6b428229` |

## Production verification

The full 137-unit retail record and rebuild preserve 136 prior units and
628 prior binary artifacts. The installed retail-free replay uses standard
verification with recorded evidence and reproduces the original object,
typed binding object, and normal ELF byte for byte. It verifies all 100
selected bytes. The accounting adds one matched function and 100 game-code
bytes. The helper, data, and complete units receive zero additional credit.
