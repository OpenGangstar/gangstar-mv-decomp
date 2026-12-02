/* _ZN14ScriptCommands15ActorLeaveCoverD0Ev
 * ScriptCommands::ActorLeaveCover::~ActorLeaveCover()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60500
 * Address: 0x002f93c9  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60500
 * Status: analysis listing
 */

002f93c8 <_ZN14ScriptCommands15ActorLeaveCoverD0Ev>:
  2f93c8:	b510      	push	{r4, lr}
  2f93ca:	4b0a      	ldr	r3, [pc, #40]	(2f93f4 <_ZN14ScriptCommands15ActorLeaveCoverD0Ev+0x2c>)
  2f93cc:	4a0a      	ldr	r2, [pc, #40]	(2f93f8 <_ZN14ScriptCommands15ActorLeaveCoverD0Ev+0x30>)
  2f93ce:	1c04      	adds	r4, r0, #0
  2f93d0:	447b      	add	r3, pc
  2f93d2:	589a      	ldr	r2, [r3, r2]
  2f93d4:	3208      	adds	r2, #8
  2f93d6:	6002      	str	r2, [r0, #0]
  2f93d8:	4a08      	ldr	r2, [pc, #32]	(2f93fc <_ZN14ScriptCommands15ActorLeaveCoverD0Ev+0x34>)
  2f93da:	589a      	ldr	r2, [r3, r2]
  2f93dc:	3208      	adds	r2, #8
  2f93de:	6082      	str	r2, [r0, #8]
  2f93e0:	6940      	ldr	r0, [r0, #20]
  2f93e2:	2800      	cmp	r0, #0
  2f93e4:	d001      	beq.n	2f93ea <_ZN14ScriptCommands15ActorLeaveCoverD0Ev+0x22>
  2f93e6:	f788 f817 	bl	281418 <_ZdaPv>
  2f93ea:	1c20      	adds	r0, r4, #0
  2f93ec:	f788 f81a 	bl	281424 <_ZdlPv>
  2f93f0:	1c20      	adds	r0, r4, #0
  2f93f2:	bd10      	pop	{r4, pc}
  2f93f4:	0037a7b4 	.word	0x0037a7b4
  2f93f8:	000030c0 	.word	0x000030c0
  2f93fc:	00001908 	.word	0x00001908
