# SunMoonBillboardSetup (0x2dd2fc, 300 B), nonmatching

## Update 2026-12-25: matched (attempt 7)

All 324 bytes match in `tu-custom-sky-box-scene-node`, linked at 0x2dd2fc. This is the proposal at the end of this note, compiled as
written: the `dimension2d` temporary is built with placement new in an `unsigned int` array. Its stores then have no
declaration that the alias check could use, the position stores get one more dependence each, and the scheduler puts them before `mov sl, r2`.
The same form had matched `RenderFX::ForceTexturesToVRAM`. That the original source had a word array is not proved; it is
the form that gives retail's order.

The function was an uncredited extra definition of the unit and is a selected function now. The earlier notes follow.

Symbol: `_Z21SunMoonBillboardSetupPN6glitch5video12IVideoDriverEP21CustomSkyBoxSceneNodePKc`.
Source: `SunMoonBillboardSetup.cpp`.

The MyBillboard constructor is inline and expanded here:
- the CustomAlloc placement new uses the CustomSkyBoxSceneNode.cpp path
  at line 48;
- it builds the virtual IReferenceCounted base at +0x1fc;
- it calls the CBillboardSceneNode C2 with two opaque white SColor
  temporaries;
- it sets the MyBillboard vtable through the VTT;
- it initialises the members at +0x1e8 to +0x1f8.

After the constructor the function:
- applies GS3DStuff::CreateMaterial(texture, 8) with setMaterial;
- calls slot 14 with false and slot 49 with 100;
- calls the scene root's slot 19 (addChild).

The harness was not run. Local opcode diff: 144 against 144
instructions, 12 lines. Two differences remain:
1. The two SColor temporaries get swapped stack slots: retail puts the
   top colour at sp+48 and the bottom at sp+44; ours does the reverse.
2. One `str r7, [sp, #24]` (position.X = 0) is scheduled differently.

Things that mattered:
- the colours are built inside the inline MyBillboard constructor, not
  as call arguments (that fixed 32 lines down to 12);
- the vtable slots are 14/49/19;
- a named material local is destroyed at the end.

Tried with no gain:
- SColor assignments in the constructor body;
- an array SColor;
- reversed SColor member order;
- default colour arguments on the CBillboardSceneNode or MyBillboard
  constructor.

## Inside the unit

The unit defines this function in `CustomSkyBoxSceneNode.cpp` as an uncredited extra definition, so
that its source path comes first among the file's strings. There it is 324 B like retail and 142 of
144 instructions align: the first difference above is gone. What is left is the position of two
instructions near 0x30: `str r7, [sp, #24]` comes later than in retail, after `mov sl, r2`. No further
form was tried, because the function is at its attempt limit.

## Diagnosis r19-diag2 (saved form recompiled unchanged; no new form compiled)

Measured in the unit (unchanged `CustomSkyBoxSceneNode.cpp`): retail stores position.Y, position.Z, position.X and
then does `mov sl, r2`. Ours does `mov sl, r2`, Y, Z, and stores X last, just before the CustomAlloc call. In the
sched2 table the X store has priority 143, while Y, Z and `mov sl, r2` have 144. Y and Z get theirs from the later
`r2 = 48`, because they address through r2; X addresses through sp. Retail needs X at 144 as well, and `mov sl, r2`
behind the stores. No declaration or source form was found that gives both. There is no proposal.

Free recheck 2026-12-25 (not counted): the body already in the unit in today's `tu-custom-sky-box-scene-node`: 324/324 bytes, 19 differing bytes.

## Return visit 2026-12-25 (r29-w3): narrower cause, no new form (attempts so far: 6)

The priorities come out right if each vector store has a dependence on a dimension store (output dependence, cost 0, so
priority 144). The order Y, Z, X, `mov sl, r2` then follows from the number of forward dependences (X, Y and Z would
have more than `mov sl, r2`), with the source order as the last tie break. Our dump has no such dependences: both
temporaries are known declarations (MEM_EXPR), so the alias check separates them. In retail one of them was probably
written through a pointer that GCC did not turn back into the declaration. This is an inference from the dump, not
proved. Plain constructors always fold, and no natural source form that prevents it was found.

Proposal, not compiled (the function was already parked when this was found): `RenderFX::ForceTexturesToVRAM` matched the
same day with the same symptom. There one object is built with placement new in a plain word array. Here the
`dimension2d` temporary would be the one: `unsigned int storage[2]; new (storage) dimension2d<float>(1024.0f, 1024.0f)`.
Its `Height` store goes through a register, so it may overlap X (`sp`) and Y and Z (register), and its `Width` store
(`sp`) may overlap Y and Z but not X. This gives X the priority 144 that retail needs. See
`docs/matches/RenderFX-ForceTexturesToVRAM-research.md`.
