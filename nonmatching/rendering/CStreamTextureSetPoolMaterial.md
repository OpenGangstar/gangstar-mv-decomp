# CStreamTexture::setPoolMaterial (nonmatching)

Source: [CStreamTextureSetPoolMaterial.cpp](CStreamTextureSetPoolMaterial.cpp), the whole `tu-cstream-texture`
source with setPoolMaterial added. The unit needs `-fstack-protector` for it; no size or byte difference was
reported for the unit's other functions with that flag.

| Symbol | Address | Size | Result |
| --- | --- | --- | --- |
| `_ZN14CStreamTexture15setPoolMaterialEPN6glitch5video9CMaterialE` | 0x2e04ec | 828 | 828 B, `non_reloc_diff=8` (`tryunit --measure`) |

One difference is left. Two small out-of-line blocks are swapped: retail has the null texture name
(`movs r1, #0; b`) at 0x240 and the `operator delete` of the string at 0x244; this source has them the other
way round. The instructions are the same.

Six attempts:

- Two early forms (816 and 828 B) settled the swap order, the renderer id type (int, narrowed at the lookup)
  and the technique lookup (read the technique before the renderer pointer).
- The name lookup as one helper returning null, or as a conditional expression in the caller, gives the same bytes.
- `empty()` as `size() == 0` changes the register choice (`non_reloc_diff=23`) and does not move the blocks.
- `__builtin_expect` against the `operator delete` branch moves that block to the end of the function
  (`non_reloc_diff=254`) and breaks the destructors.
- Boost's member-pointer safe-bool conversion for every `intrusive_ptr` test puts the null block first, as in
  retail, but changes registers (844 B).

Next step: use the safe-bool conversion only for the texture test inside the name lookup.

## Round 21 diagnosis (r21-d9), no proposal

The block reordering simulator reproduces this form's layout. The delete block (frequency 1148) comes out before the null name (1376),
although it is less frequent, because its predecessor already ends a trace. Retail's order follows if the edge to `operator delete`
has a probability of 29% instead of 39%. That is the call heuristic (29/71) in place of the early return (39/61). The basic_string destructor is the
exact one of other functions in the unit, so its shape cannot be changed for this function alone. No source for the 29% was found. Attempts: 6.

Free recheck 2026-12-25 (not counted): CStreamTextureSetPoolMaterial.cpp in today's tu-cstream-texture: 780/828, 594 differing bytes. The unit is built without `-fstack-protector`, which this form needs.
