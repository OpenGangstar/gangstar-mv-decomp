/* _ZN14ScriptCommands17ActorStopShootingD0Ev
 * ScriptCommands::ActorStopShooting::~ActorStopShooting()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55079
 * Address: 0x002f97a5  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55079
 * Status: analysis listing
 */

002f97a4 <_ZN14ScriptCommands17ActorStopShootingD0Ev>:
  2f97a4:	b510      	push	{r4, lr}
  2f97a6:	4b0a      	ldr	r3, [pc, #40]	(2f97d0 <_ZN14ScriptCommands17ActorStopShootingD0Ev+0x2c>)
  2f97a8:	4a0a      	ldr	r2, [pc, #40]	(2f97d4 <_ZN14ScriptCommands17ActorStopShootingD0Ev+0x30>)
  2f97aa:	1c04      	adds	r4, r0, #0
  2f97ac:	447b      	add	r3, pc
  2f97ae:	589a      	ldr	r2, [r3, r2]
  2f97b0:	3208      	adds	r2, #8
  2f97b2:	6002      	str	r2, [r0, #0]
  2f97b4:	4a08      	ldr	r2, [pc, #32]	(2f97d8 <_ZN14ScriptCommands17ActorStopShootingD0Ev+0x34>)
  2f97b6:	589a      	ldr	r2, [r3, r2]
  2f97b8:	3208      	adds	r2, #8
  2f97ba:	6082      	str	r2, [r0, #8]
  2f97bc:	6940      	ldr	r0, [r0, #20]
  2f97be:	2800      	cmp	r0, #0
  2f97c0:	d001      	beq.n	2f97c6 <_ZN14ScriptCommands17ActorStopShootingD0Ev+0x22>
  2f97c2:	f787 fe29 	bl	281418 <_ZdaPv>
  2f97c6:	1c20      	adds	r0, r4, #0
  2f97c8:	f787 fe2c 	bl	281424 <_ZdlPv>
  2f97cc:	1c20      	adds	r0, r4, #0
  2f97ce:	bd10      	pop	{r4, pc}
  2f97d0:	0037a3d8 	.word	0x0037a3d8
  2f97d4:	00000f90 	.word	0x00000f90
  2f97d8:	000014a4 	.word	0x000014a4
