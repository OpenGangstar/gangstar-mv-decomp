/* _ZN13ScriptCommandIN4Data6DialogEED0Ev
 * ScriptCommand<Data::Dialog>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57768
 * Address: 0x002f6a85  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57768
 * Status: analysis listing
 */

002f6a84 <_ZN13ScriptCommandIN4Data6DialogEED0Ev>:
  2f6a84:	b510      	push	{r4, lr}
  2f6a86:	4b0a      	ldr	r3, [pc, #40]	(2f6ab0 <_ZN13ScriptCommandIN4Data6DialogEED0Ev+0x2c>)
  2f6a88:	4a0a      	ldr	r2, [pc, #40]	(2f6ab4 <_ZN13ScriptCommandIN4Data6DialogEED0Ev+0x30>)
  2f6a8a:	1c04      	adds	r4, r0, #0
  2f6a8c:	447b      	add	r3, pc
  2f6a8e:	589a      	ldr	r2, [r3, r2]
  2f6a90:	3208      	adds	r2, #8
  2f6a92:	6002      	str	r2, [r0, #0]
  2f6a94:	4a08      	ldr	r2, [pc, #32]	(2f6ab8 <_ZN13ScriptCommandIN4Data6DialogEED0Ev+0x34>)
  2f6a96:	589a      	ldr	r2, [r3, r2]
  2f6a98:	3208      	adds	r2, #8
  2f6a9a:	6082      	str	r2, [r0, #8]
  2f6a9c:	69c0      	ldr	r0, [r0, #28]
  2f6a9e:	2800      	cmp	r0, #0
  2f6aa0:	d001      	beq.n	2f6aa6 <_ZN13ScriptCommandIN4Data6DialogEED0Ev+0x22>
  2f6aa2:	f78a fcb9 	bl	281418 <_ZdaPv>
  2f6aa6:	1c20      	adds	r0, r4, #0
  2f6aa8:	f78a fcbc 	bl	281424 <_ZdlPv>
  2f6aac:	1c20      	adds	r0, r4, #0
  2f6aae:	bd10      	pop	{r4, pc}
  2f6ab0:	0037d0f8 	.word	0x0037d0f8
  2f6ab4:	000008d0 	.word	0x000008d0
  2f6ab8:	00001ec0 	.word	0x00001ec0
