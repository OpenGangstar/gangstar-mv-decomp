/* _ZN13ScriptCommandIN4Data13ObjectPlaySFXEED0Ev
 * ScriptCommand<Data::ObjectPlaySFX>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52479
 * Address: 0x002f7f99  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52479
 * Status: analysis listing
 */

002f7f98 <_ZN13ScriptCommandIN4Data13ObjectPlaySFXEED0Ev>:
  2f7f98:	b510      	push	{r4, lr}
  2f7f9a:	4b0a      	ldr	r3, [pc, #40]	(2f7fc4 <_ZN13ScriptCommandIN4Data13ObjectPlaySFXEED0Ev+0x2c>)
  2f7f9c:	4a0a      	ldr	r2, [pc, #40]	(2f7fc8 <_ZN13ScriptCommandIN4Data13ObjectPlaySFXEED0Ev+0x30>)
  2f7f9e:	1c04      	adds	r4, r0, #0
  2f7fa0:	447b      	add	r3, pc
  2f7fa2:	589a      	ldr	r2, [r3, r2]
  2f7fa4:	3208      	adds	r2, #8
  2f7fa6:	6002      	str	r2, [r0, #0]
  2f7fa8:	4a08      	ldr	r2, [pc, #32]	(2f7fcc <_ZN13ScriptCommandIN4Data13ObjectPlaySFXEED0Ev+0x34>)
  2f7faa:	589a      	ldr	r2, [r3, r2]
  2f7fac:	3208      	adds	r2, #8
  2f7fae:	6082      	str	r2, [r0, #8]
  2f7fb0:	6980      	ldr	r0, [r0, #24]
  2f7fb2:	2800      	cmp	r0, #0
  2f7fb4:	d001      	beq.n	2f7fba <_ZN13ScriptCommandIN4Data13ObjectPlaySFXEED0Ev+0x22>
  2f7fb6:	f789 fa2f 	bl	281418 <_ZdaPv>
  2f7fba:	1c20      	adds	r0, r4, #0
  2f7fbc:	f789 fa32 	bl	281424 <_ZdlPv>
  2f7fc0:	1c20      	adds	r0, r4, #0
  2f7fc2:	bd10      	pop	{r4, pc}
  2f7fc4:	0037bbe4 	.word	0x0037bbe4
  2f7fc8:	000026f8 	.word	0x000026f8
  2f7fcc:	00001a8c 	.word	0x00001a8c
