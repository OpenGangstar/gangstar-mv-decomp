/* _ZN14ScriptCommands12PlayerSwitchD0Ev
 * ScriptCommands::PlayerSwitch::~PlayerSwitch()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59508
 * Address: 0x002f83c1  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59508
 * Status: analysis listing
 */

002f83c0 <_ZN14ScriptCommands12PlayerSwitchD0Ev>:
  2f83c0:	b510      	push	{r4, lr}
  2f83c2:	4b0a      	ldr	r3, [pc, #40]	(2f83ec <_ZN14ScriptCommands12PlayerSwitchD0Ev+0x2c>)
  2f83c4:	4a0a      	ldr	r2, [pc, #40]	(2f83f0 <_ZN14ScriptCommands12PlayerSwitchD0Ev+0x30>)
  2f83c6:	1c04      	adds	r4, r0, #0
  2f83c8:	447b      	add	r3, pc
  2f83ca:	589a      	ldr	r2, [r3, r2]
  2f83cc:	3208      	adds	r2, #8
  2f83ce:	6002      	str	r2, [r0, #0]
  2f83d0:	4a08      	ldr	r2, [pc, #32]	(2f83f4 <_ZN14ScriptCommands12PlayerSwitchD0Ev+0x34>)
  2f83d2:	589a      	ldr	r2, [r3, r2]
  2f83d4:	3208      	adds	r2, #8
  2f83d6:	6082      	str	r2, [r0, #8]
  2f83d8:	6940      	ldr	r0, [r0, #20]
  2f83da:	2800      	cmp	r0, #0
  2f83dc:	d001      	beq.n	2f83e2 <_ZN14ScriptCommands12PlayerSwitchD0Ev+0x22>
  2f83de:	f789 f81b 	bl	281418 <_ZdaPv>
  2f83e2:	1c20      	adds	r0, r4, #0
  2f83e4:	f789 f81e 	bl	281424 <_ZdlPv>
  2f83e8:	1c20      	adds	r0, r4, #0
  2f83ea:	bd10      	pop	{r4, pc}
  2f83ec:	0037b7bc 	.word	0x0037b7bc
  2f83f0:	0000321c 	.word	0x0000321c
  2f83f4:	000031f0 	.word	0x000031f0
