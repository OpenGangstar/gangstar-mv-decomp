/* _ZN14ScriptCommands10PropAttachD1Ev
 * ScriptCommands::PropAttach::~PropAttach()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57037
 * Address: 0x002f0e99  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57037
 * Status: analysis listing
 */

002f0e98 <_ZN14ScriptCommands10PropAttachD1Ev>:
  2f0e98:	b510      	push	{r4, lr}
  2f0e9a:	4b09      	ldr	r3, [pc, #36]	(2f0ec0 <_ZN14ScriptCommands10PropAttachD1Ev+0x28>)
  2f0e9c:	4a09      	ldr	r2, [pc, #36]	(2f0ec4 <_ZN14ScriptCommands10PropAttachD1Ev+0x2c>)
  2f0e9e:	1c04      	adds	r4, r0, #0
  2f0ea0:	447b      	add	r3, pc
  2f0ea2:	589a      	ldr	r2, [r3, r2]
  2f0ea4:	3208      	adds	r2, #8
  2f0ea6:	6002      	str	r2, [r0, #0]
  2f0ea8:	4a07      	ldr	r2, [pc, #28]	(2f0ec8 <_ZN14ScriptCommands10PropAttachD1Ev+0x30>)
  2f0eaa:	589a      	ldr	r2, [r3, r2]
  2f0eac:	3208      	adds	r2, #8
  2f0eae:	6082      	str	r2, [r0, #8]
  2f0eb0:	6980      	ldr	r0, [r0, #24]
  2f0eb2:	2800      	cmp	r0, #0
  2f0eb4:	d001      	beq.n	2f0eba <_ZN14ScriptCommands10PropAttachD1Ev+0x22>
  2f0eb6:	f790 faaf 	bl	281418 <_ZdaPv>
  2f0eba:	1c20      	adds	r0, r4, #0
  2f0ebc:	bd10      	pop	{r4, pc}
  2f0ebe:	46c0      	nop			(mov r8, r8)
  2f0ec0:	00382ce4 	.word	0x00382ce4
  2f0ec4:	00001dcc 	.word	0x00001dcc
  2f0ec8:	00003598 	.word	0x00003598
