# CGameFactory::createMaterial (0x2daeec, 1064 bytes)

`CGameFactoryCreateMaterial.patch` applies to `src/game/rendering/CGameFactory.cpp` and
`config/android-arm.json` at 15108916 (`git apply`). It adds the function to
`tu-cgame-factory` with the flags `-fstack-protector` and `-finline-limit=72`. Object-level
result (`tryunit --measure`): 1068 bytes against 1064, 138 differing instructions in an
aligned comparison. Every other selected function of the unit keeps `non_reloc_diff=0`.
Nothing was linked and no credit is claimed.

Retail calls an IPA clone of `std::map::operator[]` (0x2dae10, 220 bytes) with the map
argument propagated. `materialForName` stands in for it and has not been compared with it.

Five of six attempts used:
1. 1060 bytes, 261 differing. Plain iterators, `empty()`, name reached through the texture.
2. 1084 bytes, 196 differing. STLport iterators compared with a by-value const iterator; the
   `find` result is then no longer threaded past the `end()` test. A named reference for the
   texture name keeps its address in a register inside the search loop. `size() == 0` loads
   `finish` first, as in retail. The final assignment goes through a named slot reference and
   a temporary, which gives the two four-byte stack objects retail's order.
3. 1072 bytes, 177 differing. STLport's nested `if` in the tree's find.
4. 1068 bytes, 138 differing. `if (texture)` through boost's safe bool, which lowers the
   branch probability (the patch). The static-buffer address is now spilled and fp holds
   first the default name and then `result`, as in retail.
5. 1072 bytes, 103 differing. As 4, but `texture.get()` in the second loop and
   `name == ""`. The second loop's index and name registers are right, `result` is spilled
   again. The empty test compiles to the same comparison.

What is left in form 4:
- Second loop: the index is in r4 and the texture name in r5; retail has the reverse. IRA
  takes the two in order of frequency. Form 5 reverses them, but there the pointer into the
  list of names outranks `result` for fp. A probability between the two forms
  would give both.
- The empty test compares `begin, finish`; retail compares `finish, begin`. GCC puts the
  operand that is marked as a pointer first.
- The stack slots and byte offsets that follow from these two.
