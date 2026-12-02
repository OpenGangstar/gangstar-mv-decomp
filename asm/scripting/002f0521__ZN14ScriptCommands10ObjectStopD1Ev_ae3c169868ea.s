/* _ZN14ScriptCommands10ObjectStopD1Ev
 * ScriptCommands::ObjectStop::~ObjectStop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72355
 * Address: 0x002f0521  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72355
 * Status: analysis listing
 */

002f0520 <_ZN14ScriptCommands10ObjectStopD1Ev>:
  2f0520:	b510      	push	{r4, lr}
  2f0522:	4b09      	ldr	r3, [pc, #36]	(2f0548 <_ZN14ScriptCommands10ObjectStopD1Ev+0x28>)
  2f0524:	4a09      	ldr	r2, [pc, #36]	(2f054c <_ZN14ScriptCommands10ObjectStopD1Ev+0x2c>)
  2f0526:	1c04      	adds	r4, r0, #0
  2f0528:	447b      	add	r3, pc
  2f052a:	589a      	ldr	r2, [r3, r2]
  2f052c:	3208      	adds	r2, #8
  2f052e:	6002      	str	r2, [r0, #0]
  2f0530:	4a07      	ldr	r2, [pc, #28]	(2f0550 <_ZN14ScriptCommands10ObjectStopD1Ev+0x30>)
  2f0532:	589a      	ldr	r2, [r3, r2]
  2f0534:	3208      	adds	r2, #8
  2f0536:	6082      	str	r2, [r0, #8]
  2f0538:	6940      	ldr	r0, [r0, #20]
  2f053a:	2800      	cmp	r0, #0
  2f053c:	d001      	beq.n	2f0542 <_ZN14ScriptCommands10ObjectStopD1Ev+0x22>
  2f053e:	f790 ff6b 	bl	281418 <_ZdaPv>
  2f0542:	1c20      	adds	r0, r4, #0
  2f0544:	bd10      	pop	{r4, pc}
  2f0546:	46c0      	nop			(mov r8, r8)
  2f0548:	0038365c 	.word	0x0038365c
  2f054c:	00001b94 	.word	0x00001b94
  2f0550:	000012c8 	.word	0x000012c8
