/* _ZN13ScriptCommandIN4Data13ObjectPlayVFXEED0Ev
 * ScriptCommand<Data::ObjectPlayVFX>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57338
 * Address: 0x002f7fe5  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57338
 * Status: analysis listing
 */

002f7fe4 <_ZN13ScriptCommandIN4Data13ObjectPlayVFXEED0Ev>:
  2f7fe4:	b510      	push	{r4, lr}
  2f7fe6:	4b0a      	ldr	r3, [pc, #40]	(2f8010 <_ZN13ScriptCommandIN4Data13ObjectPlayVFXEED0Ev+0x2c>)
  2f7fe8:	4a0a      	ldr	r2, [pc, #40]	(2f8014 <_ZN13ScriptCommandIN4Data13ObjectPlayVFXEED0Ev+0x30>)
  2f7fea:	1c04      	adds	r4, r0, #0
  2f7fec:	447b      	add	r3, pc
  2f7fee:	589a      	ldr	r2, [r3, r2]
  2f7ff0:	3208      	adds	r2, #8
  2f7ff2:	6002      	str	r2, [r0, #0]
  2f7ff4:	4a08      	ldr	r2, [pc, #32]	(2f8018 <_ZN13ScriptCommandIN4Data13ObjectPlayVFXEED0Ev+0x34>)
  2f7ff6:	589a      	ldr	r2, [r3, r2]
  2f7ff8:	3208      	adds	r2, #8
  2f7ffa:	6082      	str	r2, [r0, #8]
  2f7ffc:	6980      	ldr	r0, [r0, #24]
  2f7ffe:	2800      	cmp	r0, #0
  2f8000:	d001      	beq.n	2f8006 <_ZN13ScriptCommandIN4Data13ObjectPlayVFXEED0Ev+0x22>
  2f8002:	f789 fa09 	bl	281418 <_ZdaPv>
  2f8006:	1c20      	adds	r0, r4, #0
  2f8008:	f789 fa0c 	bl	281424 <_ZdlPv>
  2f800c:	1c20      	adds	r0, r4, #0
  2f800e:	bd10      	pop	{r4, pc}
  2f8010:	0037bb98 	.word	0x0037bb98
  2f8014:	00002bdc 	.word	0x00002bdc
  2f8018:	000010e0 	.word	0x000010e0
