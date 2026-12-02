/* _ZN14ScriptCommands15StoryWaitKilledD0Ev
 * ScriptCommands::StoryWaitKilled::~StoryWaitKilled()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53360
 * Address: 0x002f4e71  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53360
 * Status: analysis listing
 */

002f4e70 <_ZN14ScriptCommands15StoryWaitKilledD0Ev>:
  2f4e70:	b510      	push	{r4, lr}
  2f4e72:	4b09      	ldr	r3, [pc, #36]	(2f4e98 <_ZN14ScriptCommands15StoryWaitKilledD0Ev+0x28>)
  2f4e74:	4a09      	ldr	r2, [pc, #36]	(2f4e9c <_ZN14ScriptCommands15StoryWaitKilledD0Ev+0x2c>)
  2f4e76:	1c04      	adds	r4, r0, #0
  2f4e78:	447b      	add	r3, pc
  2f4e7a:	589a      	ldr	r2, [r3, r2]
  2f4e7c:	1c13      	adds	r3, r2, #0
  2f4e7e:	3308      	adds	r3, #8
  2f4e80:	323c      	adds	r2, #60
  2f4e82:	6003      	str	r3, [r0, #0]
  2f4e84:	6082      	str	r2, [r0, #8]
  2f4e86:	3008      	adds	r0, #8
  2f4e88:	f7fc fa18 	bl	2f12bc <_ZN4Data15StoryWaitKilledD2Ev>
  2f4e8c:	1c20      	adds	r0, r4, #0
  2f4e8e:	f78c fac9 	bl	281424 <_ZdlPv>
  2f4e92:	1c20      	adds	r0, r4, #0
  2f4e94:	bd10      	pop	{r4, pc}
  2f4e96:	46c0      	nop			(mov r8, r8)
  2f4e98:	0037ed0c 	.word	0x0037ed0c
  2f4e9c:	000031d0 	.word	0x000031d0
