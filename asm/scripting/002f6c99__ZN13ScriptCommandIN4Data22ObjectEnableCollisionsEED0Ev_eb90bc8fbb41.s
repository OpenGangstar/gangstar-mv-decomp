/* _ZN13ScriptCommandIN4Data22ObjectEnableCollisionsEED0Ev
 * ScriptCommand<Data::ObjectEnableCollisions>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70993
 * Address: 0x002f6c99  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70993
 * Status: analysis listing
 */

002f6c98 <_ZN13ScriptCommandIN4Data22ObjectEnableCollisionsEED0Ev>:
  2f6c98:	b510      	push	{r4, lr}
  2f6c9a:	4b0a      	ldr	r3, [pc, #40]	(2f6cc4 <_ZN13ScriptCommandIN4Data22ObjectEnableCollisionsEED0Ev+0x2c>)
  2f6c9c:	4a0a      	ldr	r2, [pc, #40]	(2f6cc8 <_ZN13ScriptCommandIN4Data22ObjectEnableCollisionsEED0Ev+0x30>)
  2f6c9e:	1c04      	adds	r4, r0, #0
  2f6ca0:	447b      	add	r3, pc
  2f6ca2:	589a      	ldr	r2, [r3, r2]
  2f6ca4:	3208      	adds	r2, #8
  2f6ca6:	6002      	str	r2, [r0, #0]
  2f6ca8:	4a08      	ldr	r2, [pc, #32]	(2f6ccc <_ZN13ScriptCommandIN4Data22ObjectEnableCollisionsEED0Ev+0x34>)
  2f6caa:	589a      	ldr	r2, [r3, r2]
  2f6cac:	3208      	adds	r2, #8
  2f6cae:	6082      	str	r2, [r0, #8]
  2f6cb0:	6940      	ldr	r0, [r0, #20]
  2f6cb2:	2800      	cmp	r0, #0
  2f6cb4:	d001      	beq.n	2f6cba <_ZN13ScriptCommandIN4Data22ObjectEnableCollisionsEED0Ev+0x22>
  2f6cb6:	f78a fbaf 	bl	281418 <_ZdaPv>
  2f6cba:	1c20      	adds	r0, r4, #0
  2f6cbc:	f78a fbb2 	bl	281424 <_ZdlPv>
  2f6cc0:	1c20      	adds	r0, r4, #0
  2f6cc2:	bd10      	pop	{r4, pc}
  2f6cc4:	0037cee4 	.word	0x0037cee4
  2f6cc8:	00001550 	.word	0x00001550
  2f6ccc:	000005d8 	.word	0x000005d8
