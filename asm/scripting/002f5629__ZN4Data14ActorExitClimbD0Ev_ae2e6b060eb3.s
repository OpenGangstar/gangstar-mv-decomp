/* _ZN4Data14ActorExitClimbD0Ev
 * Data::ActorExitClimb::~ActorExitClimb()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71340
 * Address: 0x002f5629  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorExitClimb
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71340
 * Status: analysis listing
 */

002f5628 <_ZN4Data14ActorExitClimbD0Ev>:
  2f5628:	b510      	push	{r4, lr}
  2f562a:	4b08      	ldr	r3, [pc, #32]	(2f564c <_ZN4Data14ActorExitClimbD0Ev+0x24>)
  2f562c:	4a08      	ldr	r2, [pc, #32]	(2f5650 <_ZN4Data14ActorExitClimbD0Ev+0x28>)
  2f562e:	1c04      	adds	r4, r0, #0
  2f5630:	447b      	add	r3, pc
  2f5632:	589a      	ldr	r2, [r3, r2]
  2f5634:	3208      	adds	r2, #8
  2f5636:	6002      	str	r2, [r0, #0]
  2f5638:	68c0      	ldr	r0, [r0, #12]
  2f563a:	2800      	cmp	r0, #0
  2f563c:	d001      	beq.n	2f5642 <_ZN4Data14ActorExitClimbD0Ev+0x1a>
  2f563e:	f78b feeb 	bl	281418 <_ZdaPv>
  2f5642:	1c20      	adds	r0, r4, #0
  2f5644:	f78b feee 	bl	281424 <_ZdlPv>
  2f5648:	1c20      	adds	r0, r4, #0
  2f564a:	bd10      	pop	{r4, pc}
  2f564c:	0037e554 	.word	0x0037e554
  2f5650:	00000530 	.word	0x00000530
