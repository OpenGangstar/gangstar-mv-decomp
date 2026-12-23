# DestructionListener::SayGoodbye (0x2a6878, 332 B), near match

Candidate: `DestructionListenerSayGoodbye.cpp`. It compiles to 336 B
against retail's 332 B, with `non_reloc_diff=123`. The first difference
is only the literal pool shift caused by one extra 4-byte block.

The function:

1. Walks `*PhysicAttributes::s_managedBroadPhasePairList`, an STLport
   list with node next/prev and the pair at +8.
2. Drops every pair whose shapeA or shapeB is the dying shape:
   - If `shapeB->body->userData` gives a character owner, it resets
     that character's contact fields (+0x3e4 must be a float for
     retail's constant reuse).
   - It calls `ClearBroadPhasePairs` and unlinks the node.
   - It runs `~ManagedBroadPhasePair` and calls `CustomFree(node, 0)`.
3. Clears the first of the five `s_destructibleInfos` (stride 0x990)
   whose +4 is the shape. The +0x1c..+0x24 fields must be floats.

Remaining difference: where the shapeB test succeeds, GCC (DOM)
substitutes the parameter for the loaded shapeB. That costs an extra
`adds r3, r6, #0; b.n` merge block, whereas retail reuses the loaded
register. These did not help: swapping the comparison operands, or an
inline `references(shape)` helper.

## Attempt count

No count was recorded. The note shows at least three forms: the kept one, the swapped comparison
operands and the `references(shape)` helper. The remarks on the two groups of float fields point
to two earlier ones. Treat it as 5 of 6 used.

## What the dumps say

The kept source was compiled again unchanged, with dump flags. It is vrp2, not DOM, that puts the
parameter in place of the loaded shapeB. PRE first merges the two loads of shapeB in a PHI. The
true edge of `shapeB == shape` then gives the value the range [shape, shape], and vrp2 replaces
the PHI argument. The result is the extra register copy.

Retail has the two loads but no copy. One explanation is that PRE on trees did not see the loads
as the same value and the RTL pass merged them later. A next form would have to read shapeB for
the comparison and for the body in ways that value numbering keeps apart. No such form is known.
