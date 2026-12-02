/* _ZN13ScriptCommandIN4Data14VehicleDriveToEED1Ev
 * ScriptCommand<Data::VehicleDriveTo>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52614
 * Address: 0x002ef895  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52614
 * Status: analysis listing
 */

002ef894 <_ZN13ScriptCommandIN4Data14VehicleDriveToEED1Ev>:
  2ef894:	b510      	push	{r4, lr}
  2ef896:	4b07      	ldr	r3, [pc, #28]	(2ef8b4 <_ZN13ScriptCommandIN4Data14VehicleDriveToEED1Ev+0x20>)
  2ef898:	4a07      	ldr	r2, [pc, #28]	(2ef8b8 <_ZN13ScriptCommandIN4Data14VehicleDriveToEED1Ev+0x24>)
  2ef89a:	1c04      	adds	r4, r0, #0
  2ef89c:	447b      	add	r3, pc
  2ef89e:	589a      	ldr	r2, [r3, r2]
  2ef8a0:	1c13      	adds	r3, r2, #0
  2ef8a2:	3308      	adds	r3, #8
  2ef8a4:	323c      	adds	r2, #60
  2ef8a6:	6003      	str	r3, [r0, #0]
  2ef8a8:	6082      	str	r2, [r0, #8]
  2ef8aa:	3008      	adds	r0, #8
  2ef8ac:	f7ff ffb2 	bl	2ef814 <_ZN4Data14VehicleDriveToD2Ev>
  2ef8b0:	1c20      	adds	r0, r4, #0
  2ef8b2:	bd10      	pop	{r4, pc}
  2ef8b4:	003842e8 	.word	0x003842e8
  2ef8b8:	00002b4c 	.word	0x00002b4c
