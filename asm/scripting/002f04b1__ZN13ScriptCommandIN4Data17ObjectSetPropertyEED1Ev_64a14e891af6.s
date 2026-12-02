/* _ZN13ScriptCommandIN4Data17ObjectSetPropertyEED1Ev
 * ScriptCommand<Data::ObjectSetProperty>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46236
 * Address: 0x002f04b1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46236
 * Status: analysis listing
 */

002f04b0 <_ZN13ScriptCommandIN4Data17ObjectSetPropertyEED1Ev>:
  2f04b0:	b510      	push	{r4, lr}
  2f04b2:	4b09      	ldr	r3, [pc, #36]	(2f04d8 <_ZN13ScriptCommandIN4Data17ObjectSetPropertyEED1Ev+0x28>)
  2f04b4:	4a09      	ldr	r2, [pc, #36]	(2f04dc <_ZN13ScriptCommandIN4Data17ObjectSetPropertyEED1Ev+0x2c>)
  2f04b6:	1c04      	adds	r4, r0, #0
  2f04b8:	447b      	add	r3, pc
  2f04ba:	589a      	ldr	r2, [r3, r2]
  2f04bc:	3208      	adds	r2, #8
  2f04be:	6002      	str	r2, [r0, #0]
  2f04c0:	4a07      	ldr	r2, [pc, #28]	(2f04e0 <_ZN13ScriptCommandIN4Data17ObjectSetPropertyEED1Ev+0x30>)
  2f04c2:	589a      	ldr	r2, [r3, r2]
  2f04c4:	3208      	adds	r2, #8
  2f04c6:	6082      	str	r2, [r0, #8]
  2f04c8:	6980      	ldr	r0, [r0, #24]
  2f04ca:	2800      	cmp	r0, #0
  2f04cc:	d001      	beq.n	2f04d2 <_ZN13ScriptCommandIN4Data17ObjectSetPropertyEED1Ev+0x22>
  2f04ce:	f790 ffa3 	bl	281418 <_ZdaPv>
  2f04d2:	1c20      	adds	r0, r4, #0
  2f04d4:	bd10      	pop	{r4, pc}
  2f04d6:	46c0      	nop			(mov r8, r8)
  2f04d8:	003836cc 	.word	0x003836cc
  2f04dc:	00001398 	.word	0x00001398
  2f04e0:	00002e94 	.word	0x00002e94
