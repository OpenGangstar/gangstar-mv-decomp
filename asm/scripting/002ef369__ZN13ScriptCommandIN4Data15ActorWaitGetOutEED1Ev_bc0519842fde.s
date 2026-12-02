/* _ZN13ScriptCommandIN4Data15ActorWaitGetOutEED1Ev
 * ScriptCommand<Data::ActorWaitGetOut>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53068
 * Address: 0x002ef369  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53068
 * Status: analysis listing
 */

002ef368 <_ZN13ScriptCommandIN4Data15ActorWaitGetOutEED1Ev>:
  2ef368:	b510      	push	{r4, lr}
  2ef36a:	4b09      	ldr	r3, [pc, #36]	(2ef390 <_ZN13ScriptCommandIN4Data15ActorWaitGetOutEED1Ev+0x28>)
  2ef36c:	4a09      	ldr	r2, [pc, #36]	(2ef394 <_ZN13ScriptCommandIN4Data15ActorWaitGetOutEED1Ev+0x2c>)
  2ef36e:	1c04      	adds	r4, r0, #0
  2ef370:	447b      	add	r3, pc
  2ef372:	589a      	ldr	r2, [r3, r2]
  2ef374:	3208      	adds	r2, #8
  2ef376:	6002      	str	r2, [r0, #0]
  2ef378:	4a07      	ldr	r2, [pc, #28]	(2ef398 <_ZN13ScriptCommandIN4Data15ActorWaitGetOutEED1Ev+0x30>)
  2ef37a:	589a      	ldr	r2, [r3, r2]
  2ef37c:	3208      	adds	r2, #8
  2ef37e:	6082      	str	r2, [r0, #8]
  2ef380:	6940      	ldr	r0, [r0, #20]
  2ef382:	2800      	cmp	r0, #0
  2ef384:	d001      	beq.n	2ef38a <_ZN13ScriptCommandIN4Data15ActorWaitGetOutEED1Ev+0x22>
  2ef386:	f792 f847 	bl	281418 <_ZdaPv>
  2ef38a:	1c20      	adds	r0, r4, #0
  2ef38c:	bd10      	pop	{r4, pc}
  2ef38e:	46c0      	nop			(mov r8, r8)
  2ef390:	00384814 	.word	0x00384814
  2ef394:	00000b94 	.word	0x00000b94
  2ef398:	00001ba4 	.word	0x00001ba4
