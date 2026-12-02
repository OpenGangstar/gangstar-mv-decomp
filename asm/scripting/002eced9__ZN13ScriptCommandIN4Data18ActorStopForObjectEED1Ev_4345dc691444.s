/* _ZN13ScriptCommandIN4Data18ActorStopForObjectEED1Ev
 * ScriptCommand<Data::ActorStopForObject>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55652
 * Address: 0x002eced9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55652
 * Status: analysis listing
 */

002eced8 <_ZN13ScriptCommandIN4Data18ActorStopForObjectEED1Ev>:
  2eced8:	b510      	push	{r4, lr}
  2eceda:	4b09      	ldr	r3, [pc, #36]	(2ecf00 <_ZN13ScriptCommandIN4Data18ActorStopForObjectEED1Ev+0x28>)
  2ecedc:	4a09      	ldr	r2, [pc, #36]	(2ecf04 <_ZN13ScriptCommandIN4Data18ActorStopForObjectEED1Ev+0x2c>)
  2ecede:	1c04      	adds	r4, r0, #0
  2ecee0:	447b      	add	r3, pc
  2ecee2:	589a      	ldr	r2, [r3, r2]
  2ecee4:	3208      	adds	r2, #8
  2ecee6:	6002      	str	r2, [r0, #0]
  2ecee8:	4a07      	ldr	r2, [pc, #28]	(2ecf08 <_ZN13ScriptCommandIN4Data18ActorStopForObjectEED1Ev+0x30>)
  2eceea:	589a      	ldr	r2, [r3, r2]
  2eceec:	3208      	adds	r2, #8
  2eceee:	6082      	str	r2, [r0, #8]
  2ecef0:	6940      	ldr	r0, [r0, #20]
  2ecef2:	2800      	cmp	r0, #0
  2ecef4:	d001      	beq.n	2ecefa <_ZN13ScriptCommandIN4Data18ActorStopForObjectEED1Ev+0x22>
  2ecef6:	f794 fa8f 	bl	281418 <_ZdaPv>
  2ecefa:	1c20      	adds	r0, r4, #0
  2ecefc:	bd10      	pop	{r4, pc}
  2ecefe:	46c0      	nop			(mov r8, r8)
  2ecf00:	00386ca4 	.word	0x00386ca4
  2ecf04:	00001cb0 	.word	0x00001cb0
  2ecf08:	00002fd8 	.word	0x00002fd8
