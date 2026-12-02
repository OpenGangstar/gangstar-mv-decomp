/* _ZN13ScriptCommandIN4Data6DialogEED1Ev
 * ScriptCommand<Data::Dialog>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62546
 * Address: 0x002eff69  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62546
 * Status: analysis listing
 */

002eff68 <_ZN13ScriptCommandIN4Data6DialogEED1Ev>:
  2eff68:	b510      	push	{r4, lr}
  2eff6a:	4b09      	ldr	r3, [pc, #36]	(2eff90 <_ZN13ScriptCommandIN4Data6DialogEED1Ev+0x28>)
  2eff6c:	4a09      	ldr	r2, [pc, #36]	(2eff94 <_ZN13ScriptCommandIN4Data6DialogEED1Ev+0x2c>)
  2eff6e:	1c04      	adds	r4, r0, #0
  2eff70:	447b      	add	r3, pc
  2eff72:	589a      	ldr	r2, [r3, r2]
  2eff74:	3208      	adds	r2, #8
  2eff76:	6002      	str	r2, [r0, #0]
  2eff78:	4a07      	ldr	r2, [pc, #28]	(2eff98 <_ZN13ScriptCommandIN4Data6DialogEED1Ev+0x30>)
  2eff7a:	589a      	ldr	r2, [r3, r2]
  2eff7c:	3208      	adds	r2, #8
  2eff7e:	6082      	str	r2, [r0, #8]
  2eff80:	69c0      	ldr	r0, [r0, #28]
  2eff82:	2800      	cmp	r0, #0
  2eff84:	d001      	beq.n	2eff8a <_ZN13ScriptCommandIN4Data6DialogEED1Ev+0x22>
  2eff86:	f791 fa47 	bl	281418 <_ZdaPv>
  2eff8a:	1c20      	adds	r0, r4, #0
  2eff8c:	bd10      	pop	{r4, pc}
  2eff8e:	46c0      	nop			(mov r8, r8)
  2eff90:	00383c14 	.word	0x00383c14
  2eff94:	000008d0 	.word	0x000008d0
  2eff98:	00001ec0 	.word	0x00001ec0
