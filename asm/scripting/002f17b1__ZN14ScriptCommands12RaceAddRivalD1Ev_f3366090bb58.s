/* _ZN14ScriptCommands12RaceAddRivalD1Ev
 * ScriptCommands::RaceAddRival::~RaceAddRival()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69122
 * Address: 0x002f17b1  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69122
 * Status: analysis listing
 */

002f17b0 <_ZN14ScriptCommands12RaceAddRivalD1Ev>:
  2f17b0:	b510      	push	{r4, lr}
  2f17b2:	4b07      	ldr	r3, [pc, #28]	(2f17d0 <_ZN14ScriptCommands12RaceAddRivalD1Ev+0x20>)
  2f17b4:	4a07      	ldr	r2, [pc, #28]	(2f17d4 <_ZN14ScriptCommands12RaceAddRivalD1Ev+0x24>)
  2f17b6:	1c04      	adds	r4, r0, #0
  2f17b8:	447b      	add	r3, pc
  2f17ba:	589a      	ldr	r2, [r3, r2]
  2f17bc:	1c13      	adds	r3, r2, #0
  2f17be:	3308      	adds	r3, #8
  2f17c0:	323c      	adds	r2, #60
  2f17c2:	6003      	str	r3, [r0, #0]
  2f17c4:	6082      	str	r2, [r0, #8]
  2f17c6:	3008      	adds	r0, #8
  2f17c8:	f7ff ffd0 	bl	2f176c <_ZN4Data12RaceAddRivalD2Ev>
  2f17cc:	1c20      	adds	r0, r4, #0
  2f17ce:	bd10      	pop	{r4, pc}
  2f17d0:	003823cc 	.word	0x003823cc
  2f17d4:	00000fc4 	.word	0x00000fc4
