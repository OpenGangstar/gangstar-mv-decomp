/* _ZN13ScriptCommandIN4Data14VehicleDestroyEED1Ev
 * ScriptCommand<Data::VehicleDestroy>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71831
 * Address: 0x002ef7b9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71831
 * Status: analysis listing
 */

002ef7b8 <_ZN13ScriptCommandIN4Data14VehicleDestroyEED1Ev>:
  2ef7b8:	b510      	push	{r4, lr}
  2ef7ba:	4b09      	ldr	r3, [pc, #36]	(2ef7e0 <_ZN13ScriptCommandIN4Data14VehicleDestroyEED1Ev+0x28>)
  2ef7bc:	4a09      	ldr	r2, [pc, #36]	(2ef7e4 <_ZN13ScriptCommandIN4Data14VehicleDestroyEED1Ev+0x2c>)
  2ef7be:	1c04      	adds	r4, r0, #0
  2ef7c0:	447b      	add	r3, pc
  2ef7c2:	589a      	ldr	r2, [r3, r2]
  2ef7c4:	3208      	adds	r2, #8
  2ef7c6:	6002      	str	r2, [r0, #0]
  2ef7c8:	4a07      	ldr	r2, [pc, #28]	(2ef7e8 <_ZN13ScriptCommandIN4Data14VehicleDestroyEED1Ev+0x30>)
  2ef7ca:	589a      	ldr	r2, [r3, r2]
  2ef7cc:	3208      	adds	r2, #8
  2ef7ce:	6082      	str	r2, [r0, #8]
  2ef7d0:	6940      	ldr	r0, [r0, #20]
  2ef7d2:	2800      	cmp	r0, #0
  2ef7d4:	d001      	beq.n	2ef7da <_ZN13ScriptCommandIN4Data14VehicleDestroyEED1Ev+0x22>
  2ef7d6:	f791 fe1f 	bl	281418 <_ZdaPv>
  2ef7da:	1c20      	adds	r0, r4, #0
  2ef7dc:	bd10      	pop	{r4, pc}
  2ef7de:	46c0      	nop			(mov r8, r8)
  2ef7e0:	003843c4 	.word	0x003843c4
  2ef7e4:	00003684 	.word	0x00003684
  2ef7e8:	00002e60 	.word	0x00002e60
