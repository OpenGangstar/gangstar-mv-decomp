/* _ZN13ScriptCommandIN4Data11SystemDebugEED1Ev
 * ScriptCommand<Data::SystemDebug>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57330
 * Address: 0x002f1659  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57330
 * Status: analysis listing
 */

002f1658 <_ZN13ScriptCommandIN4Data11SystemDebugEED1Ev>:
  2f1658:	b510      	push	{r4, lr}
  2f165a:	4b09      	ldr	r3, [pc, #36]	(2f1680 <_ZN13ScriptCommandIN4Data11SystemDebugEED1Ev+0x28>)
  2f165c:	4a09      	ldr	r2, [pc, #36]	(2f1684 <_ZN13ScriptCommandIN4Data11SystemDebugEED1Ev+0x2c>)
  2f165e:	1c04      	adds	r4, r0, #0
  2f1660:	447b      	add	r3, pc
  2f1662:	589a      	ldr	r2, [r3, r2]
  2f1664:	3208      	adds	r2, #8
  2f1666:	6002      	str	r2, [r0, #0]
  2f1668:	4a07      	ldr	r2, [pc, #28]	(2f1688 <_ZN13ScriptCommandIN4Data11SystemDebugEED1Ev+0x30>)
  2f166a:	589a      	ldr	r2, [r3, r2]
  2f166c:	3208      	adds	r2, #8
  2f166e:	6082      	str	r2, [r0, #8]
  2f1670:	6940      	ldr	r0, [r0, #20]
  2f1672:	2800      	cmp	r0, #0
  2f1674:	d001      	beq.n	2f167a <_ZN13ScriptCommandIN4Data11SystemDebugEED1Ev+0x22>
  2f1676:	f78f fecf 	bl	281418 <_ZdaPv>
  2f167a:	1c20      	adds	r0, r4, #0
  2f167c:	bd10      	pop	{r4, pc}
  2f167e:	46c0      	nop			(mov r8, r8)
  2f1680:	00382524 	.word	0x00382524
  2f1684:	00000860 	.word	0x00000860
  2f1688:	000022ec 	.word	0x000022ec
