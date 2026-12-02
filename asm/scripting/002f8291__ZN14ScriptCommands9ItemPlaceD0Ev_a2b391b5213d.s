/* _ZN14ScriptCommands9ItemPlaceD0Ev
 * ScriptCommands::ItemPlace::~ItemPlace()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67805
 * Address: 0x002f8291  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67805
 * Status: analysis listing
 */

002f8290 <_ZN14ScriptCommands9ItemPlaceD0Ev>:
  2f8290:	b510      	push	{r4, lr}
  2f8292:	4b0a      	ldr	r3, [pc, #40]	(2f82bc <_ZN14ScriptCommands9ItemPlaceD0Ev+0x2c>)
  2f8294:	4a0a      	ldr	r2, [pc, #40]	(2f82c0 <_ZN14ScriptCommands9ItemPlaceD0Ev+0x30>)
  2f8296:	1c04      	adds	r4, r0, #0
  2f8298:	447b      	add	r3, pc
  2f829a:	589a      	ldr	r2, [r3, r2]
  2f829c:	3208      	adds	r2, #8
  2f829e:	6002      	str	r2, [r0, #0]
  2f82a0:	4a08      	ldr	r2, [pc, #32]	(2f82c4 <_ZN14ScriptCommands9ItemPlaceD0Ev+0x34>)
  2f82a2:	589a      	ldr	r2, [r3, r2]
  2f82a4:	3208      	adds	r2, #8
  2f82a6:	6082      	str	r2, [r0, #8]
  2f82a8:	6980      	ldr	r0, [r0, #24]
  2f82aa:	2800      	cmp	r0, #0
  2f82ac:	d001      	beq.n	2f82b2 <_ZN14ScriptCommands9ItemPlaceD0Ev+0x22>
  2f82ae:	f789 f8b3 	bl	281418 <_ZdaPv>
  2f82b2:	1c20      	adds	r0, r4, #0
  2f82b4:	f789 f8b6 	bl	281424 <_ZdlPv>
  2f82b8:	1c20      	adds	r0, r4, #0
  2f82ba:	bd10      	pop	{r4, pc}
  2f82bc:	0037b8ec 	.word	0x0037b8ec
  2f82c0:	00001db8 	.word	0x00001db8
  2f82c4:	00000570 	.word	0x00000570
