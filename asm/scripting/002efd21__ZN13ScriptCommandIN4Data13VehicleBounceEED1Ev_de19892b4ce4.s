/* _ZN13ScriptCommandIN4Data13VehicleBounceEED1Ev
 * ScriptCommand<Data::VehicleBounce>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52720
 * Address: 0x002efd21  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52720
 * Status: analysis listing
 */

002efd20 <_ZN13ScriptCommandIN4Data13VehicleBounceEED1Ev>:
  2efd20:	b510      	push	{r4, lr}
  2efd22:	4b09      	ldr	r3, [pc, #36]	(2efd48 <_ZN13ScriptCommandIN4Data13VehicleBounceEED1Ev+0x28>)
  2efd24:	4a09      	ldr	r2, [pc, #36]	(2efd4c <_ZN13ScriptCommandIN4Data13VehicleBounceEED1Ev+0x2c>)
  2efd26:	1c04      	adds	r4, r0, #0
  2efd28:	447b      	add	r3, pc
  2efd2a:	589a      	ldr	r2, [r3, r2]
  2efd2c:	3208      	adds	r2, #8
  2efd2e:	6002      	str	r2, [r0, #0]
  2efd30:	4a07      	ldr	r2, [pc, #28]	(2efd50 <_ZN13ScriptCommandIN4Data13VehicleBounceEED1Ev+0x30>)
  2efd32:	589a      	ldr	r2, [r3, r2]
  2efd34:	3208      	adds	r2, #8
  2efd36:	6082      	str	r2, [r0, #8]
  2efd38:	69c0      	ldr	r0, [r0, #28]
  2efd3a:	2800      	cmp	r0, #0
  2efd3c:	d001      	beq.n	2efd42 <_ZN13ScriptCommandIN4Data13VehicleBounceEED1Ev+0x22>
  2efd3e:	f791 fb6b 	bl	281418 <_ZdaPv>
  2efd42:	1c20      	adds	r0, r4, #0
  2efd44:	bd10      	pop	{r4, pc}
  2efd46:	46c0      	nop			(mov r8, r8)
  2efd48:	00383e5c 	.word	0x00383e5c
  2efd4c:	0000234c 	.word	0x0000234c
  2efd50:	00001e6c 	.word	0x00001e6c
