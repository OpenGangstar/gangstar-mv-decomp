/* _ZN4Data18ActorAcquireTargetD0Ev
 * Data::ActorAcquireTarget::~ActorAcquireTarget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67016
 * Address: 0x002f5369  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorAcquireTarget
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67016
 * Status: analysis listing
 */

002f5368 <_ZN4Data18ActorAcquireTargetD0Ev>:
  2f5368:	b510      	push	{r4, lr}
  2f536a:	4b08      	ldr	r3, [pc, #32]	(2f538c <_ZN4Data18ActorAcquireTargetD0Ev+0x24>)
  2f536c:	4a08      	ldr	r2, [pc, #32]	(2f5390 <_ZN4Data18ActorAcquireTargetD0Ev+0x28>)
  2f536e:	1c04      	adds	r4, r0, #0
  2f5370:	447b      	add	r3, pc
  2f5372:	589a      	ldr	r2, [r3, r2]
  2f5374:	3208      	adds	r2, #8
  2f5376:	6002      	str	r2, [r0, #0]
  2f5378:	68c0      	ldr	r0, [r0, #12]
  2f537a:	2800      	cmp	r0, #0
  2f537c:	d001      	beq.n	2f5382 <_ZN4Data18ActorAcquireTargetD0Ev+0x1a>
  2f537e:	f78c f84b 	bl	281418 <_ZdaPv>
  2f5382:	1c20      	adds	r0, r4, #0
  2f5384:	f78c f84e 	bl	281424 <_ZdlPv>
  2f5388:	1c20      	adds	r0, r4, #0
  2f538a:	bd10      	pop	{r4, pc}
  2f538c:	0037e814 	.word	0x0037e814
  2f5390:	00003020 	.word	0x00003020
