/* _ZN14ScriptCommands13ObjectSetPathD1Ev
 * ScriptCommands::ObjectSetPath::~ObjectSetPath()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54939
 * Address: 0x002f0b11  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54939
 * Status: analysis listing
 */

002f0b10 <_ZN14ScriptCommands13ObjectSetPathD1Ev>:
  2f0b10:	b510      	push	{r4, lr}
  2f0b12:	4b07      	ldr	r3, [pc, #28]	(2f0b30 <_ZN14ScriptCommands13ObjectSetPathD1Ev+0x20>)
  2f0b14:	4a07      	ldr	r2, [pc, #28]	(2f0b34 <_ZN14ScriptCommands13ObjectSetPathD1Ev+0x24>)
  2f0b16:	1c04      	adds	r4, r0, #0
  2f0b18:	447b      	add	r3, pc
  2f0b1a:	589a      	ldr	r2, [r3, r2]
  2f0b1c:	1c13      	adds	r3, r2, #0
  2f0b1e:	3308      	adds	r3, #8
  2f0b20:	323c      	adds	r2, #60
  2f0b22:	6003      	str	r3, [r0, #0]
  2f0b24:	6082      	str	r2, [r0, #8]
  2f0b26:	3008      	adds	r0, #8
  2f0b28:	f7ff ffd0 	bl	2f0acc <_ZN4Data13ObjectSetPathD2Ev>
  2f0b2c:	1c20      	adds	r0, r4, #0
  2f0b2e:	bd10      	pop	{r4, pc}
  2f0b30:	0038306c 	.word	0x0038306c
  2f0b34:	00000da4 	.word	0x00000da4
