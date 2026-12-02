/* _ZN13ScriptCommandIN4Data15StoryWaitKilledEED0Ev
 * ScriptCommand<Data::StoryWaitKilled>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48902
 * Address: 0x002f4de9  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48902
 * Status: analysis listing
 */

002f4de8 <_ZN13ScriptCommandIN4Data15StoryWaitKilledEED0Ev>:
  2f4de8:	b510      	push	{r4, lr}
  2f4dea:	4b09      	ldr	r3, [pc, #36]	(2f4e10 <_ZN13ScriptCommandIN4Data15StoryWaitKilledEED0Ev+0x28>)
  2f4dec:	4a09      	ldr	r2, [pc, #36]	(2f4e14 <_ZN13ScriptCommandIN4Data15StoryWaitKilledEED0Ev+0x2c>)
  2f4dee:	1c04      	adds	r4, r0, #0
  2f4df0:	447b      	add	r3, pc
  2f4df2:	589a      	ldr	r2, [r3, r2]
  2f4df4:	1c13      	adds	r3, r2, #0
  2f4df6:	3308      	adds	r3, #8
  2f4df8:	323c      	adds	r2, #60
  2f4dfa:	6003      	str	r3, [r0, #0]
  2f4dfc:	6082      	str	r2, [r0, #8]
  2f4dfe:	3008      	adds	r0, #8
  2f4e00:	f7fc fa5c 	bl	2f12bc <_ZN4Data15StoryWaitKilledD2Ev>
  2f4e04:	1c20      	adds	r0, r4, #0
  2f4e06:	f78c fb0d 	bl	281424 <_ZdlPv>
  2f4e0a:	1c20      	adds	r0, r4, #0
  2f4e0c:	bd10      	pop	{r4, pc}
  2f4e0e:	46c0      	nop			(mov r8, r8)
  2f4e10:	0037ed94 	.word	0x0037ed94
  2f4e14:	000031d0 	.word	0x000031d0
