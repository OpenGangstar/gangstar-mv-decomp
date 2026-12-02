/* _ZN14ScriptCommands9ActorGoToD1Ev
 * ScriptCommands::ActorGoTo::~ActorGoTo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57457
 * Address: 0x002ec389  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57457
 * Status: analysis listing
 */

002ec388 <_ZN14ScriptCommands9ActorGoToD1Ev>:
  2ec388:	b510      	push	{r4, lr}
  2ec38a:	4b09      	ldr	r3, [pc, #36]	(2ec3b0 <_ZN14ScriptCommands9ActorGoToD1Ev+0x28>)
  2ec38c:	4a09      	ldr	r2, [pc, #36]	(2ec3b4 <_ZN14ScriptCommands9ActorGoToD1Ev+0x2c>)
  2ec38e:	1c04      	adds	r4, r0, #0
  2ec390:	447b      	add	r3, pc
  2ec392:	589a      	ldr	r2, [r3, r2]
  2ec394:	3208      	adds	r2, #8
  2ec396:	6002      	str	r2, [r0, #0]
  2ec398:	4a07      	ldr	r2, [pc, #28]	(2ec3b8 <_ZN14ScriptCommands9ActorGoToD1Ev+0x30>)
  2ec39a:	589a      	ldr	r2, [r3, r2]
  2ec39c:	3208      	adds	r2, #8
  2ec39e:	6082      	str	r2, [r0, #8]
  2ec3a0:	6940      	ldr	r0, [r0, #20]
  2ec3a2:	2800      	cmp	r0, #0
  2ec3a4:	d001      	beq.n	2ec3aa <_ZN14ScriptCommands9ActorGoToD1Ev+0x22>
  2ec3a6:	f795 f837 	bl	281418 <_ZdaPv>
  2ec3aa:	1c20      	adds	r0, r4, #0
  2ec3ac:	bd10      	pop	{r4, pc}
  2ec3ae:	46c0      	nop			(mov r8, r8)
  2ec3b0:	003877f4 	.word	0x003877f4
  2ec3b4:	00000c40 	.word	0x00000c40
  2ec3b8:	00002488 	.word	0x00002488
