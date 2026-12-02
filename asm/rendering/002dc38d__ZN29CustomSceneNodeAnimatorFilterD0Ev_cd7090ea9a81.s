/* _ZN29CustomSceneNodeAnimatorFilterD0Ev
 * CustomSceneNodeAnimatorFilter::~CustomSceneNodeAnimatorFilter()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69071
 * Address: 0x002dc38d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSceneNodeAnimatorFilter
 * Source file candidate: CustomSceneNodeAnimator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69071
 * Status: analysis listing
 */

002dc38c <_ZN29CustomSceneNodeAnimatorFilterD0Ev>:
  2dc38c:	b510      	push	{r4, lr}
  2dc38e:	4b05      	ldr	r3, [pc, #20]	(2dc3a4 <_ZN29CustomSceneNodeAnimatorFilterD0Ev+0x18>)
  2dc390:	4a05      	ldr	r2, [pc, #20]	(2dc3a8 <_ZN29CustomSceneNodeAnimatorFilterD0Ev+0x1c>)
  2dc392:	1c04      	adds	r4, r0, #0
  2dc394:	447b      	add	r3, pc
  2dc396:	589a      	ldr	r2, [r3, r2]
  2dc398:	3208      	adds	r2, #8
  2dc39a:	6002      	str	r2, [r0, #0]
  2dc39c:	f7a5 f842 	bl	281424 <_ZdlPv>
  2dc3a0:	1c20      	adds	r0, r4, #0
  2dc3a2:	bd10      	pop	{r4, pc}
  2dc3a4:	003977f0 	.word	0x003977f0
  2dc3a8:	00002b78 	.word	0x00002b78
