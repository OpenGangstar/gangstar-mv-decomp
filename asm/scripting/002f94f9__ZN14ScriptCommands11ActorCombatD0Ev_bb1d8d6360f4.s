/* _ZN14ScriptCommands11ActorCombatD0Ev
 * ScriptCommands::ActorCombat::~ActorCombat()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47593
 * Address: 0x002f94f9  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47593
 * Status: analysis listing
 */

002f94f8 <_ZN14ScriptCommands11ActorCombatD0Ev>:
  2f94f8:	b510      	push	{r4, lr}
  2f94fa:	4b0a      	ldr	r3, [pc, #40]	(2f9524 <_ZN14ScriptCommands11ActorCombatD0Ev+0x2c>)
  2f94fc:	4a0a      	ldr	r2, [pc, #40]	(2f9528 <_ZN14ScriptCommands11ActorCombatD0Ev+0x30>)
  2f94fe:	1c04      	adds	r4, r0, #0
  2f9500:	447b      	add	r3, pc
  2f9502:	589a      	ldr	r2, [r3, r2]
  2f9504:	3208      	adds	r2, #8
  2f9506:	6002      	str	r2, [r0, #0]
  2f9508:	4a08      	ldr	r2, [pc, #32]	(2f952c <_ZN14ScriptCommands11ActorCombatD0Ev+0x34>)
  2f950a:	589a      	ldr	r2, [r3, r2]
  2f950c:	3208      	adds	r2, #8
  2f950e:	6082      	str	r2, [r0, #8]
  2f9510:	6940      	ldr	r0, [r0, #20]
  2f9512:	2800      	cmp	r0, #0
  2f9514:	d001      	beq.n	2f951a <_ZN14ScriptCommands11ActorCombatD0Ev+0x22>
  2f9516:	f787 ff7f 	bl	281418 <_ZdaPv>
  2f951a:	1c20      	adds	r0, r4, #0
  2f951c:	f787 ff82 	bl	281424 <_ZdlPv>
  2f9520:	1c20      	adds	r0, r4, #0
  2f9522:	bd10      	pop	{r4, pc}
  2f9524:	0037a684 	.word	0x0037a684
  2f9528:	00000dec 	.word	0x00000dec
  2f952c:	00000e38 	.word	0x00000e38
