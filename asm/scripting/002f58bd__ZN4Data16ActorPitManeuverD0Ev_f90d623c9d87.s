/* _ZN4Data16ActorPitManeuverD0Ev
 * Data::ActorPitManeuver::~ActorPitManeuver()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49387
 * Address: 0x002f58bd  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorPitManeuver
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49387
 * Status: analysis listing
 */

002f58bc <_ZN4Data16ActorPitManeuverD0Ev>:
  2f58bc:	b510      	push	{r4, lr}
  2f58be:	4b08      	ldr	r3, [pc, #32]	(2f58e0 <_ZN4Data16ActorPitManeuverD0Ev+0x24>)
  2f58c0:	4a08      	ldr	r2, [pc, #32]	(2f58e4 <_ZN4Data16ActorPitManeuverD0Ev+0x28>)
  2f58c2:	1c04      	adds	r4, r0, #0
  2f58c4:	447b      	add	r3, pc
  2f58c6:	589a      	ldr	r2, [r3, r2]
  2f58c8:	3208      	adds	r2, #8
  2f58ca:	6002      	str	r2, [r0, #0]
  2f58cc:	68c0      	ldr	r0, [r0, #12]
  2f58ce:	2800      	cmp	r0, #0
  2f58d0:	d001      	beq.n	2f58d6 <_ZN4Data16ActorPitManeuverD0Ev+0x1a>
  2f58d2:	f78b fda1 	bl	281418 <_ZdaPv>
  2f58d6:	1c20      	adds	r0, r4, #0
  2f58d8:	f78b fda4 	bl	281424 <_ZdlPv>
  2f58dc:	1c20      	adds	r0, r4, #0
  2f58de:	bd10      	pop	{r4, pc}
  2f58e0:	0037e2c0 	.word	0x0037e2c0
  2f58e4:	00001c0c 	.word	0x00001c0c
