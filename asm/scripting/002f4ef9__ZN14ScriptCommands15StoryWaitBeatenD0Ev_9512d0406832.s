/* _ZN14ScriptCommands15StoryWaitBeatenD0Ev
 * ScriptCommands::StoryWaitBeaten::~StoryWaitBeaten()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68753
 * Address: 0x002f4ef9  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68753
 * Status: analysis listing
 */

002f4ef8 <_ZN14ScriptCommands15StoryWaitBeatenD0Ev>:
  2f4ef8:	b510      	push	{r4, lr}
  2f4efa:	4b09      	ldr	r3, [pc, #36]	(2f4f20 <_ZN14ScriptCommands15StoryWaitBeatenD0Ev+0x28>)
  2f4efc:	4a09      	ldr	r2, [pc, #36]	(2f4f24 <_ZN14ScriptCommands15StoryWaitBeatenD0Ev+0x2c>)
  2f4efe:	1c04      	adds	r4, r0, #0
  2f4f00:	447b      	add	r3, pc
  2f4f02:	589a      	ldr	r2, [r3, r2]
  2f4f04:	1c13      	adds	r3, r2, #0
  2f4f06:	3308      	adds	r3, #8
  2f4f08:	323c      	adds	r2, #60
  2f4f0a:	6003      	str	r3, [r0, #0]
  2f4f0c:	6082      	str	r2, [r0, #8]
  2f4f0e:	3008      	adds	r0, #8
  2f4f10:	f7fc f880 	bl	2f1014 <_ZN4Data15StoryWaitBeatenD2Ev>
  2f4f14:	1c20      	adds	r0, r4, #0
  2f4f16:	f78c fa85 	bl	281424 <_ZdlPv>
  2f4f1a:	1c20      	adds	r0, r4, #0
  2f4f1c:	bd10      	pop	{r4, pc}
  2f4f1e:	46c0      	nop			(mov r8, r8)
  2f4f20:	0037ec84 	.word	0x0037ec84
  2f4f24:	00002b24 	.word	0x00002b24
