# GS3DStuff::load (0x297a44, 5176 B), near miss

5 of 6 attempts used. The preserved source is attempt 4, in
`GS3DStuffLoad.patch`, which applies to the present `GS3DStuff.cpp`. Every
branch, constant and callee of the listing is present. It is not selected and
counts for nothing.

Attempt 4 first measured 5152 of 5176 bytes with 3539 different. With the
static initializer and `.bss` layout of round 8 the same source gives 5160
bytes with 3502 different, the first at 0xc.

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
- The `.bss` offsets. `sAlreadyLoaded` is at anchor + 0x38 and `sStoryBuffer`
  at + 0x3c as in retail, now that the static initializer (0x291020) is
  reconstructed. The patch replaces the placeholders `loadFlagReserved` and
  `loadBufferReserved` by the function's own statics.
- `-fsigned-char` does not matter here. The patched source gives the same
  bytes for `load` with and without it, and so do the unit's selected
  functions, so there is no evidence for the flag on this unit.

## Open

1. **Block order.** Step 12 lies at 0xb68 in retail, among blocks that
   have a frequency of about 50 to 68 in our dump; ours has 174 like every
   other case and stays at 0x1e8. Something in the source lowers it, perhaps a test that
   is folded after the profile pass; the listing shows no such test. Step 5
   should come before steps 4 and 3 (attempt 3 had that), but all cases have
   the same key and their order depends on the state of GCC's heap, so it may
   follow from step 12.
   In the block reordering dump, a case is laid out with the others in
   round 3 at frequency 174, while blocks of 136 and below wait for round 4.
   So the entry of step 12 must fall below that limit. The loops of step 12
   agree with retail in instructions and block order, so the listing does not
   say what the source had. The pair `weapons` and the slot offset 176
   also exchange r9 and a stack slot there, which would fit other frequencies.
2. **Segment loop of step 5 (0x11fa).** Registers differ, and retail compares
   the position with the end while we compare the end with the position.
   Swapping the operands or using an iterator object did not change that.
   In the optimized tree dump the entry test has the position first and the
   test at the loop end has it second. The likely cause is the version
   numbers of the SSA names, as in item 1 of `docs/matches/GS3DStuff-update-research.md`, so the
   order would depend on code elsewhere in the function.
3. Step 14 sets r0 last before `TrailMgr::Init`; ours sets it first. The view
   here declares `Init` as `void`, while the matched `TrailMgr::Init` in
   `src/game/world/TrailMgr.cpp` returns `bool`. That should be corrected in
   the next form; it has not been compiled.

The last attempt is unused. Item 3 has a known correction, but nothing found so
far explains items 1 and 2, and a form that repairs only item 3 cannot match.

## Dependencies

The strings of `load` follow those of the callback in the pool, from 0x5b85d4
on. The callback is selected. Retail loads the stream's fill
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

Free recheck 2026-12-25 (not counted), `GS3DStuff::load` (0x297a44): `GS3DStuffLoad.patch` in today's `tu-gs3dstuff`: 5160/5176, 3502 differing bytes.

## Round 29 (2026-12-25): read again, no attempt used, 5 in total, parked

The last attempt was not spent: no cause is known for the lower frequency of step 12 or for the compare of step 5, and correcting
`TrailMgr::Init` alone cannot match. Lessons from matches of this round to use in the next form:
- `resize` and `erase` in STLport's full shape (see `docs/matches/GS3DStuff-flushBufferedLines-research.md`). They change which SSA names are
  free, and so the operand order of compares.
- Iterators whose `operator!=` is `!(a == b)` (see the notes of `PostBatchCompilationStep`).
- `CMatrix4() : definitelyIdentityMatrix(false)`, where a matrix is built (see `docs/matches/Wheel-draw2d-research.md`).

## Round 32 (2026-12-25, r32-w5): not worked on, 5 attempts in total

Only a possible lead for step 12, whose entry must fall from a frequency of 174 to about 136 or less: a `static bool` that is never written is tested in the branch estimates and removed later without a trace,
and the blocks behind the test keep the lower frequency. This was confirmed in an unrelated test program, not in this function.
