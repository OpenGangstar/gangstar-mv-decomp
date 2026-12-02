/* _ZN13ScriptCommandIN4Data12ActorStunnedEED0Ev
 * ScriptCommand<Data::ActorStunned>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48852
 * Address: 0x002f6ef9  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48852
 * Status: analysis listing
 */

002f6ef8 <_ZN13ScriptCommandIN4Data12ActorStunnedEED0Ev>:
  2f6ef8:	b510      	push	{r4, lr}
  2f6efa:	4b0a      	ldr	r3, [pc, #40]	(2f6f24 <_ZN13ScriptCommandIN4Data12ActorStunnedEED0Ev+0x2c>)
  2f6efc:	4a0a      	ldr	r2, [pc, #40]	(2f6f28 <_ZN13ScriptCommandIN4Data12ActorStunnedEED0Ev+0x30>)
  2f6efe:	1c04      	adds	r4, r0, #0
  2f6f00:	447b      	add	r3, pc
  2f6f02:	589a      	ldr	r2, [r3, r2]
  2f6f04:	3208      	adds	r2, #8
  2f6f06:	6002      	str	r2, [r0, #0]
  2f6f08:	4a08      	ldr	r2, [pc, #32]	(2f6f2c <_ZN13ScriptCommandIN4Data12ActorStunnedEED0Ev+0x34>)
  2f6f0a:	589a      	ldr	r2, [r3, r2]
  2f6f0c:	3208      	adds	r2, #8
  2f6f0e:	6082      	str	r2, [r0, #8]
  2f6f10:	6940      	ldr	r0, [r0, #20]
  2f6f12:	2800      	cmp	r0, #0
  2f6f14:	d001      	beq.n	2f6f1a <_ZN13ScriptCommandIN4Data12ActorStunnedEED0Ev+0x22>
  2f6f16:	f78a fa7f 	bl	281418 <_ZdaPv>
  2f6f1a:	1c20      	adds	r0, r4, #0
  2f6f1c:	f78a fa82 	bl	281424 <_ZdlPv>
  2f6f20:	1c20      	adds	r0, r4, #0
  2f6f22:	bd10      	pop	{r4, pc}
  2f6f24:	0037cc84 	.word	0x0037cc84
  2f6f28:	00001cd8 	.word	0x00001cd8
  2f6f2c:	00002a84 	.word	0x00002a84
