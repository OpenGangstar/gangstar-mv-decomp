/* _ZN13ScriptCommandIN4Data12ActorSetMoodEED0Ev
 * ScriptCommand<Data::ActorSetMood>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69540
 * Address: 0x002f7535  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69540
 * Status: analysis listing
 */

002f7534 <_ZN13ScriptCommandIN4Data12ActorSetMoodEED0Ev>:
  2f7534:	b510      	push	{r4, lr}
  2f7536:	4b0a      	ldr	r3, [pc, #40]	(2f7560 <_ZN13ScriptCommandIN4Data12ActorSetMoodEED0Ev+0x2c>)
  2f7538:	4a0a      	ldr	r2, [pc, #40]	(2f7564 <_ZN13ScriptCommandIN4Data12ActorSetMoodEED0Ev+0x30>)
  2f753a:	1c04      	adds	r4, r0, #0
  2f753c:	447b      	add	r3, pc
  2f753e:	589a      	ldr	r2, [r3, r2]
  2f7540:	3208      	adds	r2, #8
  2f7542:	6002      	str	r2, [r0, #0]
  2f7544:	4a08      	ldr	r2, [pc, #32]	(2f7568 <_ZN13ScriptCommandIN4Data12ActorSetMoodEED0Ev+0x34>)
  2f7546:	589a      	ldr	r2, [r3, r2]
  2f7548:	3208      	adds	r2, #8
  2f754a:	6082      	str	r2, [r0, #8]
  2f754c:	6980      	ldr	r0, [r0, #24]
  2f754e:	2800      	cmp	r0, #0
  2f7550:	d001      	beq.n	2f7556 <_ZN13ScriptCommandIN4Data12ActorSetMoodEED0Ev+0x22>
  2f7552:	f789 ff61 	bl	281418 <_ZdaPv>
  2f7556:	1c20      	adds	r0, r4, #0
  2f7558:	f789 ff64 	bl	281424 <_ZdlPv>
  2f755c:	1c20      	adds	r0, r4, #0
  2f755e:	bd10      	pop	{r4, pc}
  2f7560:	0037c648 	.word	0x0037c648
  2f7564:	000009f4 	.word	0x000009f4
  2f7568:	0000268c 	.word	0x0000268c
