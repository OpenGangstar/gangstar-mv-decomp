/* _ZN13ScriptCommandIN4Data13ObjectReleaseEED0Ev
 * ScriptCommand<Data::ObjectRelease>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59395
 * Address: 0x002f7f4d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59395
 * Status: analysis listing
 */

002f7f4c <_ZN13ScriptCommandIN4Data13ObjectReleaseEED0Ev>:
  2f7f4c:	b510      	push	{r4, lr}
  2f7f4e:	4b0a      	ldr	r3, [pc, #40]	(2f7f78 <_ZN13ScriptCommandIN4Data13ObjectReleaseEED0Ev+0x2c>)
  2f7f50:	4a0a      	ldr	r2, [pc, #40]	(2f7f7c <_ZN13ScriptCommandIN4Data13ObjectReleaseEED0Ev+0x30>)
  2f7f52:	1c04      	adds	r4, r0, #0
  2f7f54:	447b      	add	r3, pc
  2f7f56:	589a      	ldr	r2, [r3, r2]
  2f7f58:	3208      	adds	r2, #8
  2f7f5a:	6002      	str	r2, [r0, #0]
  2f7f5c:	4a08      	ldr	r2, [pc, #32]	(2f7f80 <_ZN13ScriptCommandIN4Data13ObjectReleaseEED0Ev+0x34>)
  2f7f5e:	589a      	ldr	r2, [r3, r2]
  2f7f60:	3208      	adds	r2, #8
  2f7f62:	6082      	str	r2, [r0, #8]
  2f7f64:	6940      	ldr	r0, [r0, #20]
  2f7f66:	2800      	cmp	r0, #0
  2f7f68:	d001      	beq.n	2f7f6e <_ZN13ScriptCommandIN4Data13ObjectReleaseEED0Ev+0x22>
  2f7f6a:	f789 fa55 	bl	281418 <_ZdaPv>
  2f7f6e:	1c20      	adds	r0, r4, #0
  2f7f70:	f789 fa58 	bl	281424 <_ZdlPv>
  2f7f74:	1c20      	adds	r0, r4, #0
  2f7f76:	bd10      	pop	{r4, pc}
  2f7f78:	0037bc30 	.word	0x0037bc30
  2f7f7c:	00001608 	.word	0x00001608
  2f7f80:	00002664 	.word	0x00002664
