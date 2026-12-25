# SceneNodeManager::drop (0x2b3450, 228 bytes), second candidate

Update 2026-12-25 (round 29, r29-w3): matched, 228 of 228 bytes, in `src/game/world/SceneNodeManager.cpp` (unit
`tu-scene-node-manager`). Seven attempts in total, one in this round.

The search loop tests the number of nodes in use as part of its condition, as in the West Coast Hustle version:
`for (int i = size - 1; pool->usedCount != 0 && i >= size - pool->usedCount; --i)`. The first test does not change in the loop.
GCC copies the loop header and then threads the back edge past this test, so the first round is a separate copy, and the
rest is a loop that starts at `size - 2` with its test at the top. A separate `if (pool->usedCount == 0) return false;` gives the rotated loop.

Source: `SceneNodeManagerDropLoop.cpp`, measured in `tu-scene-node-manager`. It is a plain
downward `for` loop, unlike the search/found form in `SceneNodeManagerDrop.cpp`
(docs/matches/SceneNodeManager-drop-research.md).

Result: 220 code bytes against 224, 73 normalized lines, most of them register names. The
bounds test, the found block, the time stamps, the swap and the tail have retail's
instructions. This form also gives retail's `subs r5, r2, #0` null test, which the first
candidate did not.

What is left is the search loop:

- retail keeps the vector start in ip and copies it to r1 for each load; here it is in r0;
- retail ends the loop with `bgt` to `return false` and a branch back to the top; here the
  test is rotated to the bottom (`ble` to the top);
- the pool and the node have swapped registers (retail: pool r6, node r5).

An explicit `first` bound with an endless loop gives the same bytes.

A third form moves the search into an inline `findUsed(sceneNode, size)` that returns the index
or -1. It gives 220 code bytes and 63 normalized lines and retail's registers for pool and node,
but keeps an extra `index < 0` test and walks a pointer, so the plain loop is kept here.

## Attempt count: 6 (limit 6)

Two forms are in docs/matches/SceneNodeManager-drop-research.md, one is in
docs/matches/SceneNodeManagerPools-research.md, and three are above (plain loop, explicit bound, inline findUsed).

## Round 21 (r21-d20)

The three saved forms were compiled again without a change: 224 bytes each. After loop-header copying our loop is "decrement, test, body" and
keeps the original counter. Retail's loop is "test, body, decrement", its counter starts at size - 2, and a separate offset goes down by 4.
The vector start is in ip, the pool in r6 and the node in r5.

Two ideas with low confidence: the loop of the West Coast Hustle Apple version,
`for (int i = size - 1; pool->activeCount != 0 && i > size - pool->activeCount - 1; --i)`, which GCC may reduce to the present loop; and an inline helper
that returns a bool and gives the index through a reference. Attempts: 6, unchanged.
