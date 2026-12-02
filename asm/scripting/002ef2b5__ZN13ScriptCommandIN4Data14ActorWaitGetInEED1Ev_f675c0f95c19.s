/* _ZN13ScriptCommandIN4Data14ActorWaitGetInEED1Ev
 * ScriptCommand<Data::ActorWaitGetIn>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48713
 * Address: 0x002ef2b5  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48713
 * Status: analysis listing
 */

002ef2b4 <_ZN13ScriptCommandIN4Data14ActorWaitGetInEED1Ev>:
  2ef2b4:	b510      	push	{r4, lr}
  2ef2b6:	4b07      	ldr	r3, [pc, #28]	(2ef2d4 <_ZN13ScriptCommandIN4Data14ActorWaitGetInEED1Ev+0x20>)
  2ef2b8:	4a07      	ldr	r2, [pc, #28]	(2ef2d8 <_ZN13ScriptCommandIN4Data14ActorWaitGetInEED1Ev+0x24>)
  2ef2ba:	1c04      	adds	r4, r0, #0
  2ef2bc:	447b      	add	r3, pc
  2ef2be:	589a      	ldr	r2, [r3, r2]
  2ef2c0:	1c13      	adds	r3, r2, #0
  2ef2c2:	3308      	adds	r3, #8
  2ef2c4:	323c      	adds	r2, #60
  2ef2c6:	6003      	str	r3, [r0, #0]
  2ef2c8:	6082      	str	r2, [r0, #8]
  2ef2ca:	3008      	adds	r0, #8
  2ef2cc:	f7ff ffb2 	bl	2ef234 <_ZN4Data14ActorWaitGetInD2Ev>
  2ef2d0:	1c20      	adds	r0, r4, #0
  2ef2d2:	bd10      	pop	{r4, pc}
  2ef2d4:	003848c8 	.word	0x003848c8
  2ef2d8:	00001e40 	.word	0x00001e40
