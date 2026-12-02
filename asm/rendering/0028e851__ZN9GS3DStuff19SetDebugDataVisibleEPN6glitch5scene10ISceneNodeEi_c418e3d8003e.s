/* _ZN9GS3DStuff19SetDebugDataVisibleEPN6glitch5scene10ISceneNodeEi
 * GS3DStuff::SetDebugDataVisible(glitch::scene::ISceneNode*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65359
 * Address: 0x0028e851  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65359
 * Status: analysis listing
 */

0028e850 <_ZN9GS3DStuff19SetDebugDataVisibleEPN6glitch5scene10ISceneNodeEi>:
  28e850:	b570      	push	{r4, r5, r6, lr}
  28e852:	23f4      	movs	r3, #244
  28e854:	1c05      	adds	r5, r0, #0
  28e856:	1c0e      	adds	r6, r1, #0
  28e858:	58c4      	ldr	r4, [r0, r3]
  28e85a:	35f4      	adds	r5, #244
  28e85c:	e009      	b.n	28e872 <_ZN9GS3DStuff19SetDebugDataVisibleEPN6glitch5scene10ISceneNodeEi+0x22>
  28e85e:	1c23      	adds	r3, r4, #0
  28e860:	1e5a      	subs	r2, r3, #1
  28e862:	4193      	sbcs	r3, r2
  28e864:	1f20      	subs	r0, r4, #4
  28e866:	425b      	negs	r3, r3
  28e868:	4018      	ands	r0, r3
  28e86a:	1c31      	adds	r1, r6, #0
  28e86c:	f7ff fff0 	bl	28e850 <_ZN9GS3DStuff19SetDebugDataVisibleEPN6glitch5scene10ISceneNodeEi>
  28e870:	6824      	ldr	r4, [r4, #0]
  28e872:	42a5      	cmp	r5, r4
  28e874:	d1f3      	bne.n	28e85e <_ZN9GS3DStuff19SetDebugDataVisibleEPN6glitch5scene10ISceneNodeEi+0xe>
  28e876:	bd70      	pop	{r4, r5, r6, pc}
