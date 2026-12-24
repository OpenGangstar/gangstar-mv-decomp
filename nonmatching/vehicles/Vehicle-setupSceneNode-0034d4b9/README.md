# Vehicle::setupSceneNode (`_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv`, 0x34d4b8, 668 B)

Status: nonmatching after 6 attempts (round 9, worker audio). GOT generic mode (got-tools-v2).
Census kinds: GOTOFF-rodata and RELATIVE-named (`CColladaDatabase::DefaultFactory`, `gNumPooledSmoke`, `gNumPooledFire`).
The WCH counterpart is Vehicle.cpp:4459; Miami differs substantially.

Best (the kept source, default GOT flags): 660/668 B, **17 non-reloc diffs**.
- Everything up to the second inlined `getMaterialTexture` matches, apart from pc-relative literal offsets.
- The remaining difference is in the second copy, `car_texture_damage`. When the sampler is found but its texture is null, retail keeps a separate tail: `str r5, [r4, #28]; str r0, [r4, #32]; b <drop r5 check>`.
- Ours threads that path into the not-found tail (`movs r3, #0; ...`), which loses 8 bytes.
- In the first copy, retail does merge these paths, which ours reproduces.

What fixed the rest:
- The named static char arrays for all strings.
- An inline `getRenderable(link)` returning `link ? static_cast<ShadowRenderable*>(link) : 0`, which gives retail's branchless subs/sbcs null-adjusted cast.

Tried for the tail:
- Splitting into a raw-pointer finder plus an intrusive_ptr wrapper: 648 B.
- `-fno-tree-dominator-opts`: 105 diffs.
- `-fno-tree-vrp`: 21 diffs.
- Both flags: 254 diffs.

## Diagnosis, worker r21-d24 (no attempt used)

The saved form was rebuilt unchanged (660 bytes against 668). The proposal in `rollout/r21/proposals/0x34d4b8.md` of the
pool keeps the texture in a local of the helper, assigned in the loop before `break`, and lets `intrusive_ptr`
assign from a raw pointer through a temporary and a swap. It has not been compiled (6 of 6 attempts used).

## Round 22: the approved extra attempt (attempts so far: 7): 668 of 668 bytes, two bytes differ

The user approved one compile of the round 21 text. `VehicleSetupSceneNode.cpp` is now exactly that text; the earlier form is in the
Git history. Compiled once as this standalone file with the flags of `tu-vehicle`, it has the retail size, and the separate tail
for a sampler with a null texture is there as in retail. Outside relocated fields only one compare differs, at the end of the first
`getMaterialTexture` loop:

| Address | Retail | Ours |
| --- | --- | --- |
| 0x34d670 | `cmp r2, r5` | `cmp r5, r2` |
| 0x34d672 | `bge.n 0x34d6c2` | `ble.n 0x34d6c2` |

r2 is the loop index and r5 the parameter count. The condition is the same with swapped operands. The second copy of the loop
compares as in retail. Compare operand order usually follows the SSA versions, so an inline accessor for the count is a possible
next form (not compiled).

Even an exact body would not fit `src/game/vehicles/Vehicle.cpp` word for word. There `SceneNodeManager::findOrCreatePool` returns
`int`, the timeline getter is `getTimelineCtrl`, and `intrusive_ptr` has separate default and pointer constructors. Folding it in
is a new form as well.

## Round 24 diagnosis (r24-d1; only saved forms were rebuilt, no attempt added)

Attempts so far: 7. The saved form was rebuilt: 668 / 668, the same two differing bytes. When GCC copies the header of the first loop, the
parameter count takes a released SSA name with a lower number (160) than the loop index (161), and the lower one comes first in
the compare. A form for the merged `Vehicle.cpp`, with its separate `intrusive_ptr()` constructor, is proposed (medium). Not compiled.
