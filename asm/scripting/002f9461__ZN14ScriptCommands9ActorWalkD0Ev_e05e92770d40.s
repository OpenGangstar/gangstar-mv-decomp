/* _ZN14ScriptCommands9ActorWalkD0Ev
 * ScriptCommands::ActorWalk::~ActorWalk()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66811
 * Address: 0x002f9461  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66811
 * Status: analysis listing
 */

002f9460 <_ZN14ScriptCommands9ActorWalkD0Ev>:
  2f9460:	b510      	push	{r4, lr}
  2f9462:	4b0a      	ldr	r3, [pc, #40]	(2f948c <_ZN14ScriptCommands9ActorWalkD0Ev+0x2c>)
  2f9464:	4a0a      	ldr	r2, [pc, #40]	(2f9490 <_ZN14ScriptCommands9ActorWalkD0Ev+0x30>)
  2f9466:	1c04      	adds	r4, r0, #0
  2f9468:	447b      	add	r3, pc
  2f946a:	589a      	ldr	r2, [r3, r2]
  2f946c:	3208      	adds	r2, #8
  2f946e:	6002      	str	r2, [r0, #0]
  2f9470:	4a08      	ldr	r2, [pc, #32]	(2f9494 <_ZN14ScriptCommands9ActorWalkD0Ev+0x34>)
  2f9472:	589a      	ldr	r2, [r3, r2]
  2f9474:	3208      	adds	r2, #8
  2f9476:	6082      	str	r2, [r0, #8]
  2f9478:	6980      	ldr	r0, [r0, #24]
  2f947a:	2800      	cmp	r0, #0
  2f947c:	d001      	beq.n	2f9482 <_ZN14ScriptCommands9ActorWalkD0Ev+0x22>
  2f947e:	f787 ffcb 	bl	281418 <_ZdaPv>
  2f9482:	1c20      	adds	r0, r4, #0
  2f9484:	f787 ffce 	bl	281424 <_ZdlPv>
  2f9488:	1c20      	adds	r0, r4, #0
  2f948a:	bd10      	pop	{r4, pc}
  2f948c:	0037a71c 	.word	0x0037a71c
  2f9490:	00001c60 	.word	0x00001c60
  2f9494:	00002e34 	.word	0x00002e34
