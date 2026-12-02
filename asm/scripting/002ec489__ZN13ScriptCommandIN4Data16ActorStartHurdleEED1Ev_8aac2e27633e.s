/* _ZN13ScriptCommandIN4Data16ActorStartHurdleEED1Ev
 * ScriptCommand<Data::ActorStartHurdle>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65861
 * Address: 0x002ec489  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65861
 * Status: analysis listing
 */

002ec488 <_ZN13ScriptCommandIN4Data16ActorStartHurdleEED1Ev>:
  2ec488:	b510      	push	{r4, lr}
  2ec48a:	4b09      	ldr	r3, [pc, #36]	(2ec4b0 <_ZN13ScriptCommandIN4Data16ActorStartHurdleEED1Ev+0x28>)
  2ec48c:	4a09      	ldr	r2, [pc, #36]	(2ec4b4 <_ZN13ScriptCommandIN4Data16ActorStartHurdleEED1Ev+0x2c>)
  2ec48e:	1c04      	adds	r4, r0, #0
  2ec490:	447b      	add	r3, pc
  2ec492:	589a      	ldr	r2, [r3, r2]
  2ec494:	3208      	adds	r2, #8
  2ec496:	6002      	str	r2, [r0, #0]
  2ec498:	4a07      	ldr	r2, [pc, #28]	(2ec4b8 <_ZN13ScriptCommandIN4Data16ActorStartHurdleEED1Ev+0x30>)
  2ec49a:	589a      	ldr	r2, [r3, r2]
  2ec49c:	3208      	adds	r2, #8
  2ec49e:	6082      	str	r2, [r0, #8]
  2ec4a0:	6940      	ldr	r0, [r0, #20]
  2ec4a2:	2800      	cmp	r0, #0
  2ec4a4:	d001      	beq.n	2ec4aa <_ZN13ScriptCommandIN4Data16ActorStartHurdleEED1Ev+0x22>
  2ec4a6:	f794 ffb7 	bl	281418 <_ZdaPv>
  2ec4aa:	1c20      	adds	r0, r4, #0
  2ec4ac:	bd10      	pop	{r4, pc}
  2ec4ae:	46c0      	nop			(mov r8, r8)
  2ec4b0:	003876f4 	.word	0x003876f4
  2ec4b4:	00002028 	.word	0x00002028
  2ec4b8:	00001520 	.word	0x00001520
