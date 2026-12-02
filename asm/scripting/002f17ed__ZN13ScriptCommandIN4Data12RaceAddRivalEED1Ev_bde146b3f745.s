/* _ZN13ScriptCommandIN4Data12RaceAddRivalEED1Ev
 * ScriptCommand<Data::RaceAddRival>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65662
 * Address: 0x002f17ed  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65662
 * Status: analysis listing
 */

002f17ec <_ZN13ScriptCommandIN4Data12RaceAddRivalEED1Ev>:
  2f17ec:	b510      	push	{r4, lr}
  2f17ee:	4b07      	ldr	r3, [pc, #28]	(2f180c <_ZN13ScriptCommandIN4Data12RaceAddRivalEED1Ev+0x20>)
  2f17f0:	4a07      	ldr	r2, [pc, #28]	(2f1810 <_ZN13ScriptCommandIN4Data12RaceAddRivalEED1Ev+0x24>)
  2f17f2:	1c04      	adds	r4, r0, #0
  2f17f4:	447b      	add	r3, pc
  2f17f6:	589a      	ldr	r2, [r3, r2]
  2f17f8:	1c13      	adds	r3, r2, #0
  2f17fa:	3308      	adds	r3, #8
  2f17fc:	323c      	adds	r2, #60
  2f17fe:	6003      	str	r3, [r0, #0]
  2f1800:	6082      	str	r2, [r0, #8]
  2f1802:	3008      	adds	r0, #8
  2f1804:	f7ff ffb2 	bl	2f176c <_ZN4Data12RaceAddRivalD2Ev>
  2f1808:	1c20      	adds	r0, r4, #0
  2f180a:	bd10      	pop	{r4, pc}
  2f180c:	00382390 	.word	0x00382390
  2f1810:	00000fc4 	.word	0x00000fc4
