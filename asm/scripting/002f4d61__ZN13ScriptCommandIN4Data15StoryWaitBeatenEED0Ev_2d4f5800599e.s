/* _ZN13ScriptCommandIN4Data15StoryWaitBeatenEED0Ev
 * ScriptCommand<Data::StoryWaitBeaten>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51826
 * Address: 0x002f4d61  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51826
 * Status: analysis listing
 */

002f4d60 <_ZN13ScriptCommandIN4Data15StoryWaitBeatenEED0Ev>:
  2f4d60:	b510      	push	{r4, lr}
  2f4d62:	4b09      	ldr	r3, [pc, #36]	(2f4d88 <_ZN13ScriptCommandIN4Data15StoryWaitBeatenEED0Ev+0x28>)
  2f4d64:	4a09      	ldr	r2, [pc, #36]	(2f4d8c <_ZN13ScriptCommandIN4Data15StoryWaitBeatenEED0Ev+0x2c>)
  2f4d66:	1c04      	adds	r4, r0, #0
  2f4d68:	447b      	add	r3, pc
  2f4d6a:	589a      	ldr	r2, [r3, r2]
  2f4d6c:	1c13      	adds	r3, r2, #0
  2f4d6e:	3308      	adds	r3, #8
  2f4d70:	323c      	adds	r2, #60
  2f4d72:	6003      	str	r3, [r0, #0]
  2f4d74:	6082      	str	r2, [r0, #8]
  2f4d76:	3008      	adds	r0, #8
  2f4d78:	f7fc f94c 	bl	2f1014 <_ZN4Data15StoryWaitBeatenD2Ev>
  2f4d7c:	1c20      	adds	r0, r4, #0
  2f4d7e:	f78c fb51 	bl	281424 <_ZdlPv>
  2f4d82:	1c20      	adds	r0, r4, #0
  2f4d84:	bd10      	pop	{r4, pc}
  2f4d86:	46c0      	nop			(mov r8, r8)
  2f4d88:	0037ee1c 	.word	0x0037ee1c
  2f4d8c:	00002b24 	.word	0x00002b24
