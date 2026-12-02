/* _ZN14ScriptCommands14VehicleDestroyD0Ev
 * ScriptCommands::VehicleDestroy::~VehicleDestroy()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49276
 * Address: 0x002f92e5  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49276
 * Status: analysis listing
 */

002f92e4 <_ZN14ScriptCommands14VehicleDestroyD0Ev>:
  2f92e4:	b510      	push	{r4, lr}
  2f92e6:	4b0a      	ldr	r3, [pc, #40]	(2f9310 <_ZN14ScriptCommands14VehicleDestroyD0Ev+0x2c>)
  2f92e8:	4a0a      	ldr	r2, [pc, #40]	(2f9314 <_ZN14ScriptCommands14VehicleDestroyD0Ev+0x30>)
  2f92ea:	1c04      	adds	r4, r0, #0
  2f92ec:	447b      	add	r3, pc
  2f92ee:	589a      	ldr	r2, [r3, r2]
  2f92f0:	3208      	adds	r2, #8
  2f92f2:	6002      	str	r2, [r0, #0]
  2f92f4:	4a08      	ldr	r2, [pc, #32]	(2f9318 <_ZN14ScriptCommands14VehicleDestroyD0Ev+0x34>)
  2f92f6:	589a      	ldr	r2, [r3, r2]
  2f92f8:	3208      	adds	r2, #8
  2f92fa:	6082      	str	r2, [r0, #8]
  2f92fc:	6940      	ldr	r0, [r0, #20]
  2f92fe:	2800      	cmp	r0, #0
  2f9300:	d001      	beq.n	2f9306 <_ZN14ScriptCommands14VehicleDestroyD0Ev+0x22>
  2f9302:	f788 f889 	bl	281418 <_ZdaPv>
  2f9306:	1c20      	adds	r0, r4, #0
  2f9308:	f788 f88c 	bl	281424 <_ZdlPv>
  2f930c:	1c20      	adds	r0, r4, #0
  2f930e:	bd10      	pop	{r4, pc}
  2f9310:	0037a898 	.word	0x0037a898
  2f9314:	00003684 	.word	0x00003684
  2f9318:	00002e60 	.word	0x00002e60
