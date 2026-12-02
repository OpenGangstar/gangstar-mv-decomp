/* _ZN13ScriptCommandIN4Data26ObjectSetRandomDestinationEED0Ev
 * ScriptCommand<Data::ObjectSetRandomDestination>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50859
 * Address: 0x002f6b69  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50859
 * Status: analysis listing
 */

002f6b68 <_ZN13ScriptCommandIN4Data26ObjectSetRandomDestinationEED0Ev>:
  2f6b68:	b510      	push	{r4, lr}
  2f6b6a:	4b0a      	ldr	r3, [pc, #40]	(2f6b94 <_ZN13ScriptCommandIN4Data26ObjectSetRandomDestinationEED0Ev+0x2c>)
  2f6b6c:	4a0a      	ldr	r2, [pc, #40]	(2f6b98 <_ZN13ScriptCommandIN4Data26ObjectSetRandomDestinationEED0Ev+0x30>)
  2f6b6e:	1c04      	adds	r4, r0, #0
  2f6b70:	447b      	add	r3, pc
  2f6b72:	589a      	ldr	r2, [r3, r2]
  2f6b74:	3208      	adds	r2, #8
  2f6b76:	6002      	str	r2, [r0, #0]
  2f6b78:	4a08      	ldr	r2, [pc, #32]	(2f6b9c <_ZN13ScriptCommandIN4Data26ObjectSetRandomDestinationEED0Ev+0x34>)
  2f6b7a:	589a      	ldr	r2, [r3, r2]
  2f6b7c:	3208      	adds	r2, #8
  2f6b7e:	6082      	str	r2, [r0, #8]
  2f6b80:	6940      	ldr	r0, [r0, #20]
  2f6b82:	2800      	cmp	r0, #0
  2f6b84:	d001      	beq.n	2f6b8a <_ZN13ScriptCommandIN4Data26ObjectSetRandomDestinationEED0Ev+0x22>
  2f6b86:	f78a fc47 	bl	281418 <_ZdaPv>
  2f6b8a:	1c20      	adds	r0, r4, #0
  2f6b8c:	f78a fc4a 	bl	281424 <_ZdlPv>
  2f6b90:	1c20      	adds	r0, r4, #0
  2f6b92:	bd10      	pop	{r4, pc}
  2f6b94:	0037d014 	.word	0x0037d014
  2f6b98:	00001cf8 	.word	0x00001cf8
  2f6b9c:	00002970 	.word	0x00002970
