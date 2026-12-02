/* _ZN13ScriptCommandIN4Data17ObjectApplyDamageEED0Ev
 * ScriptCommand<Data::ObjectApplyDamage>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66793
 * Address: 0x002f6d31  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66793
 * Status: analysis listing
 */

002f6d30 <_ZN13ScriptCommandIN4Data17ObjectApplyDamageEED0Ev>:
  2f6d30:	b510      	push	{r4, lr}
  2f6d32:	4b0a      	ldr	r3, [pc, #40]	(2f6d5c <_ZN13ScriptCommandIN4Data17ObjectApplyDamageEED0Ev+0x2c>)
  2f6d34:	4a0a      	ldr	r2, [pc, #40]	(2f6d60 <_ZN13ScriptCommandIN4Data17ObjectApplyDamageEED0Ev+0x30>)
  2f6d36:	1c04      	adds	r4, r0, #0
  2f6d38:	447b      	add	r3, pc
  2f6d3a:	589a      	ldr	r2, [r3, r2]
  2f6d3c:	3208      	adds	r2, #8
  2f6d3e:	6002      	str	r2, [r0, #0]
  2f6d40:	4a08      	ldr	r2, [pc, #32]	(2f6d64 <_ZN13ScriptCommandIN4Data17ObjectApplyDamageEED0Ev+0x34>)
  2f6d42:	589a      	ldr	r2, [r3, r2]
  2f6d44:	3208      	adds	r2, #8
  2f6d46:	6082      	str	r2, [r0, #8]
  2f6d48:	69c0      	ldr	r0, [r0, #28]
  2f6d4a:	2800      	cmp	r0, #0
  2f6d4c:	d001      	beq.n	2f6d52 <_ZN13ScriptCommandIN4Data17ObjectApplyDamageEED0Ev+0x22>
  2f6d4e:	f78a fb63 	bl	281418 <_ZdaPv>
  2f6d52:	1c20      	adds	r0, r4, #0
  2f6d54:	f78a fb66 	bl	281424 <_ZdlPv>
  2f6d58:	1c20      	adds	r0, r4, #0
  2f6d5a:	bd10      	pop	{r4, pc}
  2f6d5c:	0037ce4c 	.word	0x0037ce4c
  2f6d60:	00001fac 	.word	0x00001fac
  2f6d64:	000023ec 	.word	0x000023ec
