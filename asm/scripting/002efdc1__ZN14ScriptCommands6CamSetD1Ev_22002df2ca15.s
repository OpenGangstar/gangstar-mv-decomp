/* _ZN14ScriptCommands6CamSetD1Ev
 * ScriptCommands::CamSet::~CamSet()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67987
 * Address: 0x002efdc1  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67987
 * Status: analysis listing
 */

002efdc0 <_ZN14ScriptCommands6CamSetD1Ev>:
  2efdc0:	b510      	push	{r4, lr}
  2efdc2:	4b07      	ldr	r3, [pc, #28]	(2efde0 <_ZN14ScriptCommands6CamSetD1Ev+0x20>)
  2efdc4:	4a07      	ldr	r2, [pc, #28]	(2efde4 <_ZN14ScriptCommands6CamSetD1Ev+0x24>)
  2efdc6:	1c04      	adds	r4, r0, #0
  2efdc8:	447b      	add	r3, pc
  2efdca:	589a      	ldr	r2, [r3, r2]
  2efdcc:	1c13      	adds	r3, r2, #0
  2efdce:	3308      	adds	r3, #8
  2efdd0:	323c      	adds	r2, #60
  2efdd2:	6003      	str	r3, [r0, #0]
  2efdd4:	6082      	str	r2, [r0, #8]
  2efdd6:	3008      	adds	r0, #8
  2efdd8:	f7ff ffd0 	bl	2efd7c <_ZN4Data6CamSetD2Ev>
  2efddc:	1c20      	adds	r0, r4, #0
  2efdde:	bd10      	pop	{r4, pc}
  2efde0:	00383dbc 	.word	0x00383dbc
  2efde4:	00002118 	.word	0x00002118
