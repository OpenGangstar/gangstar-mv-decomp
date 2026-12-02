/* _ZN14ScriptCommands15ActorLeaveCoverD1Ev
 * ScriptCommands::ActorLeaveCover::~ActorLeaveCover()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65448
 * Address: 0x002ef549  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65448
 * Status: analysis listing
 */

002ef548 <_ZN14ScriptCommands15ActorLeaveCoverD1Ev>:
  2ef548:	b510      	push	{r4, lr}
  2ef54a:	4b09      	ldr	r3, [pc, #36]	(2ef570 <_ZN14ScriptCommands15ActorLeaveCoverD1Ev+0x28>)
  2ef54c:	4a09      	ldr	r2, [pc, #36]	(2ef574 <_ZN14ScriptCommands15ActorLeaveCoverD1Ev+0x2c>)
  2ef54e:	1c04      	adds	r4, r0, #0
  2ef550:	447b      	add	r3, pc
  2ef552:	589a      	ldr	r2, [r3, r2]
  2ef554:	3208      	adds	r2, #8
  2ef556:	6002      	str	r2, [r0, #0]
  2ef558:	4a07      	ldr	r2, [pc, #28]	(2ef578 <_ZN14ScriptCommands15ActorLeaveCoverD1Ev+0x30>)
  2ef55a:	589a      	ldr	r2, [r3, r2]
  2ef55c:	3208      	adds	r2, #8
  2ef55e:	6082      	str	r2, [r0, #8]
  2ef560:	6940      	ldr	r0, [r0, #20]
  2ef562:	2800      	cmp	r0, #0
  2ef564:	d001      	beq.n	2ef56a <_ZN14ScriptCommands15ActorLeaveCoverD1Ev+0x22>
  2ef566:	f791 ff57 	bl	281418 <_ZdaPv>
  2ef56a:	1c20      	adds	r0, r4, #0
  2ef56c:	bd10      	pop	{r4, pc}
  2ef56e:	46c0      	nop			(mov r8, r8)
  2ef570:	00384634 	.word	0x00384634
  2ef574:	000030c0 	.word	0x000030c0
  2ef578:	00001908 	.word	0x00001908
