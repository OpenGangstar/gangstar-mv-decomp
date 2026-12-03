# RenderFX::CollectCharacters research

The Miami game function `RenderFX::CollectCharacters(gameswf::character*, char const*, int)` is Thumb `0x3b13a9`, loaded at `0x3c13a8`. The pinned ELF and fresh live Ghidra memory agree on all 236 bytes and all 114 instruction starts. The selected SHA-256 is `3e402f339c239d62b82cd894e8a22ef78c424ee0d4c8f61d1b581f4e11fb26d5`. The function contains Thumb instructions throughout, with no selected literals, GOT setup or dynamic relocations.

The two direct calls to `strstr` use the ARM PLT entry at `0x27f00c`. The selected Thumb reserve call targets `gameswf::array<gameswf::character*>::reserve(int)` at `0x377b9d`. The call at `0x3b143e` recurses to the same Thumb entry. The two register calls at `0x3b13ce` and `0x3b141e` use `is(2)` through primary slot +8. The concrete character and sprite primary address points both use vtable +8 with zero offset-to-top, and live relocated slot words agree with the actual type methods. The direct callers are the function itself and `RenderFX::FindCharacters`.

The receiver's output array starts at +4. Its elements, signed size and signed capacity are the words at receiver +4/+8/+12, corroborated by the constructor and FindCharacters. A reserve call uses the new size plus half that size, then the function reloads the array's size for the element store and writes the original new size. A character holds the signed name tag at +68, inline text at +69, heap encoded length at +72 and heap text pointer at +80. The storage includes the terminator. The sprite constructor and destructor corroborate the child array at +184, signed count +188 and separate enabled byte +250. Character visibility is a distinct byte at +171.

With flag bit 0 set, the function samples that raw visibility byte before the first type test. Flag bit 1 additionally requires an enabled sprite. Rejected visibility prevents both append and traversal. The optional substring match and the nonempty-name check under bit 2 only filter the append. After either an append or a name rejection, the second type test controls an ascending traversal with a fresh child-array/count read and a genuine recursive member call. These declarations model only the consumed fields and type-test signature. Complete original class layouts and the original source spelling remain unresolved.

The pinned WCH function has the same mangling at Thumb `0x3ed1bd` and 240 bytes, SHA-256 `bfe1ebbb270da06bf252a0242d84c40139a4f7d41a1ca67b8dd2bdf3bab2034c`. Its matched source in menufx.cpp:1721 supplies the collection algorithm. The related `RetailSwfString.h` accessor corroborates subtracting the terminator before the zero-length test. Miami's observed offsets and call/control flow are independently established. The WCH byte match and the local historical WCH objects make no claim of an exact Miami source or normalized fingerprint match.

## Four candidate results

All four GCC 4.4.0 processes exited zero with empty stdout and stderr, using the same eleven default flags. Each original has one selected Thumb code allocation and four canonical call relocations, including the same-entry defined recursive target. Candidates 1, 3 and 4 have two exterior `c046` padding bytes, excluded from their selected symbol. Candidate 2 has no exterior padding.

| Candidate | Selected bytes | Raw objdiff, both sides | Change |
| --- | ---: | ---: | --- |
| 1 | 242 | 55.18421% | WCH-derived ordinary traversal and append, using a boolean temporary for visibility. |
| 2 | 232 | 59.675438% | Preserved the raw visibility byte through the type dispatch and zero test. |
| 3 | 226 | 2.745614% | Used the logical name length accessor, restoring signed inline byte load and subtract-one on the local and heap paths. |
| 4 | 230 | 67.46491% | Made the empty-name failure edge to child traversal explicit. GCC placed child traversal on the fallthrough and append out of line. |


Three GNU commands produced and separately verified the complete 236-byte reference at every stage. Each whole reference ELF has zero relocation sections and records. The final reference has one Thumb mapping at +0 and SHA-256 `74c76d140f9b2afaa271d0bc820152223bb3e066b3591fcb25ab05f6a2d2e18f`. Four independently invoked objdiff comparisons used the pristine originals. All seven diagnostic commands exited zero and all 14 streams were empty.

