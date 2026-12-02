/* _ZN14ScriptCommands12ActorDriveToD0Ev
 * ScriptCommands::ActorDriveTo::~ActorDriveTo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47386
 * Address: 0x002f52b1  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47386
 * Status: analysis listing
 */

002f52b0 <_ZN14ScriptCommands12ActorDriveToD0Ev>:
  2f52b0:	b510      	push	{r4, lr}
  2f52b2:	4b09      	ldr	r3, [pc, #36]	(2f52d8 <_ZN14ScriptCommands12ActorDriveToD0Ev+0x28>)
  2f52b4:	4a09      	ldr	r2, [pc, #36]	(2f52dc <_ZN14ScriptCommands12ActorDriveToD0Ev+0x2c>)
  2f52b6:	1c04      	adds	r4, r0, #0
  2f52b8:	447b      	add	r3, pc
  2f52ba:	589a      	ldr	r2, [r3, r2]
  2f52bc:	1c13      	adds	r3, r2, #0
  2f52be:	3308      	adds	r3, #8
  2f52c0:	323c      	adds	r2, #60
  2f52c2:	6003      	str	r3, [r0, #0]
  2f52c4:	6082      	str	r2, [r0, #8]
  2f52c6:	3008      	adds	r0, #8
  2f52c8:	f7f7 fba0 	bl	2eca0c <_ZN4Data12ActorDriveToD2Ev>
  2f52cc:	1c20      	adds	r0, r4, #0
  2f52ce:	f78c f8a9 	bl	281424 <_ZdlPv>
  2f52d2:	1c20      	adds	r0, r4, #0
  2f52d4:	bd10      	pop	{r4, pc}
  2f52d6:	46c0      	nop			(mov r8, r8)
  2f52d8:	0037e8cc 	.word	0x0037e8cc
  2f52dc:	0000235c 	.word	0x0000235c
