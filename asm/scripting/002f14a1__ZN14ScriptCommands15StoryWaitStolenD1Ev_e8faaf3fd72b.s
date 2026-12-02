/* _ZN14ScriptCommands15StoryWaitStolenD1Ev
 * ScriptCommands::StoryWaitStolen::~StoryWaitStolen()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59473
 * Address: 0x002f14a1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59473
 * Status: analysis listing
 */

002f14a0 <_ZN14ScriptCommands15StoryWaitStolenD1Ev>:
  2f14a0:	b510      	push	{r4, lr}
  2f14a2:	4b09      	ldr	r3, [pc, #36]	(2f14c8 <_ZN14ScriptCommands15StoryWaitStolenD1Ev+0x28>)
  2f14a4:	4a09      	ldr	r2, [pc, #36]	(2f14cc <_ZN14ScriptCommands15StoryWaitStolenD1Ev+0x2c>)
  2f14a6:	1c04      	adds	r4, r0, #0
  2f14a8:	447b      	add	r3, pc
  2f14aa:	589a      	ldr	r2, [r3, r2]
  2f14ac:	3208      	adds	r2, #8
  2f14ae:	6002      	str	r2, [r0, #0]
  2f14b0:	4a07      	ldr	r2, [pc, #28]	(2f14d0 <_ZN14ScriptCommands15StoryWaitStolenD1Ev+0x30>)
  2f14b2:	589a      	ldr	r2, [r3, r2]
  2f14b4:	3208      	adds	r2, #8
  2f14b6:	6082      	str	r2, [r0, #8]
  2f14b8:	6940      	ldr	r0, [r0, #20]
  2f14ba:	2800      	cmp	r0, #0
  2f14bc:	d001      	beq.n	2f14c2 <_ZN14ScriptCommands15StoryWaitStolenD1Ev+0x22>
  2f14be:	f78f ffab 	bl	281418 <_ZdaPv>
  2f14c2:	1c20      	adds	r0, r4, #0
  2f14c4:	bd10      	pop	{r4, pc}
  2f14c6:	46c0      	nop			(mov r8, r8)
  2f14c8:	003826dc 	.word	0x003826dc
  2f14cc:	00001ca8 	.word	0x00001ca8
  2f14d0:	000029a0 	.word	0x000029a0
