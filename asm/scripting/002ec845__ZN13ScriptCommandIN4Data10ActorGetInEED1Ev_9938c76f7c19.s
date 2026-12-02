/* _ZN13ScriptCommandIN4Data10ActorGetInEED1Ev
 * ScriptCommand<Data::ActorGetIn>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56039
 * Address: 0x002ec845  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56039
 * Status: analysis listing
 */

002ec844 <_ZN13ScriptCommandIN4Data10ActorGetInEED1Ev>:
  2ec844:	b510      	push	{r4, lr}
  2ec846:	4b07      	ldr	r3, [pc, #28]	(2ec864 <_ZN13ScriptCommandIN4Data10ActorGetInEED1Ev+0x20>)
  2ec848:	4a07      	ldr	r2, [pc, #28]	(2ec868 <_ZN13ScriptCommandIN4Data10ActorGetInEED1Ev+0x24>)
  2ec84a:	1c04      	adds	r4, r0, #0
  2ec84c:	447b      	add	r3, pc
  2ec84e:	589a      	ldr	r2, [r3, r2]
  2ec850:	1c13      	adds	r3, r2, #0
  2ec852:	3308      	adds	r3, #8
  2ec854:	323c      	adds	r2, #60
  2ec856:	6003      	str	r3, [r0, #0]
  2ec858:	6082      	str	r2, [r0, #8]
  2ec85a:	3008      	adds	r0, #8
  2ec85c:	f7ff ffb2 	bl	2ec7c4 <_ZN4Data10ActorGetInD2Ev>
  2ec860:	1c20      	adds	r0, r4, #0
  2ec862:	bd10      	pop	{r4, pc}
  2ec864:	00387338 	.word	0x00387338
  2ec868:	00002580 	.word	0x00002580
