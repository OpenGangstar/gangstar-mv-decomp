/* _ZN14ScriptCommands17ActorFollowTargetD1Ev
 * ScriptCommands::ActorFollowTarget::~ActorFollowTarget()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65091
 * Address: 0x002ed3b9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65091
 * Status: analysis listing
 */

002ed3b8 <_ZN14ScriptCommands17ActorFollowTargetD1Ev>:
  2ed3b8:	b510      	push	{r4, lr}
  2ed3ba:	4b09      	ldr	r3, [pc, #36]	(2ed3e0 <_ZN14ScriptCommands17ActorFollowTargetD1Ev+0x28>)
  2ed3bc:	4a09      	ldr	r2, [pc, #36]	(2ed3e4 <_ZN14ScriptCommands17ActorFollowTargetD1Ev+0x2c>)
  2ed3be:	1c04      	adds	r4, r0, #0
  2ed3c0:	447b      	add	r3, pc
  2ed3c2:	589a      	ldr	r2, [r3, r2]
  2ed3c4:	3208      	adds	r2, #8
  2ed3c6:	6002      	str	r2, [r0, #0]
  2ed3c8:	4a07      	ldr	r2, [pc, #28]	(2ed3e8 <_ZN14ScriptCommands17ActorFollowTargetD1Ev+0x30>)
  2ed3ca:	589a      	ldr	r2, [r3, r2]
  2ed3cc:	3208      	adds	r2, #8
  2ed3ce:	6082      	str	r2, [r0, #8]
  2ed3d0:	6940      	ldr	r0, [r0, #20]
  2ed3d2:	2800      	cmp	r0, #0
  2ed3d4:	d001      	beq.n	2ed3da <_ZN14ScriptCommands17ActorFollowTargetD1Ev+0x22>
  2ed3d6:	f794 f81f 	bl	281418 <_ZdaPv>
  2ed3da:	1c20      	adds	r0, r4, #0
  2ed3dc:	bd10      	pop	{r4, pc}
  2ed3de:	46c0      	nop			(mov r8, r8)
  2ed3e0:	003867c4 	.word	0x003867c4
  2ed3e4:	000025b4 	.word	0x000025b4
  2ed3e8:	00001708 	.word	0x00001708
