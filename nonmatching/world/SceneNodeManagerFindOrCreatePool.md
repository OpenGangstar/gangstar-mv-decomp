# SceneNodeManager::findOrCreatePool (nonmatching)

`_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE`, 0x2b4258,
576 bytes. The patch next to this file applies to `src/game/world/SceneNodeManager.cpp`
(`git apply`), unit `tu-scene-node-manager`, no new flags. Adapted from WCH SceneNodeManager.cpp:457.
Object-level comparison, nothing linked: 576 of 576 bytes, 102 bytes outside relocations differ,
all in the search for the insert position of the pool index and in the place of one block after
it. The 21 selected functions other than the static initializer keep their bytes.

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
