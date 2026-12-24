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
