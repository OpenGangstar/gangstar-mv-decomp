/* _ZN14ScriptCommands10ActorGuardD1Ev
 * ScriptCommands::ActorGuard::~ActorGuard()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70481
 * Address: 0x002ef191  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70481
 * Status: analysis listing
 */

002ef190 <_ZN14ScriptCommands10ActorGuardD1Ev>:
  2ef190:	b510      	push	{r4, lr}
  2ef192:	4b09      	ldr	r3, [pc, #36]	(2ef1b8 <_ZN14ScriptCommands10ActorGuardD1Ev+0x28>)
  2ef194:	4a09      	ldr	r2, [pc, #36]	(2ef1bc <_ZN14ScriptCommands10ActorGuardD1Ev+0x2c>)
  2ef196:	1c04      	adds	r4, r0, #0
  2ef198:	447b      	add	r3, pc
  2ef19a:	589a      	ldr	r2, [r3, r2]
  2ef19c:	3208      	adds	r2, #8
  2ef19e:	6002      	str	r2, [r0, #0]
  2ef1a0:	4a07      	ldr	r2, [pc, #28]	(2ef1c0 <_ZN14ScriptCommands10ActorGuardD1Ev+0x30>)
  2ef1a2:	589a      	ldr	r2, [r3, r2]
  2ef1a4:	3208      	adds	r2, #8
  2ef1a6:	6082      	str	r2, [r0, #8]
  2ef1a8:	6940      	ldr	r0, [r0, #20]
  2ef1aa:	2800      	cmp	r0, #0
  2ef1ac:	d001      	beq.n	2ef1b2 <_ZN14ScriptCommands10ActorGuardD1Ev+0x22>
  2ef1ae:	f792 f933 	bl	281418 <_ZdaPv>
  2ef1b2:	1c20      	adds	r0, r4, #0
  2ef1b4:	bd10      	pop	{r4, pc}
  2ef1b6:	46c0      	nop			(mov r8, r8)
  2ef1b8:	003849ec 	.word	0x003849ec
  2ef1bc:	00001a1c 	.word	0x00001a1c
  2ef1c0:	00003538 	.word	0x00003538
