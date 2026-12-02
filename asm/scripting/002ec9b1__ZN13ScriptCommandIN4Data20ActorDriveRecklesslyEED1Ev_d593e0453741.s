/* _ZN13ScriptCommandIN4Data20ActorDriveRecklesslyEED1Ev
 * ScriptCommand<Data::ActorDriveRecklessly>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48866
 * Address: 0x002ec9b1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48866
 * Status: analysis listing
 */

002ec9b0 <_ZN13ScriptCommandIN4Data20ActorDriveRecklesslyEED1Ev>:
  2ec9b0:	b510      	push	{r4, lr}
  2ec9b2:	4b09      	ldr	r3, [pc, #36]	(2ec9d8 <_ZN13ScriptCommandIN4Data20ActorDriveRecklesslyEED1Ev+0x28>)
  2ec9b4:	4a09      	ldr	r2, [pc, #36]	(2ec9dc <_ZN13ScriptCommandIN4Data20ActorDriveRecklesslyEED1Ev+0x2c>)
  2ec9b6:	1c04      	adds	r4, r0, #0
  2ec9b8:	447b      	add	r3, pc
  2ec9ba:	589a      	ldr	r2, [r3, r2]
  2ec9bc:	3208      	adds	r2, #8
  2ec9be:	6002      	str	r2, [r0, #0]
  2ec9c0:	4a07      	ldr	r2, [pc, #28]	(2ec9e0 <_ZN13ScriptCommandIN4Data20ActorDriveRecklesslyEED1Ev+0x30>)
  2ec9c2:	589a      	ldr	r2, [r3, r2]
  2ec9c4:	3208      	adds	r2, #8
  2ec9c6:	6082      	str	r2, [r0, #8]
  2ec9c8:	6980      	ldr	r0, [r0, #24]
  2ec9ca:	2800      	cmp	r0, #0
  2ec9cc:	d001      	beq.n	2ec9d2 <_ZN13ScriptCommandIN4Data20ActorDriveRecklesslyEED1Ev+0x22>
  2ec9ce:	f794 fd23 	bl	281418 <_ZdaPv>
  2ec9d2:	1c20      	adds	r0, r4, #0
  2ec9d4:	bd10      	pop	{r4, pc}
  2ec9d6:	46c0      	nop			(mov r8, r8)
  2ec9d8:	003871cc 	.word	0x003871cc
  2ec9dc:	00002d4c 	.word	0x00002d4c
  2ec9e0:	00002d54 	.word	0x00002d54
