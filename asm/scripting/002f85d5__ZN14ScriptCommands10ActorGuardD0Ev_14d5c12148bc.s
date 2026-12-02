/* _ZN14ScriptCommands10ActorGuardD0Ev
 * ScriptCommands::ActorGuard::~ActorGuard()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48735
 * Address: 0x002f85d5  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48735
 * Status: analysis listing
 */

002f85d4 <_ZN14ScriptCommands10ActorGuardD0Ev>:
  2f85d4:	b510      	push	{r4, lr}
  2f85d6:	4b0a      	ldr	r3, [pc, #40]	(2f8600 <_ZN14ScriptCommands10ActorGuardD0Ev+0x2c>)
  2f85d8:	4a0a      	ldr	r2, [pc, #40]	(2f8604 <_ZN14ScriptCommands10ActorGuardD0Ev+0x30>)
  2f85da:	1c04      	adds	r4, r0, #0
  2f85dc:	447b      	add	r3, pc
  2f85de:	589a      	ldr	r2, [r3, r2]
  2f85e0:	3208      	adds	r2, #8
  2f85e2:	6002      	str	r2, [r0, #0]
  2f85e4:	4a08      	ldr	r2, [pc, #32]	(2f8608 <_ZN14ScriptCommands10ActorGuardD0Ev+0x34>)
  2f85e6:	589a      	ldr	r2, [r3, r2]
  2f85e8:	3208      	adds	r2, #8
  2f85ea:	6082      	str	r2, [r0, #8]
  2f85ec:	6940      	ldr	r0, [r0, #20]
  2f85ee:	2800      	cmp	r0, #0
  2f85f0:	d001      	beq.n	2f85f6 <_ZN14ScriptCommands10ActorGuardD0Ev+0x22>
  2f85f2:	f788 ff11 	bl	281418 <_ZdaPv>
  2f85f6:	1c20      	adds	r0, r4, #0
  2f85f8:	f788 ff14 	bl	281424 <_ZdlPv>
  2f85fc:	1c20      	adds	r0, r4, #0
  2f85fe:	bd10      	pop	{r4, pc}
  2f8600:	0037b5a8 	.word	0x0037b5a8
  2f8604:	00001a1c 	.word	0x00001a1c
  2f8608:	00003538 	.word	0x00003538
