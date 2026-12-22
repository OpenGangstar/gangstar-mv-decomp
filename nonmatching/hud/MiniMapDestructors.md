# MiniMap destructors (Miami D1 0x2bbd54, D2 0x2bbe18, 156 B): nonmatching

Also covers D0 0x2bbe04 and the `_ZThn4_` thunks 0x2bbd40/0x2bbdf0. Those match
in measure, but they cannot be credited until D1/D2 do.

Best attempt: `MiniMapDestructors.cpp` here. It is a GOT unit with the standard
flags, selecting D1, D2, D0 and both thunks. The size matches (156 B), and so do
the instructions, the unlink sequence, the AnimObject delete, the list-member
release and the final VirtualButton vtable store.

Remaining difference: GCC copies the header of the icon loop (`cmp r4, end;
beq` before the body). Retail enters the loop with `b.n` to a bottom test
(`cmp r6, r4; bne body`). Retail also swaps the callee-saved registers:
r6 holds &icons and r7 holds this, where ours has r7 and r6.

Attempts (4/6):
1. Plain while loop with direct unlink: 164 B; next was reloaded after the first store.
2. Load next/prev once (STLport `_M_erase` order): 160 B.
3. Iterator struct, `icons.erase(it); ++it` (retail reads the freed node's link): 156 B. Only the loop entry and registers differ.
4. `end != it` operand order in both loops: no change.

Note: retail reads `node->next` after `CustomFree(node)`, so the original
source most likely erased before advancing the iterator.
