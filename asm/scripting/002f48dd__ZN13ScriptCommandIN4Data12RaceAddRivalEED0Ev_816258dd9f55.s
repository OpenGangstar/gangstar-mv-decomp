/* _ZN13ScriptCommandIN4Data12RaceAddRivalEED0Ev
 * ScriptCommand<Data::RaceAddRival>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69957
 * Address: 0x002f48dd  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69957
 * Status: analysis listing
 */

002f48dc <_ZN13ScriptCommandIN4Data12RaceAddRivalEED0Ev>:
  2f48dc:	b510      	push	{r4, lr}
  2f48de:	4b09      	ldr	r3, [pc, #36]	(2f4904 <_ZN13ScriptCommandIN4Data12RaceAddRivalEED0Ev+0x28>)
  2f48e0:	4a09      	ldr	r2, [pc, #36]	(2f4908 <_ZN13ScriptCommandIN4Data12RaceAddRivalEED0Ev+0x2c>)
  2f48e2:	1c04      	adds	r4, r0, #0
  2f48e4:	447b      	add	r3, pc
  2f48e6:	589a      	ldr	r2, [r3, r2]
  2f48e8:	1c13      	adds	r3, r2, #0
  2f48ea:	3308      	adds	r3, #8
  2f48ec:	323c      	adds	r2, #60
  2f48ee:	6003      	str	r3, [r0, #0]
  2f48f0:	6082      	str	r2, [r0, #8]
  2f48f2:	3008      	adds	r0, #8
  2f48f4:	f7fc ff3a 	bl	2f176c <_ZN4Data12RaceAddRivalD2Ev>
  2f48f8:	1c20      	adds	r0, r4, #0
  2f48fa:	f78c fd93 	bl	281424 <_ZdlPv>
  2f48fe:	1c20      	adds	r0, r4, #0
  2f4900:	bd10      	pop	{r4, pc}
  2f4902:	46c0      	nop			(mov r8, r8)
  2f4904:	0037f2a0 	.word	0x0037f2a0
  2f4908:	00000fc4 	.word	0x00000fc4
