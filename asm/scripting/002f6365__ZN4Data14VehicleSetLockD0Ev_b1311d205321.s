/* _ZN4Data14VehicleSetLockD0Ev
 * Data::VehicleSetLock::~VehicleSetLock()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63795
 * Address: 0x002f6365  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::VehicleSetLock
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63795
 * Status: analysis listing
 */

002f6364 <_ZN4Data14VehicleSetLockD0Ev>:
  2f6364:	b510      	push	{r4, lr}
  2f6366:	4b08      	ldr	r3, [pc, #32]	(2f6388 <_ZN4Data14VehicleSetLockD0Ev+0x24>)
  2f6368:	4a08      	ldr	r2, [pc, #32]	(2f638c <_ZN4Data14VehicleSetLockD0Ev+0x28>)
  2f636a:	1c04      	adds	r4, r0, #0
  2f636c:	447b      	add	r3, pc
  2f636e:	589a      	ldr	r2, [r3, r2]
  2f6370:	3208      	adds	r2, #8
  2f6372:	6002      	str	r2, [r0, #0]
  2f6374:	6900      	ldr	r0, [r0, #16]
  2f6376:	2800      	cmp	r0, #0
  2f6378:	d001      	beq.n	2f637e <_ZN4Data14VehicleSetLockD0Ev+0x1a>
  2f637a:	f78b f84d 	bl	281418 <_ZdaPv>
  2f637e:	1c20      	adds	r0, r4, #0
  2f6380:	f78b f850 	bl	281424 <_ZdlPv>
  2f6384:	1c20      	adds	r0, r4, #0
  2f6386:	bd10      	pop	{r4, pc}
  2f6388:	0037d818 	.word	0x0037d818
  2f638c:	000035c4 	.word	0x000035c4
