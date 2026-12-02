/* _ZN4Data17ActorFollowTargetD0Ev
 * Data::ActorFollowTarget::~ActorFollowTarget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58225
 * Address: 0x002f56ad  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorFollowTarget
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58225
 * Status: analysis listing
 */

002f56ac <_ZN4Data17ActorFollowTargetD0Ev>:
  2f56ac:	b510      	push	{r4, lr}
  2f56ae:	4b08      	ldr	r3, [pc, #32]	(2f56d0 <_ZN4Data17ActorFollowTargetD0Ev+0x24>)
  2f56b0:	4a08      	ldr	r2, [pc, #32]	(2f56d4 <_ZN4Data17ActorFollowTargetD0Ev+0x28>)
  2f56b2:	1c04      	adds	r4, r0, #0
  2f56b4:	447b      	add	r3, pc
  2f56b6:	589a      	ldr	r2, [r3, r2]
  2f56b8:	3208      	adds	r2, #8
  2f56ba:	6002      	str	r2, [r0, #0]
  2f56bc:	68c0      	ldr	r0, [r0, #12]
  2f56be:	2800      	cmp	r0, #0
  2f56c0:	d001      	beq.n	2f56c6 <_ZN4Data17ActorFollowTargetD0Ev+0x1a>
  2f56c2:	f78b fea9 	bl	281418 <_ZdaPv>
  2f56c6:	1c20      	adds	r0, r4, #0
  2f56c8:	f78b feac 	bl	281424 <_ZdlPv>
  2f56cc:	1c20      	adds	r0, r4, #0
  2f56ce:	bd10      	pop	{r4, pc}
  2f56d0:	0037e4d0 	.word	0x0037e4d0
  2f56d4:	00001708 	.word	0x00001708
