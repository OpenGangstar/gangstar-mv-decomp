# SceneNodeManager::findOrCreatePool

Update 2026-12-25 (r29-w3): matched, 576 bytes, in `src/game/world/SceneNodeManager.cpp`, unit `tu-scene-node-manager` (24 selected functions
exact), no new flags. Attempts 7 to 11 of this round, 11 in total. The notes further down describe the older forms.

7. Pool index search, `operator[]` and vector growth as out-of-class templates: 508 bytes, the pool constructor stays a call.
8. The constructor `always_inline` again: 576 bytes. The growth function is now inlined after branch prediction, so the block for an empty tree
   lands where retail has it. Left: operand order of `cmp r2, r5`, r2 and r3 exchanged, the block with `memmove` out of line.
9. The string destructor passes its pointer to a small `deallocate`, `std::less` as a functor, a `pair` constructor: the compare is right.
   VRP1 names the search result with the last released SSA version. With `if (... && storage.heap) GlitchFree(storage.heap)` in the destructor
   that is the second load of the pointer (180), higher than the tree end (88). Without the second load it is 41, lower than 88, and
   the operands keep their order.
10. `__builtin_expect(count != 0, 1)` before `memmove` (already established by form 5): the block with the call is in line.
11. `map::insert(position, value)` between `operator[]` and `insert_unique`: exact. The iterator is copied once more, after the value has been
    made, and r2 and r3 follow.

`_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE`, 0x2b4258,
576 bytes. The patch next to this file applies to `src/game/world/SceneNodeManager.cpp`
(`git apply`), unit `tu-scene-node-manager`, no new flags. Adapted from WCH SceneNodeManager.cpp:457.
Object-level comparison, nothing linked: 576 of 576 bytes, 102 bytes outside relocations differ,
all in the search for the insert position of the pool index and in the place of one block after
it. The 20 selected functions other than the static initializer keep their bytes.

Miami differences from WCH: `gUseZeroSizePools` sets the size to 0, the pool constructor copies the
name itself and asks `GetFactoryFromName` for a factory, and a pool has 36 bytes.

## Forms compiled (6 of 6)

1. Pool constructor and vector growth as plain inline members: both stay calls, 424 bytes.
2. `always_inline` on the definitions only: 408 bytes, constructor still a call.
3. `always_inline` on the declarations and on `push_back`: 576 bytes, 335 differing.
4. The pool index through STLport's iterator types (user copy constructor, comparison with a
   `const_iterator`): 107.
5. `__builtin_expect(bytes != 0, 1)` before `memmove`, `operator[]` always inline: 102.
6. `operator[]` written out in the function: the same 102.

## What is left

Retail compares position with end (`cmp r2, r5`), ours end with position (`cmp r5, r3`). The tree
dumps of form 6 have retail's order until the pass `copyprop4`. That pass replaces the end by the
start value of the search, which has the same address and a lower SSA version, and the operands
are swapped.

Next idea: keep the start value of the lower-bound search from being recognised as the end of the
tree, for example through another type or another path to the header. The registers r2 and r3 and
the block that returns to the comparison may then follow.

## Round 21 (r21-d20)

The first hunk of the saved patch no longer applies, because the unit now declares `strlen`. With the missing declarations added by hand
the saved form still compiles to 576 of 576 bytes. The cause of the difference is in the `copyprop4` dump: the pointer to the tree end is replaced
by the start value of the search, which has a lower SSA number (128) than the search result (185). The operands of the
compare are therefore exchanged, r2 and r3 follow, and the block for an empty tree goes to the end of the function instead of standing before the overflow
block.

The inline limit does not explain it: with limits 64, 72, 80 and 90 the matched functions of the unit keep their bytes, and with 100 and more
`manage`, `getPoolID(const char*)` and `setupUnmanaged` change. An idea with low confidence: write `map::operator[]`, `_M_lower_bound` and
`_M_insert_overflow` as out-of-class templates without `inline`, as in Metro.cpp. They would then be inlined after branch prediction and get
higher SSA numbers. Attempts: 6, unchanged.
