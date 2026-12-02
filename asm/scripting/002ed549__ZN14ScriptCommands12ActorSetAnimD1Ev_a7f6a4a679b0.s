/* _ZN14ScriptCommands12ActorSetAnimD1Ev
 * ScriptCommands::ActorSetAnim::~ActorSetAnim()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65550
 * Address: 0x002ed549  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65550
 * Status: analysis listing
 */

002ed548 <_ZN14ScriptCommands12ActorSetAnimD1Ev>:
  2ed548:	b510      	push	{r4, lr}
  2ed54a:	4b09      	ldr	r3, [pc, #36]	(2ed570 <_ZN14ScriptCommands12ActorSetAnimD1Ev+0x28>)
  2ed54c:	4a09      	ldr	r2, [pc, #36]	(2ed574 <_ZN14ScriptCommands12ActorSetAnimD1Ev+0x2c>)
  2ed54e:	1c04      	adds	r4, r0, #0
  2ed550:	447b      	add	r3, pc
  2ed552:	589a      	ldr	r2, [r3, r2]
  2ed554:	3208      	adds	r2, #8
  2ed556:	6002      	str	r2, [r0, #0]
  2ed558:	4a07      	ldr	r2, [pc, #28]	(2ed578 <_ZN14ScriptCommands12ActorSetAnimD1Ev+0x30>)
  2ed55a:	589a      	ldr	r2, [r3, r2]
  2ed55c:	3208      	adds	r2, #8
  2ed55e:	6082      	str	r2, [r0, #8]
  2ed560:	6a00      	ldr	r0, [r0, #32]
  2ed562:	2800      	cmp	r0, #0
  2ed564:	d001      	beq.n	2ed56a <_ZN14ScriptCommands12ActorSetAnimD1Ev+0x22>
  2ed566:	f793 ff57 	bl	281418 <_ZdaPv>
  2ed56a:	1c20      	adds	r0, r4, #0
  2ed56c:	bd10      	pop	{r4, pc}
  2ed56e:	46c0      	nop			(mov r8, r8)
  2ed570:	00386634 	.word	0x00386634
  2ed574:	00002b40 	.word	0x00002b40
  2ed578:	00001734 	.word	0x00001734
