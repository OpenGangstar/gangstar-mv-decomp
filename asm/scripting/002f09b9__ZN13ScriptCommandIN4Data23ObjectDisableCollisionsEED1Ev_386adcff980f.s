/* _ZN13ScriptCommandIN4Data23ObjectDisableCollisionsEED1Ev
 * ScriptCommand<Data::ObjectDisableCollisions>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58606
 * Address: 0x002f09b9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58606
 * Status: analysis listing
 */

002f09b8 <_ZN13ScriptCommandIN4Data23ObjectDisableCollisionsEED1Ev>:
  2f09b8:	b510      	push	{r4, lr}
  2f09ba:	4b09      	ldr	r3, [pc, #36]	(2f09e0 <_ZN13ScriptCommandIN4Data23ObjectDisableCollisionsEED1Ev+0x28>)
  2f09bc:	4a09      	ldr	r2, [pc, #36]	(2f09e4 <_ZN13ScriptCommandIN4Data23ObjectDisableCollisionsEED1Ev+0x2c>)
  2f09be:	1c04      	adds	r4, r0, #0
  2f09c0:	447b      	add	r3, pc
  2f09c2:	589a      	ldr	r2, [r3, r2]
  2f09c4:	3208      	adds	r2, #8
  2f09c6:	6002      	str	r2, [r0, #0]
  2f09c8:	4a07      	ldr	r2, [pc, #28]	(2f09e8 <_ZN13ScriptCommandIN4Data23ObjectDisableCollisionsEED1Ev+0x30>)
  2f09ca:	589a      	ldr	r2, [r3, r2]
  2f09cc:	3208      	adds	r2, #8
  2f09ce:	6082      	str	r2, [r0, #8]
  2f09d0:	6940      	ldr	r0, [r0, #20]
  2f09d2:	2800      	cmp	r0, #0
  2f09d4:	d001      	beq.n	2f09da <_ZN13ScriptCommandIN4Data23ObjectDisableCollisionsEED1Ev+0x22>
  2f09d6:	f790 fd1f 	bl	281418 <_ZdaPv>
  2f09da:	1c20      	adds	r0, r4, #0
  2f09dc:	bd10      	pop	{r4, pc}
  2f09de:	46c0      	nop			(mov r8, r8)
  2f09e0:	003831c4 	.word	0x003831c4
  2f09e4:	00001f34 	.word	0x00001f34
  2f09e8:	00003270 	.word	0x00003270
