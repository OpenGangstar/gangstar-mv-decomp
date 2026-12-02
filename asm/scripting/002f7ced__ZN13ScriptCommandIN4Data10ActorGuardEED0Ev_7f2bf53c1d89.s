/* _ZN13ScriptCommandIN4Data10ActorGuardEED0Ev
 * ScriptCommand<Data::ActorGuard>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60620
 * Address: 0x002f7ced  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60620
 * Status: analysis listing
 */

002f7cec <_ZN13ScriptCommandIN4Data10ActorGuardEED0Ev>:
  2f7cec:	b510      	push	{r4, lr}
  2f7cee:	4b0a      	ldr	r3, [pc, #40]	(2f7d18 <_ZN13ScriptCommandIN4Data10ActorGuardEED0Ev+0x2c>)
  2f7cf0:	4a0a      	ldr	r2, [pc, #40]	(2f7d1c <_ZN13ScriptCommandIN4Data10ActorGuardEED0Ev+0x30>)
  2f7cf2:	1c04      	adds	r4, r0, #0
  2f7cf4:	447b      	add	r3, pc
  2f7cf6:	589a      	ldr	r2, [r3, r2]
  2f7cf8:	3208      	adds	r2, #8
  2f7cfa:	6002      	str	r2, [r0, #0]
  2f7cfc:	4a08      	ldr	r2, [pc, #32]	(2f7d20 <_ZN13ScriptCommandIN4Data10ActorGuardEED0Ev+0x34>)
  2f7cfe:	589a      	ldr	r2, [r3, r2]
  2f7d00:	3208      	adds	r2, #8
  2f7d02:	6082      	str	r2, [r0, #8]
  2f7d04:	6940      	ldr	r0, [r0, #20]
  2f7d06:	2800      	cmp	r0, #0
  2f7d08:	d001      	beq.n	2f7d0e <_ZN13ScriptCommandIN4Data10ActorGuardEED0Ev+0x22>
  2f7d0a:	f789 fb85 	bl	281418 <_ZdaPv>
  2f7d0e:	1c20      	adds	r0, r4, #0
  2f7d10:	f789 fb88 	bl	281424 <_ZdlPv>
  2f7d14:	1c20      	adds	r0, r4, #0
  2f7d16:	bd10      	pop	{r4, pc}
  2f7d18:	0037be90 	.word	0x0037be90
  2f7d1c:	00001a1c 	.word	0x00001a1c
  2f7d20:	00003538 	.word	0x00003538
