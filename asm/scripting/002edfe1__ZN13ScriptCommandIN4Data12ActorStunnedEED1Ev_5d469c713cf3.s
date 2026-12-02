/* _ZN13ScriptCommandIN4Data12ActorStunnedEED1Ev
 * ScriptCommand<Data::ActorStunned>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66599
 * Address: 0x002edfe1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66599
 * Status: analysis listing
 */

002edfe0 <_ZN13ScriptCommandIN4Data12ActorStunnedEED1Ev>:
  2edfe0:	b510      	push	{r4, lr}
  2edfe2:	4b09      	ldr	r3, [pc, #36]	(2ee008 <_ZN13ScriptCommandIN4Data12ActorStunnedEED1Ev+0x28>)
  2edfe4:	4a09      	ldr	r2, [pc, #36]	(2ee00c <_ZN13ScriptCommandIN4Data12ActorStunnedEED1Ev+0x2c>)
  2edfe6:	1c04      	adds	r4, r0, #0
  2edfe8:	447b      	add	r3, pc
  2edfea:	589a      	ldr	r2, [r3, r2]
  2edfec:	3208      	adds	r2, #8
  2edfee:	6002      	str	r2, [r0, #0]
  2edff0:	4a07      	ldr	r2, [pc, #28]	(2ee010 <_ZN13ScriptCommandIN4Data12ActorStunnedEED1Ev+0x30>)
  2edff2:	589a      	ldr	r2, [r3, r2]
  2edff4:	3208      	adds	r2, #8
  2edff6:	6082      	str	r2, [r0, #8]
  2edff8:	6940      	ldr	r0, [r0, #20]
  2edffa:	2800      	cmp	r0, #0
  2edffc:	d001      	beq.n	2ee002 <_ZN13ScriptCommandIN4Data12ActorStunnedEED1Ev+0x22>
  2edffe:	f793 fa0b 	bl	281418 <_ZdaPv>
  2ee002:	1c20      	adds	r0, r4, #0
  2ee004:	bd10      	pop	{r4, pc}
  2ee006:	46c0      	nop			(mov r8, r8)
  2ee008:	00385b9c 	.word	0x00385b9c
  2ee00c:	00001cd8 	.word	0x00001cd8
  2ee010:	00002a84 	.word	0x00002a84
