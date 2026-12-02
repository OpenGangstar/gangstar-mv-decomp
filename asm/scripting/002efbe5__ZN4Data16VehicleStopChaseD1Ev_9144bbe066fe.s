/* _ZN4Data16VehicleStopChaseD1Ev
 * Data::VehicleStopChase::~VehicleStopChase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49335
 * Address: 0x002efbe5  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::VehicleStopChase
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49335
 * Status: analysis listing
 */

002efbe4 <_ZN4Data16VehicleStopChaseD1Ev>:
  2efbe4:	b510      	push	{r4, lr}
  2efbe6:	4b07      	ldr	r3, [pc, #28]	(2efc04 <_ZN4Data16VehicleStopChaseD1Ev+0x20>)
  2efbe8:	4a07      	ldr	r2, [pc, #28]	(2efc08 <_ZN4Data16VehicleStopChaseD1Ev+0x24>)
  2efbea:	1c04      	adds	r4, r0, #0
  2efbec:	447b      	add	r3, pc
  2efbee:	589a      	ldr	r2, [r3, r2]
  2efbf0:	3208      	adds	r2, #8
  2efbf2:	6002      	str	r2, [r0, #0]
  2efbf4:	68c0      	ldr	r0, [r0, #12]
  2efbf6:	2800      	cmp	r0, #0
  2efbf8:	d001      	beq.n	2efbfe <_ZN4Data16VehicleStopChaseD1Ev+0x1a>
  2efbfa:	f791 fc0d 	bl	281418 <_ZdaPv>
  2efbfe:	1c20      	adds	r0, r4, #0
  2efc00:	bd10      	pop	{r4, pc}
  2efc02:	46c0      	nop			(mov r8, r8)
  2efc04:	00383f98 	.word	0x00383f98
  2efc08:	000026b0 	.word	0x000026b0
