/* _ZN14ScriptCommands12ActorSetMoodD0Ev
 * ScriptCommands::ActorSetMood::~ActorSetMood()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51227
 * Address: 0x002f8751  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51227
 * Status: analysis listing
 */

002f8750 <_ZN14ScriptCommands12ActorSetMoodD0Ev>:
  2f8750:	b510      	push	{r4, lr}
  2f8752:	4b0a      	ldr	r3, [pc, #40]	(2f877c <_ZN14ScriptCommands12ActorSetMoodD0Ev+0x2c>)
  2f8754:	4a0a      	ldr	r2, [pc, #40]	(2f8780 <_ZN14ScriptCommands12ActorSetMoodD0Ev+0x30>)
  2f8756:	1c04      	adds	r4, r0, #0
  2f8758:	447b      	add	r3, pc
  2f875a:	589a      	ldr	r2, [r3, r2]
  2f875c:	3208      	adds	r2, #8
  2f875e:	6002      	str	r2, [r0, #0]
  2f8760:	4a08      	ldr	r2, [pc, #32]	(2f8784 <_ZN14ScriptCommands12ActorSetMoodD0Ev+0x34>)
  2f8762:	589a      	ldr	r2, [r3, r2]
  2f8764:	3208      	adds	r2, #8
  2f8766:	6082      	str	r2, [r0, #8]
  2f8768:	6980      	ldr	r0, [r0, #24]
  2f876a:	2800      	cmp	r0, #0
  2f876c:	d001      	beq.n	2f8772 <_ZN14ScriptCommands12ActorSetMoodD0Ev+0x22>
  2f876e:	f788 fe53 	bl	281418 <_ZdaPv>
  2f8772:	1c20      	adds	r0, r4, #0
  2f8774:	f788 fe56 	bl	281424 <_ZdlPv>
  2f8778:	1c20      	adds	r0, r4, #0
  2f877a:	bd10      	pop	{r4, pc}
  2f877c:	0037b42c 	.word	0x0037b42c
  2f8780:	000009f4 	.word	0x000009f4
  2f8784:	0000268c 	.word	0x0000268c
