/* _ZN14ScriptCommands13ActorCanFightD1Ev
 * ScriptCommands::ActorCanFight::~ActorCanFight()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69893
 * Address: 0x002ef6b9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69893
 * Status: analysis listing
 */

002ef6b8 <_ZN14ScriptCommands13ActorCanFightD1Ev>:
  2ef6b8:	b510      	push	{r4, lr}
  2ef6ba:	4b09      	ldr	r3, [pc, #36]	(2ef6e0 <_ZN14ScriptCommands13ActorCanFightD1Ev+0x28>)
  2ef6bc:	4a09      	ldr	r2, [pc, #36]	(2ef6e4 <_ZN14ScriptCommands13ActorCanFightD1Ev+0x2c>)
  2ef6be:	1c04      	adds	r4, r0, #0
  2ef6c0:	447b      	add	r3, pc
  2ef6c2:	589a      	ldr	r2, [r3, r2]
  2ef6c4:	3208      	adds	r2, #8
  2ef6c6:	6002      	str	r2, [r0, #0]
  2ef6c8:	4a07      	ldr	r2, [pc, #28]	(2ef6e8 <_ZN14ScriptCommands13ActorCanFightD1Ev+0x30>)
  2ef6ca:	589a      	ldr	r2, [r3, r2]
  2ef6cc:	3208      	adds	r2, #8
  2ef6ce:	6082      	str	r2, [r0, #8]
  2ef6d0:	6980      	ldr	r0, [r0, #24]
  2ef6d2:	2800      	cmp	r0, #0
  2ef6d4:	d001      	beq.n	2ef6da <_ZN14ScriptCommands13ActorCanFightD1Ev+0x22>
  2ef6d6:	f791 fe9f 	bl	281418 <_ZdaPv>
  2ef6da:	1c20      	adds	r0, r4, #0
  2ef6dc:	bd10      	pop	{r4, pc}
  2ef6de:	46c0      	nop			(mov r8, r8)
  2ef6e0:	003844c4 	.word	0x003844c4
  2ef6e4:	00000e18 	.word	0x00000e18
  2ef6e8:	00002630 	.word	0x00002630
