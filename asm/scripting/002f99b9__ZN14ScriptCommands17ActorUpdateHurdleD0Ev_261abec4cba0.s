/* _ZN14ScriptCommands17ActorUpdateHurdleD0Ev
 * ScriptCommands::ActorUpdateHurdle::~ActorUpdateHurdle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55517
 * Address: 0x002f99b9  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55517
 * Status: analysis listing
 */

002f99b8 <_ZN14ScriptCommands17ActorUpdateHurdleD0Ev>:
  2f99b8:	b510      	push	{r4, lr}
  2f99ba:	4b0a      	ldr	r3, [pc, #40]	(2f99e4 <_ZN14ScriptCommands17ActorUpdateHurdleD0Ev+0x2c>)
  2f99bc:	4a0a      	ldr	r2, [pc, #40]	(2f99e8 <_ZN14ScriptCommands17ActorUpdateHurdleD0Ev+0x30>)
  2f99be:	1c04      	adds	r4, r0, #0
  2f99c0:	447b      	add	r3, pc
  2f99c2:	589a      	ldr	r2, [r3, r2]
  2f99c4:	3208      	adds	r2, #8
  2f99c6:	6002      	str	r2, [r0, #0]
  2f99c8:	4a08      	ldr	r2, [pc, #32]	(2f99ec <_ZN14ScriptCommands17ActorUpdateHurdleD0Ev+0x34>)
  2f99ca:	589a      	ldr	r2, [r3, r2]
  2f99cc:	3208      	adds	r2, #8
  2f99ce:	6082      	str	r2, [r0, #8]
  2f99d0:	6940      	ldr	r0, [r0, #20]
  2f99d2:	2800      	cmp	r0, #0
  2f99d4:	d001      	beq.n	2f99da <_ZN14ScriptCommands17ActorUpdateHurdleD0Ev+0x22>
  2f99d6:	f787 fd1f 	bl	281418 <_ZdaPv>
  2f99da:	1c20      	adds	r0, r4, #0
  2f99dc:	f787 fd22 	bl	281424 <_ZdlPv>
  2f99e0:	1c20      	adds	r0, r4, #0
  2f99e2:	bd10      	pop	{r4, pc}
  2f99e4:	0037a1c4 	.word	0x0037a1c4
  2f99e8:	00001ee4 	.word	0x00001ee4
  2f99ec:	00001b28 	.word	0x00001b28
