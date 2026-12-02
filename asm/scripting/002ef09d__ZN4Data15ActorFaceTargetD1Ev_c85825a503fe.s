/* _ZN4Data15ActorFaceTargetD1Ev
 * Data::ActorFaceTarget::~ActorFaceTarget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58203
 * Address: 0x002ef09d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorFaceTarget
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58203
 * Status: analysis listing
 */

002ef09c <_ZN4Data15ActorFaceTargetD1Ev>:
  2ef09c:	b510      	push	{r4, lr}
  2ef09e:	4b07      	ldr	r3, [pc, #28]	(2ef0bc <_ZN4Data15ActorFaceTargetD1Ev+0x20>)
  2ef0a0:	4a07      	ldr	r2, [pc, #28]	(2ef0c0 <_ZN4Data15ActorFaceTargetD1Ev+0x24>)
  2ef0a2:	1c04      	adds	r4, r0, #0
  2ef0a4:	447b      	add	r3, pc
  2ef0a6:	589a      	ldr	r2, [r3, r2]
  2ef0a8:	3208      	adds	r2, #8
  2ef0aa:	6002      	str	r2, [r0, #0]
  2ef0ac:	6900      	ldr	r0, [r0, #16]
  2ef0ae:	2800      	cmp	r0, #0
  2ef0b0:	d001      	beq.n	2ef0b6 <_ZN4Data15ActorFaceTargetD1Ev+0x1a>
  2ef0b2:	f792 f9b1 	bl	281418 <_ZdaPv>
  2ef0b6:	1c20      	adds	r0, r4, #0
  2ef0b8:	bd10      	pop	{r4, pc}
  2ef0ba:	46c0      	nop			(mov r8, r8)
  2ef0bc:	00384ae0 	.word	0x00384ae0
  2ef0c0:	000009e8 	.word	0x000009e8
