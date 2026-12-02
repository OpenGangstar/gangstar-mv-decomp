/* _ZN13ScriptCommandIN4Data14VehicleSetLockEED0Ev
 * ScriptCommand<Data::VehicleSetLock>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63982
 * Address: 0x002f68bd  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63982
 * Status: analysis listing
 */

002f68bc <_ZN13ScriptCommandIN4Data14VehicleSetLockEED0Ev>:
  2f68bc:	b510      	push	{r4, lr}
  2f68be:	4b0a      	ldr	r3, [pc, #40]	(2f68e8 <_ZN13ScriptCommandIN4Data14VehicleSetLockEED0Ev+0x2c>)
  2f68c0:	4a0a      	ldr	r2, [pc, #40]	(2f68ec <_ZN13ScriptCommandIN4Data14VehicleSetLockEED0Ev+0x30>)
  2f68c2:	1c04      	adds	r4, r0, #0
  2f68c4:	447b      	add	r3, pc
  2f68c6:	589a      	ldr	r2, [r3, r2]
  2f68c8:	3208      	adds	r2, #8
  2f68ca:	6002      	str	r2, [r0, #0]
  2f68cc:	4a08      	ldr	r2, [pc, #32]	(2f68f0 <_ZN13ScriptCommandIN4Data14VehicleSetLockEED0Ev+0x34>)
  2f68ce:	589a      	ldr	r2, [r3, r2]
  2f68d0:	3208      	adds	r2, #8
  2f68d2:	6082      	str	r2, [r0, #8]
  2f68d4:	6980      	ldr	r0, [r0, #24]
  2f68d6:	2800      	cmp	r0, #0
  2f68d8:	d001      	beq.n	2f68de <_ZN13ScriptCommandIN4Data14VehicleSetLockEED0Ev+0x22>
  2f68da:	f78a fd9d 	bl	281418 <_ZdaPv>
  2f68de:	1c20      	adds	r0, r4, #0
  2f68e0:	f78a fda0 	bl	281424 <_ZdlPv>
  2f68e4:	1c20      	adds	r0, r4, #0
  2f68e6:	bd10      	pop	{r4, pc}
  2f68e8:	0037d2c0 	.word	0x0037d2c0
  2f68ec:	00001194 	.word	0x00001194
  2f68f0:	000035c4 	.word	0x000035c4
