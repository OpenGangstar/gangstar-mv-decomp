/* _ZN4Data17ActorArrestTargetD0Ev
 * Data::ActorArrestTarget::~ActorArrestTarget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68405
 * Address: 0x002f53ed  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorArrestTarget
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68405
 * Status: analysis listing
 */

002f53ec <_ZN4Data17ActorArrestTargetD0Ev>:
  2f53ec:	b510      	push	{r4, lr}
  2f53ee:	4b08      	ldr	r3, [pc, #32]	(2f5410 <_ZN4Data17ActorArrestTargetD0Ev+0x24>)
  2f53f0:	4a08      	ldr	r2, [pc, #32]	(2f5414 <_ZN4Data17ActorArrestTargetD0Ev+0x28>)
  2f53f2:	1c04      	adds	r4, r0, #0
  2f53f4:	447b      	add	r3, pc
  2f53f6:	589a      	ldr	r2, [r3, r2]
  2f53f8:	3208      	adds	r2, #8
  2f53fa:	6002      	str	r2, [r0, #0]
  2f53fc:	68c0      	ldr	r0, [r0, #12]
  2f53fe:	2800      	cmp	r0, #0
  2f5400:	d001      	beq.n	2f5406 <_ZN4Data17ActorArrestTargetD0Ev+0x1a>
  2f5402:	f78c f809 	bl	281418 <_ZdaPv>
  2f5406:	1c20      	adds	r0, r4, #0
  2f5408:	f78c f80c 	bl	281424 <_ZdlPv>
  2f540c:	1c20      	adds	r0, r4, #0
  2f540e:	bd10      	pop	{r4, pc}
  2f5410:	0037e790 	.word	0x0037e790
  2f5414:	00001ae0 	.word	0x00001ae0
