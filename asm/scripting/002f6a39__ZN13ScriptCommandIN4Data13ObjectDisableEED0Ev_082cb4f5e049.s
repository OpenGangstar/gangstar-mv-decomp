/* _ZN13ScriptCommandIN4Data13ObjectDisableEED0Ev
 * ScriptCommand<Data::ObjectDisable>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64652
 * Address: 0x002f6a39  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64652
 * Status: analysis listing
 */

002f6a38 <_ZN13ScriptCommandIN4Data13ObjectDisableEED0Ev>:
  2f6a38:	b510      	push	{r4, lr}
  2f6a3a:	4b0a      	ldr	r3, [pc, #40]	(2f6a64 <_ZN13ScriptCommandIN4Data13ObjectDisableEED0Ev+0x2c>)
  2f6a3c:	4a0a      	ldr	r2, [pc, #40]	(2f6a68 <_ZN13ScriptCommandIN4Data13ObjectDisableEED0Ev+0x30>)
  2f6a3e:	1c04      	adds	r4, r0, #0
  2f6a40:	447b      	add	r3, pc
  2f6a42:	589a      	ldr	r2, [r3, r2]
  2f6a44:	3208      	adds	r2, #8
  2f6a46:	6002      	str	r2, [r0, #0]
  2f6a48:	4a08      	ldr	r2, [pc, #32]	(2f6a6c <_ZN13ScriptCommandIN4Data13ObjectDisableEED0Ev+0x34>)
  2f6a4a:	589a      	ldr	r2, [r3, r2]
  2f6a4c:	3208      	adds	r2, #8
  2f6a4e:	6082      	str	r2, [r0, #8]
  2f6a50:	6940      	ldr	r0, [r0, #20]
  2f6a52:	2800      	cmp	r0, #0
  2f6a54:	d001      	beq.n	2f6a5a <_ZN13ScriptCommandIN4Data13ObjectDisableEED0Ev+0x22>
  2f6a56:	f78a fcdf 	bl	281418 <_ZdaPv>
  2f6a5a:	1c20      	adds	r0, r4, #0
  2f6a5c:	f78a fce2 	bl	281424 <_ZdlPv>
  2f6a60:	1c20      	adds	r0, r4, #0
  2f6a62:	bd10      	pop	{r4, pc}
  2f6a64:	0037d144 	.word	0x0037d144
  2f6a68:	000019d0 	.word	0x000019d0
  2f6a6c:	00002b44 	.word	0x00002b44
