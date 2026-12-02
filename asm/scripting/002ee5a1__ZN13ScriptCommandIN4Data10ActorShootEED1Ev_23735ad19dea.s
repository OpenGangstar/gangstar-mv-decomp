/* _ZN13ScriptCommandIN4Data10ActorShootEED1Ev
 * ScriptCommand<Data::ActorShoot>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47472
 * Address: 0x002ee5a1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47472
 * Status: analysis listing
 */

002ee5a0 <_ZN13ScriptCommandIN4Data10ActorShootEED1Ev>:
  2ee5a0:	b510      	push	{r4, lr}
  2ee5a2:	4b09      	ldr	r3, [pc, #36]	(2ee5c8 <_ZN13ScriptCommandIN4Data10ActorShootEED1Ev+0x28>)
  2ee5a4:	4a09      	ldr	r2, [pc, #36]	(2ee5cc <_ZN13ScriptCommandIN4Data10ActorShootEED1Ev+0x2c>)
  2ee5a6:	1c04      	adds	r4, r0, #0
  2ee5a8:	447b      	add	r3, pc
  2ee5aa:	589a      	ldr	r2, [r3, r2]
  2ee5ac:	3208      	adds	r2, #8
  2ee5ae:	6002      	str	r2, [r0, #0]
  2ee5b0:	4a07      	ldr	r2, [pc, #28]	(2ee5d0 <_ZN13ScriptCommandIN4Data10ActorShootEED1Ev+0x30>)
  2ee5b2:	589a      	ldr	r2, [r3, r2]
  2ee5b4:	3208      	adds	r2, #8
  2ee5b6:	6082      	str	r2, [r0, #8]
  2ee5b8:	6940      	ldr	r0, [r0, #20]
  2ee5ba:	2800      	cmp	r0, #0
  2ee5bc:	d001      	beq.n	2ee5c2 <_ZN13ScriptCommandIN4Data10ActorShootEED1Ev+0x22>
  2ee5be:	f792 ff2b 	bl	281418 <_ZdaPv>
  2ee5c2:	1c20      	adds	r0, r4, #0
  2ee5c4:	bd10      	pop	{r4, pc}
  2ee5c6:	46c0      	nop			(mov r8, r8)
  2ee5c8:	003855dc 	.word	0x003855dc
  2ee5cc:	000029b0 	.word	0x000029b0
  2ee5d0:	000024b0 	.word	0x000024b0
