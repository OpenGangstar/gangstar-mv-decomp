/* _ZN14ScriptCommands9RaceStartD1Ev
 * ScriptCommands::RaceStart::~RaceStart()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54960
 * Address: 0x002f16c9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54960
 * Status: analysis listing
 */

002f16c8 <_ZN14ScriptCommands9RaceStartD1Ev>:
  2f16c8:	b510      	push	{r4, lr}
  2f16ca:	4b09      	ldr	r3, [pc, #36]	(2f16f0 <_ZN14ScriptCommands9RaceStartD1Ev+0x28>)
  2f16cc:	4a09      	ldr	r2, [pc, #36]	(2f16f4 <_ZN14ScriptCommands9RaceStartD1Ev+0x2c>)
  2f16ce:	1c04      	adds	r4, r0, #0
  2f16d0:	447b      	add	r3, pc
  2f16d2:	589a      	ldr	r2, [r3, r2]
  2f16d4:	3208      	adds	r2, #8
  2f16d6:	6002      	str	r2, [r0, #0]
  2f16d8:	4a07      	ldr	r2, [pc, #28]	(2f16f8 <_ZN14ScriptCommands9RaceStartD1Ev+0x30>)
  2f16da:	589a      	ldr	r2, [r3, r2]
  2f16dc:	3208      	adds	r2, #8
  2f16de:	6082      	str	r2, [r0, #8]
  2f16e0:	6940      	ldr	r0, [r0, #20]
  2f16e2:	2800      	cmp	r0, #0
  2f16e4:	d001      	beq.n	2f16ea <_ZN14ScriptCommands9RaceStartD1Ev+0x22>
  2f16e6:	f78f fe97 	bl	281418 <_ZdaPv>
  2f16ea:	1c20      	adds	r0, r4, #0
  2f16ec:	bd10      	pop	{r4, pc}
  2f16ee:	46c0      	nop			(mov r8, r8)
  2f16f0:	003824b4 	.word	0x003824b4
  2f16f4:	000032f0 	.word	0x000032f0
  2f16f8:	000013c8 	.word	0x000013c8
