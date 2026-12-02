/* _ZN14ScriptCommands12RaceAddRivalD0Ev
 * ScriptCommands::RaceAddRival::~RaceAddRival()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64593
 * Address: 0x002f4e2d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64593
 * Status: analysis listing
 */

002f4e2c <_ZN14ScriptCommands12RaceAddRivalD0Ev>:
  2f4e2c:	b510      	push	{r4, lr}
  2f4e2e:	4b09      	ldr	r3, [pc, #36]	(2f4e54 <_ZN14ScriptCommands12RaceAddRivalD0Ev+0x28>)
  2f4e30:	4a09      	ldr	r2, [pc, #36]	(2f4e58 <_ZN14ScriptCommands12RaceAddRivalD0Ev+0x2c>)
  2f4e32:	1c04      	adds	r4, r0, #0
  2f4e34:	447b      	add	r3, pc
  2f4e36:	589a      	ldr	r2, [r3, r2]
  2f4e38:	1c13      	adds	r3, r2, #0
  2f4e3a:	3308      	adds	r3, #8
  2f4e3c:	323c      	adds	r2, #60
  2f4e3e:	6003      	str	r3, [r0, #0]
  2f4e40:	6082      	str	r2, [r0, #8]
  2f4e42:	3008      	adds	r0, #8
  2f4e44:	f7fc fc92 	bl	2f176c <_ZN4Data12RaceAddRivalD2Ev>
  2f4e48:	1c20      	adds	r0, r4, #0
  2f4e4a:	f78c faeb 	bl	281424 <_ZdlPv>
  2f4e4e:	1c20      	adds	r0, r4, #0
  2f4e50:	bd10      	pop	{r4, pc}
  2f4e52:	46c0      	nop			(mov r8, r8)
  2f4e54:	0037ed50 	.word	0x0037ed50
  2f4e58:	00000fc4 	.word	0x00000fc4
