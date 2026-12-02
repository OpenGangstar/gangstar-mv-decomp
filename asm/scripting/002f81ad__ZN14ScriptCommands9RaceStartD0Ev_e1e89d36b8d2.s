/* _ZN14ScriptCommands9RaceStartD0Ev
 * ScriptCommands::RaceStart::~RaceStart()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46679
 * Address: 0x002f81ad  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46679
 * Status: analysis listing
 */

002f81ac <_ZN14ScriptCommands9RaceStartD0Ev>:
  2f81ac:	b510      	push	{r4, lr}
  2f81ae:	4b0a      	ldr	r3, [pc, #40]	(2f81d8 <_ZN14ScriptCommands9RaceStartD0Ev+0x2c>)
  2f81b0:	4a0a      	ldr	r2, [pc, #40]	(2f81dc <_ZN14ScriptCommands9RaceStartD0Ev+0x30>)
  2f81b2:	1c04      	adds	r4, r0, #0
  2f81b4:	447b      	add	r3, pc
  2f81b6:	589a      	ldr	r2, [r3, r2]
  2f81b8:	3208      	adds	r2, #8
  2f81ba:	6002      	str	r2, [r0, #0]
  2f81bc:	4a08      	ldr	r2, [pc, #32]	(2f81e0 <_ZN14ScriptCommands9RaceStartD0Ev+0x34>)
  2f81be:	589a      	ldr	r2, [r3, r2]
  2f81c0:	3208      	adds	r2, #8
  2f81c2:	6082      	str	r2, [r0, #8]
  2f81c4:	6940      	ldr	r0, [r0, #20]
  2f81c6:	2800      	cmp	r0, #0
  2f81c8:	d001      	beq.n	2f81ce <_ZN14ScriptCommands9RaceStartD0Ev+0x22>
  2f81ca:	f789 f925 	bl	281418 <_ZdaPv>
  2f81ce:	1c20      	adds	r0, r4, #0
  2f81d0:	f789 f928 	bl	281424 <_ZdlPv>
  2f81d4:	1c20      	adds	r0, r4, #0
  2f81d6:	bd10      	pop	{r4, pc}
  2f81d8:	0037b9d0 	.word	0x0037b9d0
  2f81dc:	000032f0 	.word	0x000032f0
  2f81e0:	000013c8 	.word	0x000013c8
