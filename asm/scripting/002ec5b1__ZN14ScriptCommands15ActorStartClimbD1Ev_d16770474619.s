/* _ZN14ScriptCommands15ActorStartClimbD1Ev
 * ScriptCommands::ActorStartClimb::~ActorStartClimb()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56819
 * Address: 0x002ec5b1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56819
 * Status: analysis listing
 */

002ec5b0 <_ZN14ScriptCommands15ActorStartClimbD1Ev>:
  2ec5b0:	b510      	push	{r4, lr}
  2ec5b2:	4b09      	ldr	r3, [pc, #36]	(2ec5d8 <_ZN14ScriptCommands15ActorStartClimbD1Ev+0x28>)
  2ec5b4:	4a09      	ldr	r2, [pc, #36]	(2ec5dc <_ZN14ScriptCommands15ActorStartClimbD1Ev+0x2c>)
  2ec5b6:	1c04      	adds	r4, r0, #0
  2ec5b8:	447b      	add	r3, pc
  2ec5ba:	589a      	ldr	r2, [r3, r2]
  2ec5bc:	3208      	adds	r2, #8
  2ec5be:	6002      	str	r2, [r0, #0]
  2ec5c0:	4a07      	ldr	r2, [pc, #28]	(2ec5e0 <_ZN14ScriptCommands15ActorStartClimbD1Ev+0x30>)
  2ec5c2:	589a      	ldr	r2, [r3, r2]
  2ec5c4:	3208      	adds	r2, #8
  2ec5c6:	6082      	str	r2, [r0, #8]
  2ec5c8:	6940      	ldr	r0, [r0, #20]
  2ec5ca:	2800      	cmp	r0, #0
  2ec5cc:	d001      	beq.n	2ec5d2 <_ZN14ScriptCommands15ActorStartClimbD1Ev+0x22>
  2ec5ce:	f794 ff23 	bl	281418 <_ZdaPv>
  2ec5d2:	1c20      	adds	r0, r4, #0
  2ec5d4:	bd10      	pop	{r4, pc}
  2ec5d6:	46c0      	nop			(mov r8, r8)
  2ec5d8:	003875cc 	.word	0x003875cc
  2ec5dc:	00002fc4 	.word	0x00002fc4
  2ec5e0:	00000a68 	.word	0x00000a68
