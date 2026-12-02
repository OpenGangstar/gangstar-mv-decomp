/* _ZN14ScriptCommands17ActorUpdateHurdleD1Ev
 * ScriptCommands::ActorUpdateHurdle::~ActorUpdateHurdle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57406
 * Address: 0x002ec4f9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57406
 * Status: analysis listing
 */

002ec4f8 <_ZN14ScriptCommands17ActorUpdateHurdleD1Ev>:
  2ec4f8:	b510      	push	{r4, lr}
  2ec4fa:	4b09      	ldr	r3, [pc, #36]	(2ec520 <_ZN14ScriptCommands17ActorUpdateHurdleD1Ev+0x28>)
  2ec4fc:	4a09      	ldr	r2, [pc, #36]	(2ec524 <_ZN14ScriptCommands17ActorUpdateHurdleD1Ev+0x2c>)
  2ec4fe:	1c04      	adds	r4, r0, #0
  2ec500:	447b      	add	r3, pc
  2ec502:	589a      	ldr	r2, [r3, r2]
  2ec504:	3208      	adds	r2, #8
  2ec506:	6002      	str	r2, [r0, #0]
  2ec508:	4a07      	ldr	r2, [pc, #28]	(2ec528 <_ZN14ScriptCommands17ActorUpdateHurdleD1Ev+0x30>)
  2ec50a:	589a      	ldr	r2, [r3, r2]
  2ec50c:	3208      	adds	r2, #8
  2ec50e:	6082      	str	r2, [r0, #8]
  2ec510:	6940      	ldr	r0, [r0, #20]
  2ec512:	2800      	cmp	r0, #0
  2ec514:	d001      	beq.n	2ec51a <_ZN14ScriptCommands17ActorUpdateHurdleD1Ev+0x22>
  2ec516:	f794 ff7f 	bl	281418 <_ZdaPv>
  2ec51a:	1c20      	adds	r0, r4, #0
  2ec51c:	bd10      	pop	{r4, pc}
  2ec51e:	46c0      	nop			(mov r8, r8)
  2ec520:	00387684 	.word	0x00387684
  2ec524:	00001ee4 	.word	0x00001ee4
  2ec528:	00001b28 	.word	0x00001b28
