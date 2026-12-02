/* _ZN4Data17VehicleStartChaseD2Ev
 * Data::VehicleStartChase::~VehicleStartChase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58219
 * Address: 0x002efa7d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::VehicleStartChase
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58219
 * Status: analysis listing
 */

002efa7c <_ZN4Data17VehicleStartChaseD2Ev>:
  2efa7c:	b510      	push	{r4, lr}
  2efa7e:	4b09      	ldr	r3, [pc, #36]	(2efaa4 <_ZN4Data17VehicleStartChaseD2Ev+0x28>)
  2efa80:	4a09      	ldr	r2, [pc, #36]	(2efaa8 <_ZN4Data17VehicleStartChaseD2Ev+0x2c>)
  2efa82:	1c04      	adds	r4, r0, #0
  2efa84:	447b      	add	r3, pc
  2efa86:	589a      	ldr	r2, [r3, r2]
  2efa88:	3208      	adds	r2, #8
  2efa8a:	6002      	str	r2, [r0, #0]
  2efa8c:	68c0      	ldr	r0, [r0, #12]
  2efa8e:	2800      	cmp	r0, #0
  2efa90:	d001      	beq.n	2efa96 <_ZN4Data17VehicleStartChaseD2Ev+0x1a>
  2efa92:	f791 fcc1 	bl	281418 <_ZdaPv>
  2efa96:	6960      	ldr	r0, [r4, #20]
  2efa98:	2800      	cmp	r0, #0
  2efa9a:	d001      	beq.n	2efaa0 <_ZN4Data17VehicleStartChaseD2Ev+0x24>
  2efa9c:	f791 fcbc 	bl	281418 <_ZdaPv>
  2efaa0:	1c20      	adds	r0, r4, #0
  2efaa2:	bd10      	pop	{r4, pc}
  2efaa4:	00384100 	.word	0x00384100
  2efaa8:	00002dac 	.word	0x00002dac
