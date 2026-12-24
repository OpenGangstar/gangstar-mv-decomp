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

## Round 21 (r21-d2)

GCC puts the operand with the lower SSA version first in a compare. A parameter bound to a `const T&`, as in the pair constructor, gets its SSA name after the
inlined body, which turns all six compares. A form with a named `ShapePair key(first, second)` and an STLport `find` is written down as
the round 21 proposal; it has not been compiled. Attempts: 8 counted (6 earlier, 2 in round 21). In round 21 two snippets repeated its key construction, pair compare and find sequence with other names. Under the stricter snippet rule these count as attempts, although none was compared with retail and the function itself was not compiled in a changed form.
the round 21 proposal; it has not been compiled. Attempts: 6 of 6.

## Attempt 9: `CappingCollisionPairExist.patch`

Round 21, worker r21-x2; one extra compile allowed by the user. Attempts so far: 9 (six above, two compiler snippets that repeated parts of the function,
and this form).

A real STLport view of `map::find` with the key built as a named `ShapePair`. Result: 78 of 78 bytes, 13 differ
outside relocations. The six key compares still have the argument first (`cmp r1, r4` with `bhi`, retail
`cmp r4, r1` with `blo`), and the last subtraction is `subs r0, r0, r3` (retail `subs r0, r3, r0`). Binding the
arguments to `const T&` therefore did not make their SSA names younger than the node loads. The selected functions
of the unit stay the same with this patch.

## Round 24 (r24-d2, diagnosis, no attempt used)

The form of attempt 9 was rebuilt unchanged: 78 bytes, 13 different, as recorded. Both differences follow from the SSA names that the arguments and
the merged return value get from GCC's free list. The next form is written down in rollout/r21/proposals-4/0x2a304c.md and has not been
compiled: the iterator gets only `operator==`, and the function returns `!(pairs.find(key) == pairs.end())`. The negated compare frees
three names before the arguments are named. Attempts so far: 9.
