/* _ZN13ScriptCommandIN4Data18ActorAcquireTargetEED1Ev
 * ScriptCommand<Data::ActorAcquireTarget>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70107
 * Address: 0x002eeb61  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70107
 * Status: analysis listing
 */

002eeb60 <_ZN13ScriptCommandIN4Data18ActorAcquireTargetEED1Ev>:
  2eeb60:	b510      	push	{r4, lr}
  2eeb62:	4b09      	ldr	r3, [pc, #36]	(2eeb88 <_ZN13ScriptCommandIN4Data18ActorAcquireTargetEED1Ev+0x28>)
  2eeb64:	4a09      	ldr	r2, [pc, #36]	(2eeb8c <_ZN13ScriptCommandIN4Data18ActorAcquireTargetEED1Ev+0x2c>)
  2eeb66:	1c04      	adds	r4, r0, #0
  2eeb68:	447b      	add	r3, pc
  2eeb6a:	589a      	ldr	r2, [r3, r2]
  2eeb6c:	3208      	adds	r2, #8
  2eeb6e:	6002      	str	r2, [r0, #0]
  2eeb70:	4a07      	ldr	r2, [pc, #28]	(2eeb90 <_ZN13ScriptCommandIN4Data18ActorAcquireTargetEED1Ev+0x30>)
  2eeb72:	589a      	ldr	r2, [r3, r2]
  2eeb74:	3208      	adds	r2, #8
  2eeb76:	6082      	str	r2, [r0, #8]
  2eeb78:	6940      	ldr	r0, [r0, #20]
  2eeb7a:	2800      	cmp	r0, #0
  2eeb7c:	d001      	beq.n	2eeb82 <_ZN13ScriptCommandIN4Data18ActorAcquireTargetEED1Ev+0x22>
  2eeb7e:	f792 fc4b 	bl	281418 <_ZdaPv>
  2eeb82:	1c20      	adds	r0, r4, #0
  2eeb84:	bd10      	pop	{r4, pc}
  2eeb86:	46c0      	nop			(mov r8, r8)
  2eeb88:	0038501c 	.word	0x0038501c
  2eeb8c:	00001150 	.word	0x00001150
  2eeb90:	00003020 	.word	0x00003020
