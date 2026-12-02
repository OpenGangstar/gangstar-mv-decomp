/* _ZN14ScriptCommands17ObjectSetPropertyD1Ev
 * ScriptCommands::ObjectSetProperty::~ObjectSetProperty()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50963
 * Address: 0x002f0469  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50963
 * Status: analysis listing
 */

002f0468 <_ZN14ScriptCommands17ObjectSetPropertyD1Ev>:
  2f0468:	b510      	push	{r4, lr}
  2f046a:	4b09      	ldr	r3, [pc, #36]	(2f0490 <_ZN14ScriptCommands17ObjectSetPropertyD1Ev+0x28>)
  2f046c:	4a09      	ldr	r2, [pc, #36]	(2f0494 <_ZN14ScriptCommands17ObjectSetPropertyD1Ev+0x2c>)
  2f046e:	1c04      	adds	r4, r0, #0
  2f0470:	447b      	add	r3, pc
  2f0472:	589a      	ldr	r2, [r3, r2]
  2f0474:	3208      	adds	r2, #8
  2f0476:	6002      	str	r2, [r0, #0]
  2f0478:	4a07      	ldr	r2, [pc, #28]	(2f0498 <_ZN14ScriptCommands17ObjectSetPropertyD1Ev+0x30>)
  2f047a:	589a      	ldr	r2, [r3, r2]
  2f047c:	3208      	adds	r2, #8
  2f047e:	6082      	str	r2, [r0, #8]
  2f0480:	6980      	ldr	r0, [r0, #24]
  2f0482:	2800      	cmp	r0, #0
  2f0484:	d001      	beq.n	2f048a <_ZN14ScriptCommands17ObjectSetPropertyD1Ev+0x22>
  2f0486:	f790 ffc7 	bl	281418 <_ZdaPv>
  2f048a:	1c20      	adds	r0, r4, #0
  2f048c:	bd10      	pop	{r4, pc}
  2f048e:	46c0      	nop			(mov r8, r8)
  2f0490:	00383714 	.word	0x00383714
  2f0494:	00001398 	.word	0x00001398
  2f0498:	00002e94 	.word	0x00002e94
