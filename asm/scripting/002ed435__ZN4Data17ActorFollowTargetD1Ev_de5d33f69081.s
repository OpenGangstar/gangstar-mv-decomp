/* _ZN4Data17ActorFollowTargetD1Ev
 * Data::ActorFollowTarget::~ActorFollowTarget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57013
 * Address: 0x002ed435  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorFollowTarget
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57013
 * Status: analysis listing
 */

002ed434 <_ZN4Data17ActorFollowTargetD1Ev>:
  2ed434:	b510      	push	{r4, lr}
  2ed436:	4b07      	ldr	r3, [pc, #28]	(2ed454 <_ZN4Data17ActorFollowTargetD1Ev+0x20>)
  2ed438:	4a07      	ldr	r2, [pc, #28]	(2ed458 <_ZN4Data17ActorFollowTargetD1Ev+0x24>)
  2ed43a:	1c04      	adds	r4, r0, #0
  2ed43c:	447b      	add	r3, pc
  2ed43e:	589a      	ldr	r2, [r3, r2]
  2ed440:	3208      	adds	r2, #8
  2ed442:	6002      	str	r2, [r0, #0]
  2ed444:	68c0      	ldr	r0, [r0, #12]
  2ed446:	2800      	cmp	r0, #0
  2ed448:	d001      	beq.n	2ed44e <_ZN4Data17ActorFollowTargetD1Ev+0x1a>
  2ed44a:	f793 ffe5 	bl	281418 <_ZdaPv>
  2ed44e:	1c20      	adds	r0, r4, #0
  2ed450:	bd10      	pop	{r4, pc}
  2ed452:	46c0      	nop			(mov r8, r8)
  2ed454:	00386748 	.word	0x00386748
  2ed458:	00001708 	.word	0x00001708
