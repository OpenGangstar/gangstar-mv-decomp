# GS3DStuff::load (0x297a44, 5176 B), near miss

5 of 6 attempts used. The preserved source is attempt 4: 5152 of 5176 bytes,
3539 bytes different, with every branch, constant and callee of the listing
present. It is `GS3DStuffLoad.patch`, which applies to `GS3DStuff.cpp` after
the selected `SCustomBatchCompileCallback::operator()`. It is not selected and counts for nothing.

| Attempt | Form | Bytes | Different | Instructions alike |
|---|---|---|---|---|
| 1 | Step 0 handled before the switch, constant returns | 5156 | 3697 | 0.719 |
| 2 | `return step + 1`, `s_batchMesh` typed as the derived class, inverted cinematic test | 5184 | 3811 | 0.753 |
| 3 | Step 0 as `case 0`, constant returns again | 5236 | 3581 | 0.834 |
| 4 | `switch` on the object type in step 12, sun and moon attached after the branch, `loadCityGameObjects` first in step 3, stream padding inlined | 5152 | 3539 | 0.739 |
| 5 | Order of the object cases as in West Coast Hustle, iterator object in the segment loop | 5144 | 3518 | 0.730 |

Most differing bytes come from blocks at other addresses. The last column is a
line diff of the two listings, so it drops when one large block moves, as step
5 did in attempt 4. All attempts used `-finline-limit=80` with the integrated
callback. Attempts 1, 4 and 5 left the 130 selections and the callback
unbroken; 2 and 3 broke `SSegmentExt::Hit` and `Restore`, which need the
`CBatchMesh* const&` view of `s_batchMesh` that attempt 4 has.

## Settled

- Jump table entry 0 (0x5b81dc) is 0xa6, so step 0 is inside the switch.
  Retail has two `showRetro` calls only because GCC threads the first
  `step == 0` test into the switch.
- The returns are constants. `step + 1` ties the result to the step register.
- Step 12 is a `switch` on `getType()`: the tests come in the order 8, 24, 7,
  which is how GCC compares three sparse cases. The loop body then agrees with
  retail apart from registers.
- The frame size (0x204) agrees from attempt 2 on.

## Open

1. **`.bss` offset.** Retail reads `sAlreadyLoaded` at anchor + 0x38, we get
   + 0x14. In retail four file statics lie between: `vHalf` (+0x14),
   `civ_vehicle` (+0x20), `cop_vehicle` (+0x28) and `scripted_vehicle`
   (+0x30). `_GLOBAL__I_` (0x291020) fills them and is emitted before `load`.
   Written as initialised statics they came first in `.bss`, because our
   `_GLOBAL__I_` is emitted too early, and broke `updateStreaming` and
   `streamingUpdate`. Zero statics marked `used` land after the statics of
   `load`. So `load` cannot become exact until `_GLOBAL__I_` is reconstructed.
2. **Block order.** Step 12 lies at 0xb68 in retail, among blocks that
   have a frequency of about 50 to 68 in our dump; ours has 174 like every
   other case and stays at 0x1e8. Something in the source lowers it, perhaps a test that
   is folded after the profile pass; the listing shows no such test. Step 5
   should come before steps 4 and 3 (attempt 3 had that), but all cases have
   the same key and their order depends on the state of GCC's heap, so it may
   follow from step 12.
3. **Segment loop of step 5 (0x11fa).** Registers differ, and retail compares
   the position with the end while we compare the end with the position.
   Swapping the operands or using an iterator object did not change that.
4. Step 14 sets r0 last before `TrailMgr::Init`; ours sets it first.

## Dependencies

The strings of `load` follow those of the callback in the pool, from 0x5b85d4
on, so the callback has to be selected first. Retail loads the stream's fill
character with `ldrsb`. Several other units use `-fsigned-char`; the views here
write `signed char` instead and leave the unit flags alone.

## Sources

Offsets, constants, callees and case bodies come from the retail listing.
Ghidra stops at the jump table ("Could not emulate address calculation at
0x002a7ad4") and only confirmed the entry code. The source form follows
`GS3DStuff::load` of gangstar-wch where the listing agrees.

## Step 4 (0x770, returns 5)

Sets the far value of the camera from `gPhonePerf.value12` (slot 77 of the first
member of `CameraManager`), calls `CStreamTextureManager::Init`, and loads
`./miami_water.bdae` with `CLightFactory` into `gWaterScene` and
`./ocean.bdae` with `CGameFactory` into `gOceanScene`. For every `daem` node
of the ocean it gets the material (slot 33), clears bit 24 of the state word
at +4 of the technique's first pass and marks the pass dirty (byte +48) if the
bit was set. If the ocean has a node `ocean_lo-mesh`, it calls the node's slot
53 (`setAutomaticCulling` in our view) with 0x8c, loads the ocean again into
`gOceanScene2`, clears the flag byte at 0x677251 (`gDrawWaterNear`) and calls
slot 53 of the second copy's `ocean_lo-mesh` too. The second copy's material is
only assigned to the local that held the first one.

Without `g_loadBatch` it also loads `./miami.bdae` into `city` and calls slot
18 with false on every light node (`lght`). It then creates `sunNode` and
`moonNode` (`CDummyTransformationSceneNode`, 0x190 B, lines 0x5e5 and 0x5e6).
With `gUseDynamicLights` it loads `sun.bdae` into `lightNode`, creates
`usedLightNode` (`CLightSceneNode`, 0x158 B, line 0x5ec) and adds both to the
root. The sun and moon nodes are then attached to `sun_dummy-node` and
`moon_dummy-node`, looked up in `lightNode` with `gUseDynamicLights`, else in
`city`; without dynamic lights and with `g_loadBatch` this is skipped. Last comes `DayTime::init`.

## Step 5 (0x4aa, returns 6)

Without `gUseBatching` it only adds `city` to the root. Otherwise:

1. Create `s_batchMesh` (`CCustomBatchMeshExt`, 0x88 B, line 0x616) and
   `s_batchSceneNode` (`CCustomBatchGridSceneNode`, 0x218 B, line 0x618, cell
   size 48 by 48), and add the scene node to the root.
2. With `g_loadBatch`, load the batch file instead of compiling it (0xd4e to
   0x1330): read `g_batchFileName` with `g_isLoadingBatch` set, then give
   every material of the mesh a replacement. Its name is written to a
   `std::stringstream` from the texture's file name, `_` and the material
   index. Names with `alpha_atlas`, `vegetation`, `gloweffect`, `fence02` or
   `MetroMover_00` are tested with `strstr` and keep their old material. A
   second loop turns each neon target, stored as a compile segment index, back
   into a pointer.
3. Without it, compile the city with a stack `SCustomBatchCompileCallback`,
   run `PostBatchCompilationStep`, quantize the mesh and remove `city`.
4. Call `buildMaterialList`, then for each poolable stream texture find the
   material that uses its pool texture and store the material and its index.
