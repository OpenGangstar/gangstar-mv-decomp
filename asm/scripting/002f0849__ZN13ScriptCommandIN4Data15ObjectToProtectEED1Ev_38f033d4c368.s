/* _ZN13ScriptCommandIN4Data15ObjectToProtectEED1Ev
 * ScriptCommand<Data::ObjectToProtect>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52220
 * Address: 0x002f0849  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52220
 * Status: analysis listing
 */

002f0848 <_ZN13ScriptCommandIN4Data15ObjectToProtectEED1Ev>:
  2f0848:	b510      	push	{r4, lr}
  2f084a:	4b09      	ldr	r3, [pc, #36]	(2f0870 <_ZN13ScriptCommandIN4Data15ObjectToProtectEED1Ev+0x28>)
  2f084c:	4a09      	ldr	r2, [pc, #36]	(2f0874 <_ZN13ScriptCommandIN4Data15ObjectToProtectEED1Ev+0x2c>)
  2f084e:	1c04      	adds	r4, r0, #0
  2f0850:	447b      	add	r3, pc
  2f0852:	589a      	ldr	r2, [r3, r2]
  2f0854:	3208      	adds	r2, #8
  2f0856:	6002      	str	r2, [r0, #0]
  2f0858:	4a07      	ldr	r2, [pc, #28]	(2f0878 <_ZN13ScriptCommandIN4Data15ObjectToProtectEED1Ev+0x30>)
  2f085a:	589a      	ldr	r2, [r3, r2]
  2f085c:	3208      	adds	r2, #8
  2f085e:	6082      	str	r2, [r0, #8]
  2f0860:	6980      	ldr	r0, [r0, #24]
  2f0862:	2800      	cmp	r0, #0
  2f0864:	d001      	beq.n	2f086a <_ZN13ScriptCommandIN4Data15ObjectToProtectEED1Ev+0x22>
  2f0866:	f790 fdd7 	bl	281418 <_ZdaPv>
  2f086a:	1c20      	adds	r0, r4, #0
  2f086c:	bd10      	pop	{r4, pc}
  2f086e:	46c0      	nop			(mov r8, r8)
  2f0870:	00383334 	.word	0x00383334
  2f0874:	00001294 	.word	0x00001294
  2f0878:	00001a6c 	.word	0x00001a6c
