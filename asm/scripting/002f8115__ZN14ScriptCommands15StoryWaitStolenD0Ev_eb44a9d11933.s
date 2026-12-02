/* _ZN14ScriptCommands15StoryWaitStolenD0Ev
 * ScriptCommands::StoryWaitStolen::~StoryWaitStolen()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54926
 * Address: 0x002f8115  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54926
 * Status: analysis listing
 */

002f8114 <_ZN14ScriptCommands15StoryWaitStolenD0Ev>:
  2f8114:	b510      	push	{r4, lr}
  2f8116:	4b0a      	ldr	r3, [pc, #40]	(2f8140 <_ZN14ScriptCommands15StoryWaitStolenD0Ev+0x2c>)
  2f8118:	4a0a      	ldr	r2, [pc, #40]	(2f8144 <_ZN14ScriptCommands15StoryWaitStolenD0Ev+0x30>)
  2f811a:	1c04      	adds	r4, r0, #0
  2f811c:	447b      	add	r3, pc
  2f811e:	589a      	ldr	r2, [r3, r2]
  2f8120:	3208      	adds	r2, #8
  2f8122:	6002      	str	r2, [r0, #0]
  2f8124:	4a08      	ldr	r2, [pc, #32]	(2f8148 <_ZN14ScriptCommands15StoryWaitStolenD0Ev+0x34>)
  2f8126:	589a      	ldr	r2, [r3, r2]
  2f8128:	3208      	adds	r2, #8
  2f812a:	6082      	str	r2, [r0, #8]
  2f812c:	6940      	ldr	r0, [r0, #20]
  2f812e:	2800      	cmp	r0, #0
  2f8130:	d001      	beq.n	2f8136 <_ZN14ScriptCommands15StoryWaitStolenD0Ev+0x22>
  2f8132:	f789 f971 	bl	281418 <_ZdaPv>
  2f8136:	1c20      	adds	r0, r4, #0
  2f8138:	f789 f974 	bl	281424 <_ZdlPv>
  2f813c:	1c20      	adds	r0, r4, #0
  2f813e:	bd10      	pop	{r4, pc}
  2f8140:	0037ba68 	.word	0x0037ba68
  2f8144:	00001ca8 	.word	0x00001ca8
  2f8148:	000029a0 	.word	0x000029a0
