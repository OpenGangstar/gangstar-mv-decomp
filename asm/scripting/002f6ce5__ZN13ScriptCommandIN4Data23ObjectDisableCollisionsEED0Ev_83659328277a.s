/* _ZN13ScriptCommandIN4Data23ObjectDisableCollisionsEED0Ev
 * ScriptCommand<Data::ObjectDisableCollisions>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54252
 * Address: 0x002f6ce5  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54252
 * Status: analysis listing
 */

002f6ce4 <_ZN13ScriptCommandIN4Data23ObjectDisableCollisionsEED0Ev>:
  2f6ce4:	b510      	push	{r4, lr}
  2f6ce6:	4b0a      	ldr	r3, [pc, #40]	(2f6d10 <_ZN13ScriptCommandIN4Data23ObjectDisableCollisionsEED0Ev+0x2c>)
  2f6ce8:	4a0a      	ldr	r2, [pc, #40]	(2f6d14 <_ZN13ScriptCommandIN4Data23ObjectDisableCollisionsEED0Ev+0x30>)
  2f6cea:	1c04      	adds	r4, r0, #0
  2f6cec:	447b      	add	r3, pc
  2f6cee:	589a      	ldr	r2, [r3, r2]
  2f6cf0:	3208      	adds	r2, #8
  2f6cf2:	6002      	str	r2, [r0, #0]
  2f6cf4:	4a08      	ldr	r2, [pc, #32]	(2f6d18 <_ZN13ScriptCommandIN4Data23ObjectDisableCollisionsEED0Ev+0x34>)
  2f6cf6:	589a      	ldr	r2, [r3, r2]
  2f6cf8:	3208      	adds	r2, #8
  2f6cfa:	6082      	str	r2, [r0, #8]
  2f6cfc:	6940      	ldr	r0, [r0, #20]
  2f6cfe:	2800      	cmp	r0, #0
  2f6d00:	d001      	beq.n	2f6d06 <_ZN13ScriptCommandIN4Data23ObjectDisableCollisionsEED0Ev+0x22>
  2f6d02:	f78a fb89 	bl	281418 <_ZdaPv>
  2f6d06:	1c20      	adds	r0, r4, #0
  2f6d08:	f78a fb8c 	bl	281424 <_ZdlPv>
  2f6d0c:	1c20      	adds	r0, r4, #0
  2f6d0e:	bd10      	pop	{r4, pc}
  2f6d10:	0037ce98 	.word	0x0037ce98
  2f6d14:	00001f34 	.word	0x00001f34
  2f6d18:	00003270 	.word	0x00003270
