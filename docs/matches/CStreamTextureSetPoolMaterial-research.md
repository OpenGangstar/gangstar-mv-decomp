# CStreamTexture::setPoolMaterial (0x2e04ec, 828 B)

## Update 2026-12-25: matched (r29-w5, attempts 7 to 9)

`CStreamTexture::setPoolMaterial` (0x2e04ec, 828 bytes) is in `src/game/rendering/CStreamTexture.cpp`, unit `tu-cstream-texture`, and the
whole unit is EXACT. The unit now has `-fstack-protector`, because the retail function reads `__stack_chk_guard`; the other selected
functions keep their bytes.

The two swapped blocks came from where the string destructor gets its branch probabilities. The null name block comes first only if the
`operator delete` block is less frequent than it (1376) while the `_M_deallocate` block stays above the threshold of the second round. That needs a
destructor that is inlined late and has probabilities of its own (89.9% and 78.3%), with a node deallocation that is also inlined late
(39%). In STLport the node deallocation (`n > 128`) is a plain function of `__node_alloc`, used by the string and by every vector. The
unit's second user is the destructor of `std::vector<CStreamTexture*>` (0x2e03e4, 36 bytes, WEAK), which retail keeps in this unit.

- Attempt 7: `name` and `names` as `std::string`, with the deallocation as a template with one user. It is inlined early into the
  destructor, so the first two probabilities are both 89.9%. Same 8 bytes different.
- Attempt 8: `std::__node_alloc::deallocate` with the vector's destructor as its second user. setPoolMaterial is equal; the vector's
  destructor reads the end of storage too early (6 bytes).
- Attempt 9: the vector's destructor tests `start` before it works out the count. Both are equal.

The vector's destructor is library code. It is declared in `library_comdats` and gets no credit. The three strings are named arrays,
because GCC writes them in another order than retail; `alpha_atlas` is shared with an earlier unit's string.

The source of the earlier near misses is removed. The patches of the constructors in `nonmatching/rendering/` still use the former
`StlAllocator` and have to be adapted to `std::allocator` and `std::__node_alloc`. Everything below is history.

Source: `CStreamTextureSetPoolMaterial.cpp`, the whole `tu-cstream-texture`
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
