# MiniMap::deregisterAllForMapTracking (nonmatching)

- Symbol: `_ZN7MiniMap27deregisterAllForMapTrackingEv`, 0x2bbc44, 128 B.
- Source: `MiniMapDeregisterAll.cpp`. Results are from the standalone probe; no unit was created.

What the function does:
- Walks the tracking list at +92 (node: next, prev, LevelObject* +8, AnimObject* icon +12).
- Keeps entries whose object type (`LevelObject::s_type`) is 21 or 22, or is 24 with state (+80) == 5.
- For every other entry it deletes the icon, unlinks the node and calls `CustomFree(node, 0)`.
- Retail reads `link->next` before the type test. A non-kept entry with an object therefore erases the
  *following* node. The source reproduces this.

Only the loop compare is left. Retail emits `cmp r7, r4` (sentinel first) at the loop head and at the
latch; GCC emits `cmp r4, r7`. Everything else matches, including the type test, which needs
`(unsigned int)(type - 21) <= 1` on a `signed char`.

Eight forms were tried:
1. `link != &m_tracked`
2. `&m_tracked != link`
3. a named head or end variable (worse: the loop is rotated differently)
4. a `const` end pointer (same as 3)
5. an iterator class whose `!=` is `!(a == b)`, with the end recomputed inline (both operand orders)
6. form 5 with `-fno-tree-ch`
7. a switch on the type (worse)
8. a range check (worse)
