/* _ZN13ScriptCommandIN4Data14VehicleDestroyEED0Ev
 * ScriptCommand<Data::VehicleDestroy>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69636
 * Address: 0x002f7d39  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69636
 * Status: analysis listing
 */

002f7d38 <_ZN13ScriptCommandIN4Data14VehicleDestroyEED0Ev>:
  2f7d38:	b510      	push	{r4, lr}
  2f7d3a:	4b0a      	ldr	r3, [pc, #40]	(2f7d64 <_ZN13ScriptCommandIN4Data14VehicleDestroyEED0Ev+0x2c>)
  2f7d3c:	4a0a      	ldr	r2, [pc, #40]	(2f7d68 <_ZN13ScriptCommandIN4Data14VehicleDestroyEED0Ev+0x30>)
  2f7d3e:	1c04      	adds	r4, r0, #0
  2f7d40:	447b      	add	r3, pc
  2f7d42:	589a      	ldr	r2, [r3, r2]
  2f7d44:	3208      	adds	r2, #8
  2f7d46:	6002      	str	r2, [r0, #0]
  2f7d48:	4a08      	ldr	r2, [pc, #32]	(2f7d6c <_ZN13ScriptCommandIN4Data14VehicleDestroyEED0Ev+0x34>)
  2f7d4a:	589a      	ldr	r2, [r3, r2]
  2f7d4c:	3208      	adds	r2, #8
  2f7d4e:	6082      	str	r2, [r0, #8]
  2f7d50:	6940      	ldr	r0, [r0, #20]
  2f7d52:	2800      	cmp	r0, #0
  2f7d54:	d001      	beq.n	2f7d5a <_ZN13ScriptCommandIN4Data14VehicleDestroyEED0Ev+0x22>
  2f7d56:	f789 fb5f 	bl	281418 <_ZdaPv>
  2f7d5a:	1c20      	adds	r0, r4, #0
  2f7d5c:	f789 fb62 	bl	281424 <_ZdlPv>
  2f7d60:	1c20      	adds	r0, r4, #0
  2f7d62:	bd10      	pop	{r4, pc}
  2f7d64:	0037be44 	.word	0x0037be44
  2f7d68:	00003684 	.word	0x00003684
  2f7d6c:	00002e60 	.word	0x00002e60
