/* _ZN13ScriptCommandIN4Data14VehicleDriveToEED0Ev
 * ScriptCommand<Data::VehicleDriveTo>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60811
 * Address: 0x002f4b41  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60811
 * Status: analysis listing
 */

002f4b40 <_ZN13ScriptCommandIN4Data14VehicleDriveToEED0Ev>:
  2f4b40:	b510      	push	{r4, lr}
  2f4b42:	4b09      	ldr	r3, [pc, #36]	(2f4b68 <_ZN13ScriptCommandIN4Data14VehicleDriveToEED0Ev+0x28>)
  2f4b44:	4a09      	ldr	r2, [pc, #36]	(2f4b6c <_ZN13ScriptCommandIN4Data14VehicleDriveToEED0Ev+0x2c>)
  2f4b46:	1c04      	adds	r4, r0, #0
  2f4b48:	447b      	add	r3, pc
  2f4b4a:	589a      	ldr	r2, [r3, r2]
  2f4b4c:	1c13      	adds	r3, r2, #0
  2f4b4e:	3308      	adds	r3, #8
  2f4b50:	323c      	adds	r2, #60
  2f4b52:	6003      	str	r3, [r0, #0]
  2f4b54:	6082      	str	r2, [r0, #8]
  2f4b56:	3008      	adds	r0, #8
  2f4b58:	f7fa fe5c 	bl	2ef814 <_ZN4Data14VehicleDriveToD2Ev>
  2f4b5c:	1c20      	adds	r0, r4, #0
  2f4b5e:	f78c fc61 	bl	281424 <_ZdlPv>
  2f4b62:	1c20      	adds	r0, r4, #0
  2f4b64:	bd10      	pop	{r4, pc}
  2f4b66:	46c0      	nop			(mov r8, r8)
  2f4b68:	0037f03c 	.word	0x0037f03c
  2f4b6c:	00002b4c 	.word	0x00002b4c