Candidate 3's **2.745614%** is the authentic tool result. Its report still identifies the correct 236-byte reference and 226-byte original, both with complete instruction extents and verified Thumb mappings. That report's sequence alignment has 54 delete rows and 49 insert rows, alongside 18 unmarked rows. It is a raw alignment score. The logical length instructions independently agree on signed load and subtract-one behavior. No rerun or reinterpretation changed the score.

Candidate 4 is the highest measured raw score, **67.46491%** on both sides. The exact LF source is archived in `nonmatching/rendering/RenderFXCollectCharacters.cpp`. The three earlier source paths, all four original objects and all receipts remain preserved locally.

The strict default API used by these original diagnostics, without the later explicit self-call option, rejected the relocations to the defined recursive target. A separate default-link-path prototype subsequently accepted the original-object roles for all four pristine candidates, including each exact same-selected Thumb target. No candidate was linked or shown to match all 236 retail bytes. This research archive remains inactive with zero game, data, dependency and completion credit.

| Candidate | LF source SHA-256 | Original ELF SHA-256 | Raw report SHA-256 |
| --- | --- | --- | --- |
| 1 | `efb294c215f0c1e9331cc20e5b708153b69d01931ac864169aa4578c77cf7182` | `86bbba779463402a8ff107d35ac1facdf3ac7652152eee9f888308b956c6a022` | `d014b3190777efec8674a7aef1554863a5cade31edc8b96b8ea3681ec6b837db` |
| 2 | `c923937bc4529e9e70d43283a397ec81b90c1ac9fe868dfd6832c6c3e198c1c1` | `dc3e3da9d32dd08ecf5807be0bc5e43f54be527e4695a6f5f95a8600bc8b4446` | `6231257a2d665440d090f04a50320e573747e74de8d6bba1a2a3d8f71cfac9af` |
| 3 | `535a33ac0ec21dcb08370ec4928e86a4da53af8e0b7e5109382055c91e6582ac` | `82d21dcee35ead540b9d153607f527aa1a434c68b9c0ad711be91c732a758bdc` | `a0bad1d3f27aa656cc8dda509740df26662184c0cb661188e807359d3c6a24b1` |
| 4 | `462023859bb2088f6b7b78feb7c166b39897d9a262aab9a9f41217dee29a864a` | `4bc79220cd2911763b550b96f5ce5ef3678ba0f782f6287a1f335c4ab858d173` | `0e83198a8d2fb0af7f82efec0b9e69b4ee92c2b74f55e65765eb513bf4b46eae` |

## WCH Git provenance

All entries use commit `69988911f45f44aa0abe5305ed57be7161e1d984`.

| Relative path | Git blob | SHA-256 |
| --- | --- | --- |
| `config/functions.tsv` | `914b980d90c56e53668dc27190ba6476e1e9a932` | `47fa40285d96ca8f515d0b718f15ea3c13dcdced48e9f67ce6090adf81e69603` |
| `config/matches/renderfx-animation.json` | `0b221087763b7a581ab2cf2c8cf84a11b0d3064e` | `b9068dc67335e0299550ef5fa01fa15b2e359dea36fbb32e4fc6e34a38b5ffde` |
| `src/game/rendering/menufx.cpp` | `d325dd177a4493333c4cd7456ff1dc316652ac80` | `c88f444a5feacfcf61b15ef0c6ed57b5f8572a39e1d686b1945b5df5ae6a8a4f` |
| `src/game/rendering/RenderFX.h` | `c42af178c0bed5eb05f1aa6d70487c07d062098b` | `95ba719b6a69f0e381f4f036f3b70ac1ba1c6be1cd48a6f701f11a49b2dc41ba` |
| `src/game/rendering/RetailSwfString.h` | `72884dcd37df17de55ad5636202526c65571ea83` | `003bd636878a30d4751a61d794d9dd17368da6812c1350c49f5e893d64e2240d` |

Verified ABI and bounded-probe findings were appended to the live Miami
Ghidra entry comment. Readback preserved the full selected bytes, prototype,
calls, references and other modeled instruction comments. The edit receipt
has SHA-256 `12c5ea9c0742d769634e244c293de4ca17b506bc31c291c39837a845f038a660`.
This verifies the running session only; persistence across restart remains
unverified.
