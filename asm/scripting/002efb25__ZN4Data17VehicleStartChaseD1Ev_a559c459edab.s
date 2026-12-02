/* _ZN4Data17VehicleStartChaseD1Ev
 * Data::VehicleStartChase::~VehicleStartChase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61682
 * Address: 0x002efb25  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::VehicleStartChase
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61682
 * Status: analysis listing
 */

002efb24 <_ZN4Data17VehicleStartChaseD1Ev>:
  2efb24:	b510      	push	{r4, lr}
  2efb26:	4b09      	ldr	r3, [pc, #36]	(2efb4c <_ZN4Data17VehicleStartChaseD1Ev+0x28>)
  2efb28:	4a09      	ldr	r2, [pc, #36]	(2efb50 <_ZN4Data17VehicleStartChaseD1Ev+0x2c>)
  2efb2a:	1c04      	adds	r4, r0, #0
  2efb2c:	447b      	add	r3, pc
  2efb2e:	589a      	ldr	r2, [r3, r2]
  2efb30:	3208      	adds	r2, #8
  2efb32:	6002      	str	r2, [r0, #0]
  2efb34:	68c0      	ldr	r0, [r0, #12]
  2efb36:	2800      	cmp	r0, #0
  2efb38:	d001      	beq.n	2efb3e <_ZN4Data17VehicleStartChaseD1Ev+0x1a>
  2efb3a:	f791 fc6d 	bl	281418 <_ZdaPv>
  2efb3e:	6960      	ldr	r0, [r4, #20]
  2efb40:	2800      	cmp	r0, #0
  2efb42:	d001      	beq.n	2efb48 <_ZN4Data17VehicleStartChaseD1Ev+0x24>
  2efb44:	f791 fc68 	bl	281418 <_ZdaPv>
  2efb48:	1c20      	adds	r0, r4, #0
  2efb4a:	bd10      	pop	{r4, pc}
  2efb4c:	00384058 	.word	0x00384058
  2efb50:	00002dac 	.word	0x00002dac
