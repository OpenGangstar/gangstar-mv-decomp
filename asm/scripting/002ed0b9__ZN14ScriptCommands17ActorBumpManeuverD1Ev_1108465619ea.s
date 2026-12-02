/* _ZN14ScriptCommands17ActorBumpManeuverD1Ev
 * ScriptCommands::ActorBumpManeuver::~ActorBumpManeuver()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69584
 * Address: 0x002ed0b9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69584
 * Status: analysis listing
 */

002ed0b8 <_ZN14ScriptCommands17ActorBumpManeuverD1Ev>:
  2ed0b8:	b510      	push	{r4, lr}
  2ed0ba:	4b09      	ldr	r3, [pc, #36]	(2ed0e0 <_ZN14ScriptCommands17ActorBumpManeuverD1Ev+0x28>)
  2ed0bc:	4a09      	ldr	r2, [pc, #36]	(2ed0e4 <_ZN14ScriptCommands17ActorBumpManeuverD1Ev+0x2c>)
  2ed0be:	1c04      	adds	r4, r0, #0
  2ed0c0:	447b      	add	r3, pc
  2ed0c2:	589a      	ldr	r2, [r3, r2]
  2ed0c4:	3208      	adds	r2, #8
  2ed0c6:	6002      	str	r2, [r0, #0]
  2ed0c8:	4a07      	ldr	r2, [pc, #28]	(2ed0e8 <_ZN14ScriptCommands17ActorBumpManeuverD1Ev+0x30>)
  2ed0ca:	589a      	ldr	r2, [r3, r2]
  2ed0cc:	3208      	adds	r2, #8
  2ed0ce:	6082      	str	r2, [r0, #8]
  2ed0d0:	6940      	ldr	r0, [r0, #20]
  2ed0d2:	2800      	cmp	r0, #0
  2ed0d4:	d001      	beq.n	2ed0da <_ZN14ScriptCommands17ActorBumpManeuverD1Ev+0x22>
  2ed0d6:	f794 f99f 	bl	281418 <_ZdaPv>
  2ed0da:	1c20      	adds	r0, r4, #0
  2ed0dc:	bd10      	pop	{r4, pc}
  2ed0de:	46c0      	nop			(mov r8, r8)
  2ed0e0:	00386ac4 	.word	0x00386ac4
  2ed0e4:	0000170c 	.word	0x0000170c
  2ed0e8:	00001a64 	.word	0x00001a64
