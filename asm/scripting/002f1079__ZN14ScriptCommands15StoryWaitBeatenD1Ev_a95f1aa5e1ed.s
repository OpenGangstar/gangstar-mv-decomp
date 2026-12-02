/* _ZN14ScriptCommands15StoryWaitBeatenD1Ev
 * ScriptCommands::StoryWaitBeaten::~StoryWaitBeaten()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60779
 * Address: 0x002f1079  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60779
 * Status: analysis listing
 */

002f1078 <_ZN14ScriptCommands15StoryWaitBeatenD1Ev>:
  2f1078:	b510      	push	{r4, lr}
  2f107a:	4b07      	ldr	r3, [pc, #28]	(2f1098 <_ZN14ScriptCommands15StoryWaitBeatenD1Ev+0x20>)
  2f107c:	4a07      	ldr	r2, [pc, #28]	(2f109c <_ZN14ScriptCommands15StoryWaitBeatenD1Ev+0x24>)
  2f107e:	1c04      	adds	r4, r0, #0
  2f1080:	447b      	add	r3, pc
  2f1082:	589a      	ldr	r2, [r3, r2]
  2f1084:	1c13      	adds	r3, r2, #0
  2f1086:	3308      	adds	r3, #8
  2f1088:	323c      	adds	r2, #60
  2f108a:	6003      	str	r3, [r0, #0]
  2f108c:	6082      	str	r2, [r0, #8]
  2f108e:	3008      	adds	r0, #8
  2f1090:	f7ff ffc0 	bl	2f1014 <_ZN4Data15StoryWaitBeatenD2Ev>
  2f1094:	1c20      	adds	r0, r4, #0
  2f1096:	bd10      	pop	{r4, pc}
  2f1098:	00382b04 	.word	0x00382b04
  2f109c:	00002b24 	.word	0x00002b24
