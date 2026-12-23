# SceneNodeManager::drop (0x2b3450, 228 bytes), second candidate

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
SceneNodeManagerPools.md, and three are above (plain loop, explicit bound, inline findUsed).
