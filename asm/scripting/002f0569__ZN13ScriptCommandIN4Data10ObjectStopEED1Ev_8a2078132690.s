/* _ZN13ScriptCommandIN4Data10ObjectStopEED1Ev
 * ScriptCommand<Data::ObjectStop>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57551
 * Address: 0x002f0569  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57551
 * Status: analysis listing
 */

002f0568 <_ZN13ScriptCommandIN4Data10ObjectStopEED1Ev>:
  2f0568:	b510      	push	{r4, lr}
  2f056a:	4b09      	ldr	r3, [pc, #36]	(2f0590 <_ZN13ScriptCommandIN4Data10ObjectStopEED1Ev+0x28>)
  2f056c:	4a09      	ldr	r2, [pc, #36]	(2f0594 <_ZN13ScriptCommandIN4Data10ObjectStopEED1Ev+0x2c>)
  2f056e:	1c04      	adds	r4, r0, #0
  2f0570:	447b      	add	r3, pc
  2f0572:	589a      	ldr	r2, [r3, r2]
  2f0574:	3208      	adds	r2, #8
  2f0576:	6002      	str	r2, [r0, #0]
  2f0578:	4a07      	ldr	r2, [pc, #28]	(2f0598 <_ZN13ScriptCommandIN4Data10ObjectStopEED1Ev+0x30>)
  2f057a:	589a      	ldr	r2, [r3, r2]
  2f057c:	3208      	adds	r2, #8
  2f057e:	6082      	str	r2, [r0, #8]
  2f0580:	6940      	ldr	r0, [r0, #20]
  2f0582:	2800      	cmp	r0, #0
  2f0584:	d001      	beq.n	2f058a <_ZN13ScriptCommandIN4Data10ObjectStopEED1Ev+0x22>
  2f0586:	f790 ff47 	bl	281418 <_ZdaPv>
  2f058a:	1c20      	adds	r0, r4, #0
  2f058c:	bd10      	pop	{r4, pc}
  2f058e:	46c0      	nop			(mov r8, r8)
  2f0590:	00383614 	.word	0x00383614
  2f0594:	00001b94 	.word	0x00001b94
  2f0598:	000012c8 	.word	0x000012c8
