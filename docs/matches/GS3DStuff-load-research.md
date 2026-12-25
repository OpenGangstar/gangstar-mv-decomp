# GS3DStuff::load (0x297a44, 5176 bytes): research history

## Update 2026-12-25: matched (round 33, r33-w7; 6 attempts in this visit, 17 in total)

The exact source is in `src/game/rendering/GS3DStuff.cpp`. It is attempt 11 with the changes below; the patch that held attempt 11 is removed.

| Attempt | Change | Bytes | Different |
|---|---|---|---|
| 12 | boost's member pointer conversion in `intrusive_ptr` for every test, `getName` as `if (get(id)) { ... } return 0;` | 5176 | 724 |
| 13 | As 12, but `getName` as in attempt 11 (`if (!get(id)) return 0;`) | 5176 | 868 |
| 14 | `operator bool` everywhere, the member pointer conversion only in `getName` | 5176 | 475 |
| 15 | As 14, with the segment position read before the stride | 5176 | 0 |
| 16 | As 15, with STLport's `basic_iostream(basic_streambuf*)`: called once, it is inlined into `load` | 5256 | 1322 |
| 17 | As 15, with an out of line `basic_iostream()` that passes a null buffer | 5176 | 0 |

"Different" is the object comparison, which masks call targets. All other selected functions of the unit kept their bytes in every attempt.

### Causes

- **Null result of `getName` (item 1 below).** Converting to a member pointer and testing that gives a comparison with -1. GCC 4.4 predicts the null
  side of it at 28 percent, where a plain pointer test gives 15. The null block goes from a frequency of 50 to 69 and lands at 0x1164, inside
  the window of 58 to 85 that round 32 had found by simulation. Used for `if (texture)` as well (attempts 12 and 13), the conversion changes the
  frequencies of the whole texture block, so `operator bool` stays there. That only `getName` needs it is inferred from the bytes.
- **Preheader of the segment loop (item 2).** Retail reloads the stride through r0 and ours used r6. Reload takes the next free register in turn, so r6
  had to be in use already: the position is loaded before the stride. Declaring `it` before `stride` settles all registers of the preheader.
- **Constructor at 0xea2 (item 3).** Retail calls GCC's clone of `basic_iostream(basic_streambuf*)` for a null buffer (0x29756c, 100 bytes). The
  constructor written for that argument has the same 100 bytes. It is listed in `local_extras` with `verified` digests and earns no credit.
- **Strings and jump table.** Each string of `load` has its own named section. `sun.bdae`, `sun_dummy-node` and `_` lie in other files' pools
  (`merged_foreign`). The jump table (0x5b81dc) shares `.rodata` with the three vehicle tables.

## History before the match

11 attempts in total. The preserved source is attempt 11, in
`GS3DStuffLoad.patch`, which applies to the present `GS3DStuff.cpp`. It gives
the retail size, 5176 bytes, with 573 bytes different. See "Round 32, second
visit" for its causes and what is left; the older sections describe earlier
forms. It is not selected and counts for nothing.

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

## Open before round 32 (items 1 to 3 are now solved, see the end)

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

## Round 32, second visit (2026-12-25, r32-w11): 6 attempts, 11 in total, parked

| Attempt | Form | Bytes | Different |
|---|---|---|---|
| 6 | Direct reads of `s_weaponManager` and `s_hudManager` as `* const`, `bool TrailMgr::Init`, `getSegmentsEnd()` in the segment loop | 5172 | 1839 |
| 7 | As 6, with the tests of steps 3, 15 and `gUseDynamicLights` inverted and `SafeDeleteArray` inlined after the branch estimates | 5168 | 3027 |
| 8 | Step 15 inverted, null test in `SafeDeleteArray`, node vector destructor kept out of the early inliner (it stayed a call) | 5160 | 2868 |
| 9 | Step 3 as in West Coast Hustle, step 15 inverted, null test in `SafeDeleteArray`, an inferred `AddToRoot` helper in step 4, segment target read as `int` | 5184 | 603 |
| 10 | As 9, with one `CCustomSceneManager` type for `DeviceView`, and doubled tests and an inverted step 5 test for the cold blocks | 5184 | 673 |
| 11 | As 10, but without `AddToRoot`, the doubled tests and the inverted step 5 test; the segment stride is read before the segment base | 5176 | 573 |

