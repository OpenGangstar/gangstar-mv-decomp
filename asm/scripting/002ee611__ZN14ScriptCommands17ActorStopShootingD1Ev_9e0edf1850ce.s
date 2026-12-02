/* _ZN14ScriptCommands17ActorStopShootingD1Ev
 * ScriptCommands::ActorStopShooting::~ActorStopShooting()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59253
 * Address: 0x002ee611  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59253
 * Status: analysis listing
 */

002ee610 <_ZN14ScriptCommands17ActorStopShootingD1Ev>:
  2ee610:	b510      	push	{r4, lr}
  2ee612:	4b09      	ldr	r3, [pc, #36]	(2ee638 <_ZN14ScriptCommands17ActorStopShootingD1Ev+0x28>)
  2ee614:	4a09      	ldr	r2, [pc, #36]	(2ee63c <_ZN14ScriptCommands17ActorStopShootingD1Ev+0x2c>)
  2ee616:	1c04      	adds	r4, r0, #0
  2ee618:	447b      	add	r3, pc
  2ee61a:	589a      	ldr	r2, [r3, r2]
  2ee61c:	3208      	adds	r2, #8
  2ee61e:	6002      	str	r2, [r0, #0]
  2ee620:	4a07      	ldr	r2, [pc, #28]	(2ee640 <_ZN14ScriptCommands17ActorStopShootingD1Ev+0x30>)
  2ee622:	589a      	ldr	r2, [r3, r2]
  2ee624:	3208      	adds	r2, #8
  2ee626:	6082      	str	r2, [r0, #8]
  2ee628:	6940      	ldr	r0, [r0, #20]
  2ee62a:	2800      	cmp	r0, #0
  2ee62c:	d001      	beq.n	2ee632 <_ZN14ScriptCommands17ActorStopShootingD1Ev+0x22>
  2ee62e:	f792 fef3 	bl	281418 <_ZdaPv>
  2ee632:	1c20      	adds	r0, r4, #0
  2ee634:	bd10      	pop	{r4, pc}
  2ee636:	46c0      	nop			(mov r8, r8)
  2ee638:	0038556c 	.word	0x0038556c
  2ee63c:	00000f90 	.word	0x00000f90
  2ee640:	000014a4 	.word	0x000014a4
