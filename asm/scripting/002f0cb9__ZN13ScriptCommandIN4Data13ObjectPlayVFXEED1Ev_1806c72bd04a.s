/* _ZN13ScriptCommandIN4Data13ObjectPlayVFXEED1Ev
 * ScriptCommand<Data::ObjectPlayVFX>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50199
 * Address: 0x002f0cb9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50199
 * Status: analysis listing
 */

002f0cb8 <_ZN13ScriptCommandIN4Data13ObjectPlayVFXEED1Ev>:
  2f0cb8:	b510      	push	{r4, lr}
  2f0cba:	4b09      	ldr	r3, [pc, #36]	(2f0ce0 <_ZN13ScriptCommandIN4Data13ObjectPlayVFXEED1Ev+0x28>)
  2f0cbc:	4a09      	ldr	r2, [pc, #36]	(2f0ce4 <_ZN13ScriptCommandIN4Data13ObjectPlayVFXEED1Ev+0x2c>)
  2f0cbe:	1c04      	adds	r4, r0, #0
  2f0cc0:	447b      	add	r3, pc
  2f0cc2:	589a      	ldr	r2, [r3, r2]
  2f0cc4:	3208      	adds	r2, #8
  2f0cc6:	6002      	str	r2, [r0, #0]
  2f0cc8:	4a07      	ldr	r2, [pc, #28]	(2f0ce8 <_ZN13ScriptCommandIN4Data13ObjectPlayVFXEED1Ev+0x30>)
  2f0cca:	589a      	ldr	r2, [r3, r2]
  2f0ccc:	3208      	adds	r2, #8
  2f0cce:	6082      	str	r2, [r0, #8]
  2f0cd0:	6980      	ldr	r0, [r0, #24]
  2f0cd2:	2800      	cmp	r0, #0
  2f0cd4:	d001      	beq.n	2f0cda <_ZN13ScriptCommandIN4Data13ObjectPlayVFXEED1Ev+0x22>
  2f0cd6:	f790 fb9f 	bl	281418 <_ZdaPv>
  2f0cda:	1c20      	adds	r0, r4, #0
  2f0cdc:	bd10      	pop	{r4, pc}
  2f0cde:	46c0      	nop			(mov r8, r8)
  2f0ce0:	00382ec4 	.word	0x00382ec4
  2f0ce4:	00002bdc 	.word	0x00002bdc
  2f0ce8:	000010e0 	.word	0x000010e0
