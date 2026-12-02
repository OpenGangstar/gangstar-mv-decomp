/* _ZN13ScriptCommandIN4Data9ActorStopEED1Ev
 * ScriptCommand<Data::ActorStop>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66334
 * Address: 0x002eeef9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66334
 * Status: analysis listing
 */

002eeef8 <_ZN13ScriptCommandIN4Data9ActorStopEED1Ev>:
  2eeef8:	b510      	push	{r4, lr}
  2eeefa:	4b09      	ldr	r3, [pc, #36]	(2eef20 <_ZN13ScriptCommandIN4Data9ActorStopEED1Ev+0x28>)
  2eeefc:	4a09      	ldr	r2, [pc, #36]	(2eef24 <_ZN13ScriptCommandIN4Data9ActorStopEED1Ev+0x2c>)
  2eeefe:	1c04      	adds	r4, r0, #0
  2eef00:	447b      	add	r3, pc
  2eef02:	589a      	ldr	r2, [r3, r2]
  2eef04:	3208      	adds	r2, #8
  2eef06:	6002      	str	r2, [r0, #0]
  2eef08:	4a07      	ldr	r2, [pc, #28]	(2eef28 <_ZN13ScriptCommandIN4Data9ActorStopEED1Ev+0x30>)
  2eef0a:	589a      	ldr	r2, [r3, r2]
  2eef0c:	3208      	adds	r2, #8
  2eef0e:	6082      	str	r2, [r0, #8]
  2eef10:	6940      	ldr	r0, [r0, #20]
  2eef12:	2800      	cmp	r0, #0
  2eef14:	d001      	beq.n	2eef1a <_ZN13ScriptCommandIN4Data9ActorStopEED1Ev+0x22>
  2eef16:	f792 fa7f 	bl	281418 <_ZdaPv>
  2eef1a:	1c20      	adds	r0, r4, #0
  2eef1c:	bd10      	pop	{r4, pc}
  2eef1e:	46c0      	nop			(mov r8, r8)
  2eef20:	00384c84 	.word	0x00384c84
  2eef24:	00002140 	.word	0x00002140
  2eef28:	000021c4 	.word	0x000021c4
