# CappingCollisionManager::pairExist (0x2a304c, 78 bytes)

Status: nonmatching after 6 attempts (round 7, worker `world`).

The source in `CappingCollisionPairExist.cpp` models the inlined STLport
`_Rb_tree::_M_find` over `map<pair<b2Shape*, b2Shape*>, pair<b2Shape*, b2Shape*> >`
with the tree header at +0 and the node key at +16/+20. Size (78 bytes),
control flow and register allocation match retail. The remaining difference is
the operand order of the unsigned compares:

- retail compares node key first (`cmp r4, r1`, `cmp r4, r2`, `cmp r1, r2`);
- the compiled code compares the argument first in some or all of them
  (`cmp r1, r4` with the inverse branch).

Tried: hand-written find loop; STLport-shaped `_M_find` with `less<pair>` and
`operator<`; swapped `operator<` spellings (`y > x`); swapped `!=` operands;
inverted loop branch; `make_pair` into a named local (fixes the final
`subs r0, r3, r0` but flips the second-field compare); `make_pair` temporary.
The orientation follows RTL operand canonicalisation (pointer-register
precedence), not source operand order. A next step would be a real STLport
`map::find` with the original header type chain.
