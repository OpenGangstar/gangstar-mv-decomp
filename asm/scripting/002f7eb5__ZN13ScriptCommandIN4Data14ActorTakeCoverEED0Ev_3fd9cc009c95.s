/* _ZN13ScriptCommandIN4Data14ActorTakeCoverEED0Ev
 * ScriptCommand<Data::ActorTakeCover>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58996
 * Address: 0x002f7eb5  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58996
 * Status: analysis listing
 */

002f7eb4 <_ZN13ScriptCommandIN4Data14ActorTakeCoverEED0Ev>:
  2f7eb4:	b510      	push	{r4, lr}
  2f7eb6:	4b0a      	ldr	r3, [pc, #40]	(2f7ee0 <_ZN13ScriptCommandIN4Data14ActorTakeCoverEED0Ev+0x2c>)
  2f7eb8:	4a0a      	ldr	r2, [pc, #40]	(2f7ee4 <_ZN13ScriptCommandIN4Data14ActorTakeCoverEED0Ev+0x30>)
  2f7eba:	1c04      	adds	r4, r0, #0
  2f7ebc:	447b      	add	r3, pc
  2f7ebe:	589a      	ldr	r2, [r3, r2]
  2f7ec0:	3208      	adds	r2, #8
  2f7ec2:	6002      	str	r2, [r0, #0]
  2f7ec4:	4a08      	ldr	r2, [pc, #32]	(2f7ee8 <_ZN13ScriptCommandIN4Data14ActorTakeCoverEED0Ev+0x34>)
  2f7ec6:	589a      	ldr	r2, [r3, r2]
  2f7ec8:	3208      	adds	r2, #8
  2f7eca:	6082      	str	r2, [r0, #8]
  2f7ecc:	6940      	ldr	r0, [r0, #20]
  2f7ece:	2800      	cmp	r0, #0
  2f7ed0:	d001      	beq.n	2f7ed6 <_ZN13ScriptCommandIN4Data14ActorTakeCoverEED0Ev+0x22>
  2f7ed2:	f789 faa1 	bl	281418 <_ZdaPv>
  2f7ed6:	1c20      	adds	r0, r4, #0
  2f7ed8:	f789 faa4 	bl	281424 <_ZdlPv>
  2f7edc:	1c20      	adds	r0, r4, #0
  2f7ede:	bd10      	pop	{r4, pc}
  2f7ee0:	0037bcc8 	.word	0x0037bcc8
  2f7ee4:	0000274c 	.word	0x0000274c
  2f7ee8:	00002194 	.word	0x00002194
