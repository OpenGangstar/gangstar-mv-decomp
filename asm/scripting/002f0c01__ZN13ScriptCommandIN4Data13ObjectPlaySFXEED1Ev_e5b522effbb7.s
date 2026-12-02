/* _ZN13ScriptCommandIN4Data13ObjectPlaySFXEED1Ev
 * ScriptCommand<Data::ObjectPlaySFX>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58331
 * Address: 0x002f0c01  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58331
 * Status: analysis listing
 */

002f0c00 <_ZN13ScriptCommandIN4Data13ObjectPlaySFXEED1Ev>:
  2f0c00:	b510      	push	{r4, lr}
  2f0c02:	4b09      	ldr	r3, [pc, #36]	(2f0c28 <_ZN13ScriptCommandIN4Data13ObjectPlaySFXEED1Ev+0x28>)
  2f0c04:	4a09      	ldr	r2, [pc, #36]	(2f0c2c <_ZN13ScriptCommandIN4Data13ObjectPlaySFXEED1Ev+0x2c>)
  2f0c06:	1c04      	adds	r4, r0, #0
  2f0c08:	447b      	add	r3, pc
  2f0c0a:	589a      	ldr	r2, [r3, r2]
  2f0c0c:	3208      	adds	r2, #8
  2f0c0e:	6002      	str	r2, [r0, #0]
  2f0c10:	4a07      	ldr	r2, [pc, #28]	(2f0c30 <_ZN13ScriptCommandIN4Data13ObjectPlaySFXEED1Ev+0x30>)
  2f0c12:	589a      	ldr	r2, [r3, r2]
  2f0c14:	3208      	adds	r2, #8
  2f0c16:	6082      	str	r2, [r0, #8]
  2f0c18:	6980      	ldr	r0, [r0, #24]
  2f0c1a:	2800      	cmp	r0, #0
  2f0c1c:	d001      	beq.n	2f0c22 <_ZN13ScriptCommandIN4Data13ObjectPlaySFXEED1Ev+0x22>
  2f0c1e:	f790 fbfb 	bl	281418 <_ZdaPv>
  2f0c22:	1c20      	adds	r0, r4, #0
  2f0c24:	bd10      	pop	{r4, pc}
  2f0c26:	46c0      	nop			(mov r8, r8)
  2f0c28:	00382f7c 	.word	0x00382f7c
  2f0c2c:	000026f8 	.word	0x000026f8
  2f0c30:	00001a8c 	.word	0x00001a8c
