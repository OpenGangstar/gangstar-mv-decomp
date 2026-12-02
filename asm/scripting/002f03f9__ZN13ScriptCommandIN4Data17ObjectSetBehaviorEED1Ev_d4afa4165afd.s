/* _ZN13ScriptCommandIN4Data17ObjectSetBehaviorEED1Ev
 * ScriptCommand<Data::ObjectSetBehavior>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70404
 * Address: 0x002f03f9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70404
 * Status: analysis listing
 */

002f03f8 <_ZN13ScriptCommandIN4Data17ObjectSetBehaviorEED1Ev>:
  2f03f8:	b510      	push	{r4, lr}
  2f03fa:	4b09      	ldr	r3, [pc, #36]	(2f0420 <_ZN13ScriptCommandIN4Data17ObjectSetBehaviorEED1Ev+0x28>)
  2f03fc:	4a09      	ldr	r2, [pc, #36]	(2f0424 <_ZN13ScriptCommandIN4Data17ObjectSetBehaviorEED1Ev+0x2c>)
  2f03fe:	1c04      	adds	r4, r0, #0
  2f0400:	447b      	add	r3, pc
  2f0402:	589a      	ldr	r2, [r3, r2]
  2f0404:	3208      	adds	r2, #8
  2f0406:	6002      	str	r2, [r0, #0]
  2f0408:	4a07      	ldr	r2, [pc, #28]	(2f0428 <_ZN13ScriptCommandIN4Data17ObjectSetBehaviorEED1Ev+0x30>)
  2f040a:	589a      	ldr	r2, [r3, r2]
  2f040c:	3208      	adds	r2, #8
  2f040e:	6082      	str	r2, [r0, #8]
  2f0410:	6980      	ldr	r0, [r0, #24]
  2f0412:	2800      	cmp	r0, #0
  2f0414:	d001      	beq.n	2f041a <_ZN13ScriptCommandIN4Data17ObjectSetBehaviorEED1Ev+0x22>
  2f0416:	f790 ffff 	bl	281418 <_ZdaPv>
  2f041a:	1c20      	adds	r0, r4, #0
  2f041c:	bd10      	pop	{r4, pc}
  2f041e:	46c0      	nop			(mov r8, r8)
  2f0420:	00383784 	.word	0x00383784
  2f0424:	00001764 	.word	0x00001764
  2f0428:	00001a2c 	.word	0x00001a2c
