/* _ZN13ScriptCommandIN4Data9ActorGoToEED1Ev
 * ScriptCommand<Data::ActorGoTo>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56024
 * Address: 0x002ec3d1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56024
 * Status: analysis listing
 */

002ec3d0 <_ZN13ScriptCommandIN4Data9ActorGoToEED1Ev>:
  2ec3d0:	b510      	push	{r4, lr}
  2ec3d2:	4b09      	ldr	r3, [pc, #36]	(2ec3f8 <_ZN13ScriptCommandIN4Data9ActorGoToEED1Ev+0x28>)
  2ec3d4:	4a09      	ldr	r2, [pc, #36]	(2ec3fc <_ZN13ScriptCommandIN4Data9ActorGoToEED1Ev+0x2c>)
  2ec3d6:	1c04      	adds	r4, r0, #0
  2ec3d8:	447b      	add	r3, pc
  2ec3da:	589a      	ldr	r2, [r3, r2]
  2ec3dc:	3208      	adds	r2, #8
  2ec3de:	6002      	str	r2, [r0, #0]
  2ec3e0:	4a07      	ldr	r2, [pc, #28]	(2ec400 <_ZN13ScriptCommandIN4Data9ActorGoToEED1Ev+0x30>)
  2ec3e2:	589a      	ldr	r2, [r3, r2]
  2ec3e4:	3208      	adds	r2, #8
  2ec3e6:	6082      	str	r2, [r0, #8]
  2ec3e8:	6940      	ldr	r0, [r0, #20]
  2ec3ea:	2800      	cmp	r0, #0
  2ec3ec:	d001      	beq.n	2ec3f2 <_ZN13ScriptCommandIN4Data9ActorGoToEED1Ev+0x22>
  2ec3ee:	f795 f813 	bl	281418 <_ZdaPv>
  2ec3f2:	1c20      	adds	r0, r4, #0
  2ec3f4:	bd10      	pop	{r4, pc}
  2ec3f6:	46c0      	nop			(mov r8, r8)
  2ec3f8:	003877ac 	.word	0x003877ac
  2ec3fc:	00000c40 	.word	0x00000c40
  2ec400:	00002488 	.word	0x00002488