Attempt 11 needs none of the inferred helpers of attempts 9 and 10. The byte
counts of attempts 9 and 10 are not a measure of progress, since a shift of a
few bytes changes most branches and pool loads behind it. With attempt 11 the
unit's selected functions all keep their bytes; `TestSegment` had differed in
11 bytes in attempts 6 to 9.

### Confirmed causes

- **Step 12 cold (old item 1).** The managers are read directly as constant
  pointers. The load is then hoisted into the loop's preheader and the step's
  entry falls to 116, below the limit of 148 for round 3 of the block
  reordering.
- **Step 14 (old item 3).** `TrailMgr::Init` returns `bool`.
- **Segment loop compare (old item 2).** The end is read through an accessor.
- **Block order.** All cases tie, so the order follows from the state of GCC's
  heap and from single branch probabilities elsewhere. Needed are step 3 with
  `loadCityVisual` first (as in West Coast Hustle), step 15 with
  `!isInCinematic()` first, and `if (pointer) delete[] pointer;` in
  `SafeDeleteArray`. `gWaterScene` takes a plain test. Attempt 9 seemed to need
  `AddToRoot` only because the simulator read the probability of the `ocean`
  test as 69.80% from the dump; GCC has 69.83%, and with that value the
  simulator gives the order of attempt 11 without any difference.
- **Scene and driver registers (0xda8, 0x11f4, 0x12f4).** `DeviceView` had its
  own `SceneManagerView`, and the cast in `load` made a second variable for the
  scene. With one type, the registers agree.
- **Segment target.** Read as an `int`, its test counts as 50% instead of 85%,
  which puts the offset in r9 and the mesh in fp as in retail.
- **Segment address (0x1276 to 0x12ca).** Retail reads the stride before the
  segment base. `const int offset = mesh->segmentStride * segment->index;` in
  its own statement gives that, and removes two extra instructions.
- **Step 5 test.** `if (gUseBatching)` with the batching arm first is right.
  Inverting it adds a reload in the `city` arm and shifts the reload registers
  of all later code (0x398 to 0x54c in attempt 10).

### Remaining differences of attempt 11

1. **One block, 0x1164 (`movs r1, #0; b 0xe68`).** This is the null result of
   `CTextureManager::getName`. Ours lies at 0x11f0, behind the pool, which
   shifts everything from 0x1164 to 0x11f0 by 4 bytes and changes the pool
   offsets from 0xe34 on. This accounts for most of the 573 bytes. The block
   has a frequency of 50 in ours; in the simulator, retail's place needs 58 to
   85, while 48 and 92 fail. Both tests that reach it (the texture pointer and
   `name.empty()`) count as 15% now. One of them at about 22% to 39% would
   do. `getName` is inlined early, so its tests are estimated inside `load`.
   Not compiled: a different test in `getName`, or a second user of `getName`
   in the unit, so that it is inlined later with its own estimates. The latter
   needs early returns too, because its present estimates (10% and 15%) are
   too low.
2. **Preheader of the segment loop, 0x11fe to 0x1228.** Retail reloads the
   stride through r0, ours through r6. Retail keeps the address of
   `s_batchMesh` in fp and that of `material` (sp + 140) in r1; ours has r1
   and r8. The loop body agrees. The cause is not known; the order in which
   the two loop invariants get their registers is the likely place.
3. **Constructor call at 0xea2.** Retail calls the clone of
   `basic_iostream(basic_streambuf*)` at 0x29756c, ours names `_ZNSdC2Ev`. This
   needs a binding for the clone when the function is selected; the
   instructions agree.

Next step: find a form of `getName` with a frequency of 58 to 85 for its null
block, and take item 2 from the register allocation dump of attempt 11, which
can be rebuilt without an attempt.
