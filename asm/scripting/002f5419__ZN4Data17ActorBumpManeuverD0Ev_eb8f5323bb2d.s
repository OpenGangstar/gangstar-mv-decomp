/* _ZN4Data17ActorBumpManeuverD0Ev
 * Data::ActorBumpManeuver::~ActorBumpManeuver()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57422
 * Address: 0x002f5419  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorBumpManeuver
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57422
 * Status: analysis listing
 */

002f5418 <_ZN4Data17ActorBumpManeuverD0Ev>:
  2f5418:	b510      	push	{r4, lr}
  2f541a:	4b08      	ldr	r3, [pc, #32]	(2f543c <_ZN4Data17ActorBumpManeuverD0Ev+0x24>)
  2f541c:	4a08      	ldr	r2, [pc, #32]	(2f5440 <_ZN4Data17ActorBumpManeuverD0Ev+0x28>)
  2f541e:	1c04      	adds	r4, r0, #0
  2f5420:	447b      	add	r3, pc
  2f5422:	589a      	ldr	r2, [r3, r2]
  2f5424:	3208      	adds	r2, #8
  2f5426:	6002      	str	r2, [r0, #0]
  2f5428:	68c0      	ldr	r0, [r0, #12]
  2f542a:	2800      	cmp	r0, #0
  2f542c:	d001      	beq.n	2f5432 <_ZN4Data17ActorBumpManeuverD0Ev+0x1a>
  2f542e:	f78b fff3 	bl	281418 <_ZdaPv>
  2f5432:	1c20      	adds	r0, r4, #0
  2f5434:	f78b fff6 	bl	281424 <_ZdlPv>
  2f5438:	1c20      	adds	r0, r4, #0
  2f543a:	bd10      	pop	{r4, pc}
  2f543c:	0037e764 	.word	0x0037e764
  2f5440:	00001a64 	.word	0x00001a64
