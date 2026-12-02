/* _ZN13ScriptCommandIN4Data15VehicleSetSpeedEED1Ev
 * ScriptCommand<Data::VehicleSetSpeed>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51748
 * Address: 0x002ef949  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51748
 * Status: analysis listing
 */

002ef948 <_ZN13ScriptCommandIN4Data15VehicleSetSpeedEED1Ev>:
  2ef948:	b510      	push	{r4, lr}
  2ef94a:	4b09      	ldr	r3, [pc, #36]	(2ef970 <_ZN13ScriptCommandIN4Data15VehicleSetSpeedEED1Ev+0x28>)
  2ef94c:	4a09      	ldr	r2, [pc, #36]	(2ef974 <_ZN13ScriptCommandIN4Data15VehicleSetSpeedEED1Ev+0x2c>)
  2ef94e:	1c04      	adds	r4, r0, #0
  2ef950:	447b      	add	r3, pc
  2ef952:	589a      	ldr	r2, [r3, r2]
  2ef954:	3208      	adds	r2, #8
  2ef956:	6002      	str	r2, [r0, #0]
  2ef958:	4a07      	ldr	r2, [pc, #28]	(2ef978 <_ZN13ScriptCommandIN4Data15VehicleSetSpeedEED1Ev+0x30>)
  2ef95a:	589a      	ldr	r2, [r3, r2]
  2ef95c:	3208      	adds	r2, #8
  2ef95e:	6082      	str	r2, [r0, #8]
  2ef960:	6980      	ldr	r0, [r0, #24]
  2ef962:	2800      	cmp	r0, #0
  2ef964:	d001      	beq.n	2ef96a <_ZN13ScriptCommandIN4Data15VehicleSetSpeedEED1Ev+0x22>
  2ef966:	f791 fd57 	bl	281418 <_ZdaPv>
  2ef96a:	1c20      	adds	r0, r4, #0
  2ef96c:	bd10      	pop	{r4, pc}
  2ef96e:	46c0      	nop			(mov r8, r8)
  2ef970:	00384234 	.word	0x00384234
  2ef974:	00003300 	.word	0x00003300
  2ef978:	00001904 	.word	0x00001904
