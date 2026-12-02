/* _ZN14ScriptCommands12ActorSetMoodD1Ev
 * ScriptCommands::ActorSetMood::~ActorSetMood()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56355
 * Address: 0x002ed6b9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56355
 * Status: analysis listing
 */

002ed6b8 <_ZN14ScriptCommands12ActorSetMoodD1Ev>:
  2ed6b8:	b510      	push	{r4, lr}
  2ed6ba:	4b09      	ldr	r3, [pc, #36]	(2ed6e0 <_ZN14ScriptCommands12ActorSetMoodD1Ev+0x28>)
  2ed6bc:	4a09      	ldr	r2, [pc, #36]	(2ed6e4 <_ZN14ScriptCommands12ActorSetMoodD1Ev+0x2c>)
  2ed6be:	1c04      	adds	r4, r0, #0
  2ed6c0:	447b      	add	r3, pc
  2ed6c2:	589a      	ldr	r2, [r3, r2]
  2ed6c4:	3208      	adds	r2, #8
  2ed6c6:	6002      	str	r2, [r0, #0]
  2ed6c8:	4a07      	ldr	r2, [pc, #28]	(2ed6e8 <_ZN14ScriptCommands12ActorSetMoodD1Ev+0x30>)
  2ed6ca:	589a      	ldr	r2, [r3, r2]
  2ed6cc:	3208      	adds	r2, #8
  2ed6ce:	6082      	str	r2, [r0, #8]
  2ed6d0:	6980      	ldr	r0, [r0, #24]
  2ed6d2:	2800      	cmp	r0, #0
  2ed6d4:	d001      	beq.n	2ed6da <_ZN14ScriptCommands12ActorSetMoodD1Ev+0x22>
  2ed6d6:	f793 fe9f 	bl	281418 <_ZdaPv>
  2ed6da:	1c20      	adds	r0, r4, #0
  2ed6dc:	bd10      	pop	{r4, pc}
  2ed6de:	46c0      	nop			(mov r8, r8)
  2ed6e0:	003864c4 	.word	0x003864c4
  2ed6e4:	000009f4 	.word	0x000009f4
  2ed6e8:	0000268c 	.word	0x0000268c
