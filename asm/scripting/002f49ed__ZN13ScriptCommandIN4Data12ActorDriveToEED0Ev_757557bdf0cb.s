/* _ZN13ScriptCommandIN4Data12ActorDriveToEED0Ev
 * ScriptCommand<Data::ActorDriveTo>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56951
 * Address: 0x002f49ed  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56951
 * Status: analysis listing
 */

002f49ec <_ZN13ScriptCommandIN4Data12ActorDriveToEED0Ev>:
  2f49ec:	b510      	push	{r4, lr}
  2f49ee:	4b09      	ldr	r3, [pc, #36]	(2f4a14 <_ZN13ScriptCommandIN4Data12ActorDriveToEED0Ev+0x28>)
  2f49f0:	4a09      	ldr	r2, [pc, #36]	(2f4a18 <_ZN13ScriptCommandIN4Data12ActorDriveToEED0Ev+0x2c>)
  2f49f2:	1c04      	adds	r4, r0, #0
  2f49f4:	447b      	add	r3, pc
  2f49f6:	589a      	ldr	r2, [r3, r2]
  2f49f8:	1c13      	adds	r3, r2, #0
  2f49fa:	3308      	adds	r3, #8
  2f49fc:	323c      	adds	r2, #60
  2f49fe:	6003      	str	r3, [r0, #0]
  2f4a00:	6082      	str	r2, [r0, #8]
  2f4a02:	3008      	adds	r0, #8
  2f4a04:	f7f8 f802 	bl	2eca0c <_ZN4Data12ActorDriveToD2Ev>
  2f4a08:	1c20      	adds	r0, r4, #0
  2f4a0a:	f78c fd0b 	bl	281424 <_ZdlPv>
  2f4a0e:	1c20      	adds	r0, r4, #0
  2f4a10:	bd10      	pop	{r4, pc}
  2f4a12:	46c0      	nop			(mov r8, r8)
  2f4a14:	0037f190 	.word	0x0037f190
  2f4a18:	0000235c 	.word	0x0000235c
