/* _ZN13ScriptCommandIN4Data11ActorFollowEED1Ev
 * ScriptCommand<Data::ActorFollow>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47088
 * Address: 0x002ed295  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47088
 * Status: analysis listing
 */

002ed294 <_ZN13ScriptCommandIN4Data11ActorFollowEED1Ev>:
  2ed294:	b510      	push	{r4, lr}
  2ed296:	4b07      	ldr	r3, [pc, #28]	(2ed2b4 <_ZN13ScriptCommandIN4Data11ActorFollowEED1Ev+0x20>)
  2ed298:	4a07      	ldr	r2, [pc, #28]	(2ed2b8 <_ZN13ScriptCommandIN4Data11ActorFollowEED1Ev+0x24>)
  2ed29a:	1c04      	adds	r4, r0, #0
  2ed29c:	447b      	add	r3, pc
  2ed29e:	589a      	ldr	r2, [r3, r2]
  2ed2a0:	1c13      	adds	r3, r2, #0
  2ed2a2:	3308      	adds	r3, #8
  2ed2a4:	323c      	adds	r2, #60
  2ed2a6:	6003      	str	r3, [r0, #0]
  2ed2a8:	6082      	str	r2, [r0, #8]
  2ed2aa:	3008      	adds	r0, #8
  2ed2ac:	f7ff ffb2 	bl	2ed214 <_ZN4Data11ActorFollowD2Ev>
  2ed2b0:	1c20      	adds	r0, r4, #0
  2ed2b2:	bd10      	pop	{r4, pc}
  2ed2b4:	003868e8 	.word	0x003868e8
  2ed2b8:	00000e00 	.word	0x00000e00
