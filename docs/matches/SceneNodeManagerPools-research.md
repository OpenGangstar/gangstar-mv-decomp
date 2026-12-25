# SceneNodeManager::drop (0x2b3450, 228 B) and reclaimGarbage (0x2b35bc, 240 B), nonmatching

Candidate: `SceneNodeManagerPools.cpp` (removed, both functions are matched in `src/game/world/SceneNodeManager.cpp`). The Pool and Node layouts match
the EXACT `Pool::extend` unit
(`src/game/core/PoolExtend.cpp`). Node fields:

| Offset | Member |
|---|---|
| +0 | `bool free` |
| +4 | ISceneNode* |
| +0xc | lastUseTime |

## drop

224 vs 228 B, `non_reloc_diff=172`. The logic and block structure
match:

1. Search downward from the last in-use slot.
2. Mark the node free and stamp the time on both node and pool; clear
   the stamps when the scene node is animated (vf 0xc8).
3. Swap the node to the first in-use position.
4. Decrement `usedCount` and call `setVisible(false)` (vf 0x48).

The difference is register allocation and scheduling. Retail loads the
vector start into `ip` before reading `usedCount` and compares in
`first > i` order; the candidate keeps the start in `r0`.

## reclaimGarbage

244 vs 240 B, `non_reloc_diff=186`. Same structure. Retail spills
`this` to `sp+0` and keeps `now` in `fp`; the candidate does the
reverse. Retail also computes the swap index as `~used + size`.
Writing it as `size - used - 1` grew the output to 248 B.
