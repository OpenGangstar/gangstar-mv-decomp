/* _ZN13ScriptCommandIN4Data12ActorDriveToEED1Ev
 * ScriptCommand<Data::ActorDriveTo>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53588
 * Address: 0x002eca8d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53588
 * Status: analysis listing
 */

002eca8c <_ZN13ScriptCommandIN4Data12ActorDriveToEED1Ev>:
  2eca8c:	b510      	push	{r4, lr}
  2eca8e:	4b07      	ldr	r3, [pc, #28]	(2ecaac <_ZN13ScriptCommandIN4Data12ActorDriveToEED1Ev+0x20>)
  2eca90:	4a07      	ldr	r2, [pc, #28]	(2ecab0 <_ZN13ScriptCommandIN4Data12ActorDriveToEED1Ev+0x24>)
  2eca92:	1c04      	adds	r4, r0, #0
  2eca94:	447b      	add	r3, pc
  2eca96:	589a      	ldr	r2, [r3, r2]
  2eca98:	1c13      	adds	r3, r2, #0
  2eca9a:	3308      	adds	r3, #8
  2eca9c:	323c      	adds	r2, #60
  2eca9e:	6003      	str	r3, [r0, #0]
  2ecaa0:	6082      	str	r2, [r0, #8]
  2ecaa2:	3008      	adds	r0, #8
  2ecaa4:	f7ff ffb2 	bl	2eca0c <_ZN4Data12ActorDriveToD2Ev>
  2ecaa8:	1c20      	adds	r0, r4, #0
  2ecaaa:	bd10      	pop	{r4, pc}
  2ecaac:	003870f0 	.word	0x003870f0
  2ecab0:	0000235c 	.word	0x0000235c
