/* _ZN4Data15ActorFaceTargetD0Ev
 * Data::ActorFaceTarget::~ActorFaceTarget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66100
 * Address: 0x002f5655  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorFaceTarget
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66100
 * Status: analysis listing
 */

002f5654 <_ZN4Data15ActorFaceTargetD0Ev>:
  2f5654:	b510      	push	{r4, lr}
  2f5656:	4b08      	ldr	r3, [pc, #32]	(2f5678 <_ZN4Data15ActorFaceTargetD0Ev+0x24>)
  2f5658:	4a08      	ldr	r2, [pc, #32]	(2f567c <_ZN4Data15ActorFaceTargetD0Ev+0x28>)
  2f565a:	1c04      	adds	r4, r0, #0
  2f565c:	447b      	add	r3, pc
  2f565e:	589a      	ldr	r2, [r3, r2]
  2f5660:	3208      	adds	r2, #8
  2f5662:	6002      	str	r2, [r0, #0]
  2f5664:	6900      	ldr	r0, [r0, #16]
  2f5666:	2800      	cmp	r0, #0
  2f5668:	d001      	beq.n	2f566e <_ZN4Data15ActorFaceTargetD0Ev+0x1a>
  2f566a:	f78b fed5 	bl	281418 <_ZdaPv>
  2f566e:	1c20      	adds	r0, r4, #0
  2f5670:	f78b fed8 	bl	281424 <_ZdlPv>
  2f5674:	1c20      	adds	r0, r4, #0
  2f5676:	bd10      	pop	{r4, pc}
  2f5678:	0037e528 	.word	0x0037e528
  2f567c:	000009e8 	.word	0x000009e8
