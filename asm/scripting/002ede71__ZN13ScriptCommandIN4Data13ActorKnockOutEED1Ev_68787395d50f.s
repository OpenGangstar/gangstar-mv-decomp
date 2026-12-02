/* _ZN13ScriptCommandIN4Data13ActorKnockOutEED1Ev
 * ScriptCommand<Data::ActorKnockOut>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49075
 * Address: 0x002ede71  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49075
 * Status: analysis listing
 */

002ede70 <_ZN13ScriptCommandIN4Data13ActorKnockOutEED1Ev>:
  2ede70:	b510      	push	{r4, lr}
  2ede72:	4b09      	ldr	r3, [pc, #36]	(2ede98 <_ZN13ScriptCommandIN4Data13ActorKnockOutEED1Ev+0x28>)
  2ede74:	4a09      	ldr	r2, [pc, #36]	(2ede9c <_ZN13ScriptCommandIN4Data13ActorKnockOutEED1Ev+0x2c>)
  2ede76:	1c04      	adds	r4, r0, #0
  2ede78:	447b      	add	r3, pc
  2ede7a:	589a      	ldr	r2, [r3, r2]
  2ede7c:	3208      	adds	r2, #8
  2ede7e:	6002      	str	r2, [r0, #0]
  2ede80:	4a07      	ldr	r2, [pc, #28]	(2edea0 <_ZN13ScriptCommandIN4Data13ActorKnockOutEED1Ev+0x30>)
  2ede82:	589a      	ldr	r2, [r3, r2]
  2ede84:	3208      	adds	r2, #8
  2ede86:	6082      	str	r2, [r0, #8]
  2ede88:	6940      	ldr	r0, [r0, #20]
  2ede8a:	2800      	cmp	r0, #0
  2ede8c:	d001      	beq.n	2ede92 <_ZN13ScriptCommandIN4Data13ActorKnockOutEED1Ev+0x22>
  2ede8e:	f793 fac3 	bl	281418 <_ZdaPv>
  2ede92:	1c20      	adds	r0, r4, #0
  2ede94:	bd10      	pop	{r4, pc}
  2ede96:	46c0      	nop			(mov r8, r8)
  2ede98:	00385d0c 	.word	0x00385d0c
  2ede9c:	00001d14 	.word	0x00001d14
  2edea0:	00001ce0 	.word	0x00001ce0
