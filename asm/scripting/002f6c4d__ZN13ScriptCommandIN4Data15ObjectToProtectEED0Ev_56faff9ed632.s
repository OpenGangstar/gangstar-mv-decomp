/* _ZN13ScriptCommandIN4Data15ObjectToProtectEED0Ev
 * ScriptCommand<Data::ObjectToProtect>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53069
 * Address: 0x002f6c4d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53069
 * Status: analysis listing
 */

002f6c4c <_ZN13ScriptCommandIN4Data15ObjectToProtectEED0Ev>:
  2f6c4c:	b510      	push	{r4, lr}
  2f6c4e:	4b0a      	ldr	r3, [pc, #40]	(2f6c78 <_ZN13ScriptCommandIN4Data15ObjectToProtectEED0Ev+0x2c>)
  2f6c50:	4a0a      	ldr	r2, [pc, #40]	(2f6c7c <_ZN13ScriptCommandIN4Data15ObjectToProtectEED0Ev+0x30>)
  2f6c52:	1c04      	adds	r4, r0, #0
  2f6c54:	447b      	add	r3, pc
  2f6c56:	589a      	ldr	r2, [r3, r2]
  2f6c58:	3208      	adds	r2, #8
  2f6c5a:	6002      	str	r2, [r0, #0]
  2f6c5c:	4a08      	ldr	r2, [pc, #32]	(2f6c80 <_ZN13ScriptCommandIN4Data15ObjectToProtectEED0Ev+0x34>)
  2f6c5e:	589a      	ldr	r2, [r3, r2]
  2f6c60:	3208      	adds	r2, #8
  2f6c62:	6082      	str	r2, [r0, #8]
  2f6c64:	6980      	ldr	r0, [r0, #24]
  2f6c66:	2800      	cmp	r0, #0
  2f6c68:	d001      	beq.n	2f6c6e <_ZN13ScriptCommandIN4Data15ObjectToProtectEED0Ev+0x22>
  2f6c6a:	f78a fbd5 	bl	281418 <_ZdaPv>
  2f6c6e:	1c20      	adds	r0, r4, #0
  2f6c70:	f78a fbd8 	bl	281424 <_ZdlPv>
  2f6c74:	1c20      	adds	r0, r4, #0
  2f6c76:	bd10      	pop	{r4, pc}
  2f6c78:	0037cf30 	.word	0x0037cf30
  2f6c7c:	00001294 	.word	0x00001294
  2f6c80:	00001a6c 	.word	0x00001a6c
