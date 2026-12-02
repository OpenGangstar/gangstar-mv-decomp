/* _ZN13ScriptCommandIN4Data13VehicleBounceEED0Ev
 * ScriptCommand<Data::VehicleBounce>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61619
 * Address: 0x002f6909  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61619
 * Status: analysis listing
 */

002f6908 <_ZN13ScriptCommandIN4Data13VehicleBounceEED0Ev>:
  2f6908:	b510      	push	{r4, lr}
  2f690a:	4b0a      	ldr	r3, [pc, #40]	(2f6934 <_ZN13ScriptCommandIN4Data13VehicleBounceEED0Ev+0x2c>)
  2f690c:	4a0a      	ldr	r2, [pc, #40]	(2f6938 <_ZN13ScriptCommandIN4Data13VehicleBounceEED0Ev+0x30>)
  2f690e:	1c04      	adds	r4, r0, #0
  2f6910:	447b      	add	r3, pc
  2f6912:	589a      	ldr	r2, [r3, r2]
  2f6914:	3208      	adds	r2, #8
  2f6916:	6002      	str	r2, [r0, #0]
  2f6918:	4a08      	ldr	r2, [pc, #32]	(2f693c <_ZN13ScriptCommandIN4Data13VehicleBounceEED0Ev+0x34>)
  2f691a:	589a      	ldr	r2, [r3, r2]
  2f691c:	3208      	adds	r2, #8
  2f691e:	6082      	str	r2, [r0, #8]
  2f6920:	69c0      	ldr	r0, [r0, #28]
  2f6922:	2800      	cmp	r0, #0
  2f6924:	d001      	beq.n	2f692a <_ZN13ScriptCommandIN4Data13VehicleBounceEED0Ev+0x22>
  2f6926:	f78a fd77 	bl	281418 <_ZdaPv>
  2f692a:	1c20      	adds	r0, r4, #0
  2f692c:	f78a fd7a 	bl	281424 <_ZdlPv>
  2f6930:	1c20      	adds	r0, r4, #0
  2f6932:	bd10      	pop	{r4, pc}
  2f6934:	0037d274 	.word	0x0037d274
  2f6938:	0000234c 	.word	0x0000234c
  2f693c:	00001e6c 	.word	0x00001e6c
