/* _ZN14ScriptCommands22ObjectEnableCollisionsD1Ev
 * ScriptCommands::ObjectEnableCollisions::~ObjectEnableCollisions()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62218
 * Address: 0x002f08b9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62218
 * Status: analysis listing
 */

002f08b8 <_ZN14ScriptCommands22ObjectEnableCollisionsD1Ev>:
  2f08b8:	b510      	push	{r4, lr}
  2f08ba:	4b09      	ldr	r3, [pc, #36]	(2f08e0 <_ZN14ScriptCommands22ObjectEnableCollisionsD1Ev+0x28>)
  2f08bc:	4a09      	ldr	r2, [pc, #36]	(2f08e4 <_ZN14ScriptCommands22ObjectEnableCollisionsD1Ev+0x2c>)
  2f08be:	1c04      	adds	r4, r0, #0
  2f08c0:	447b      	add	r3, pc
  2f08c2:	589a      	ldr	r2, [r3, r2]
  2f08c4:	3208      	adds	r2, #8
  2f08c6:	6002      	str	r2, [r0, #0]
  2f08c8:	4a07      	ldr	r2, [pc, #28]	(2f08e8 <_ZN14ScriptCommands22ObjectEnableCollisionsD1Ev+0x30>)
  2f08ca:	589a      	ldr	r2, [r3, r2]
  2f08cc:	3208      	adds	r2, #8
  2f08ce:	6082      	str	r2, [r0, #8]
  2f08d0:	6940      	ldr	r0, [r0, #20]
  2f08d2:	2800      	cmp	r0, #0
  2f08d4:	d001      	beq.n	2f08da <_ZN14ScriptCommands22ObjectEnableCollisionsD1Ev+0x22>
  2f08d6:	f790 fd9f 	bl	281418 <_ZdaPv>
  2f08da:	1c20      	adds	r0, r4, #0
  2f08dc:	bd10      	pop	{r4, pc}
  2f08de:	46c0      	nop			(mov r8, r8)
  2f08e0:	003832c4 	.word	0x003832c4
  2f08e4:	00001550 	.word	0x00001550
  2f08e8:	000005d8 	.word	0x000005d8
