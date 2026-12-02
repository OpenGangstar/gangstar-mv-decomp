/* _ZN13ScriptCommandIN4Data15StoryWaitBeatenEED1Ev
 * ScriptCommand<Data::StoryWaitBeaten>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50751
 * Address: 0x002f10b5  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50751
 * Status: analysis listing
 */

002f10b4 <_ZN13ScriptCommandIN4Data15StoryWaitBeatenEED1Ev>:
  2f10b4:	b510      	push	{r4, lr}
  2f10b6:	4b07      	ldr	r3, [pc, #28]	(2f10d4 <_ZN13ScriptCommandIN4Data15StoryWaitBeatenEED1Ev+0x20>)
  2f10b8:	4a07      	ldr	r2, [pc, #28]	(2f10d8 <_ZN13ScriptCommandIN4Data15StoryWaitBeatenEED1Ev+0x24>)
  2f10ba:	1c04      	adds	r4, r0, #0
  2f10bc:	447b      	add	r3, pc
  2f10be:	589a      	ldr	r2, [r3, r2]
  2f10c0:	1c13      	adds	r3, r2, #0
  2f10c2:	3308      	adds	r3, #8
  2f10c4:	323c      	adds	r2, #60
  2f10c6:	6003      	str	r3, [r0, #0]
  2f10c8:	6082      	str	r2, [r0, #8]
  2f10ca:	3008      	adds	r0, #8
  2f10cc:	f7ff ffa2 	bl	2f1014 <_ZN4Data15StoryWaitBeatenD2Ev>
  2f10d0:	1c20      	adds	r0, r4, #0
  2f10d2:	bd10      	pop	{r4, pc}
  2f10d4:	00382ac8 	.word	0x00382ac8
  2f10d8:	00002b24 	.word	0x00002b24
