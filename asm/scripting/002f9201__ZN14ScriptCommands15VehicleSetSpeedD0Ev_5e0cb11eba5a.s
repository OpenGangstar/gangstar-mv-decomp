/* _ZN14ScriptCommands15VehicleSetSpeedD0Ev
 * ScriptCommands::VehicleSetSpeed::~VehicleSetSpeed()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51060
 * Address: 0x002f9201  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51060
 * Status: analysis listing
 */

002f9200 <_ZN14ScriptCommands15VehicleSetSpeedD0Ev>:
  2f9200:	b510      	push	{r4, lr}
  2f9202:	4b0a      	ldr	r3, [pc, #40]	(2f922c <_ZN14ScriptCommands15VehicleSetSpeedD0Ev+0x2c>)
  2f9204:	4a0a      	ldr	r2, [pc, #40]	(2f9230 <_ZN14ScriptCommands15VehicleSetSpeedD0Ev+0x30>)
  2f9206:	1c04      	adds	r4, r0, #0
  2f9208:	447b      	add	r3, pc
  2f920a:	589a      	ldr	r2, [r3, r2]
  2f920c:	3208      	adds	r2, #8
  2f920e:	6002      	str	r2, [r0, #0]
  2f9210:	4a08      	ldr	r2, [pc, #32]	(2f9234 <_ZN14ScriptCommands15VehicleSetSpeedD0Ev+0x34>)
  2f9212:	589a      	ldr	r2, [r3, r2]
  2f9214:	3208      	adds	r2, #8
  2f9216:	6082      	str	r2, [r0, #8]
  2f9218:	6980      	ldr	r0, [r0, #24]
  2f921a:	2800      	cmp	r0, #0
  2f921c:	d001      	beq.n	2f9222 <_ZN14ScriptCommands15VehicleSetSpeedD0Ev+0x22>
  2f921e:	f788 f8fb 	bl	281418 <_ZdaPv>
  2f9222:	1c20      	adds	r0, r4, #0
  2f9224:	f788 f8fe 	bl	281424 <_ZdlPv>
  2f9228:	1c20      	adds	r0, r4, #0
  2f922a:	bd10      	pop	{r4, pc}
  2f922c:	0037a97c 	.word	0x0037a97c
  2f9230:	00003300 	.word	0x00003300
  2f9234:	00001904 	.word	0x00001904
