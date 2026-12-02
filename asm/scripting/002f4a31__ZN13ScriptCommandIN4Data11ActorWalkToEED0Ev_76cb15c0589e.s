/* _ZN13ScriptCommandIN4Data11ActorWalkToEED0Ev
 * ScriptCommand<Data::ActorWalkTo>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60014
 * Address: 0x002f4a31  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60014
 * Status: analysis listing
 */

002f4a30 <_ZN13ScriptCommandIN4Data11ActorWalkToEED0Ev>:
  2f4a30:	b510      	push	{r4, lr}
  2f4a32:	4b09      	ldr	r3, [pc, #36]	(2f4a58 <_ZN13ScriptCommandIN4Data11ActorWalkToEED0Ev+0x28>)
  2f4a34:	4a09      	ldr	r2, [pc, #36]	(2f4a5c <_ZN13ScriptCommandIN4Data11ActorWalkToEED0Ev+0x2c>)
  2f4a36:	1c04      	adds	r4, r0, #0
  2f4a38:	447b      	add	r3, pc
  2f4a3a:	589a      	ldr	r2, [r3, r2]
  2f4a3c:	1c13      	adds	r3, r2, #0
  2f4a3e:	3308      	adds	r3, #8
  2f4a40:	323c      	adds	r2, #60
  2f4a42:	6003      	str	r3, [r0, #0]
  2f4a44:	6082      	str	r2, [r0, #8]
  2f4a46:	3008      	adds	r0, #8
  2f4a48:	f7f9 f978 	bl	2edd3c <_ZN4Data11ActorWalkToD2Ev>
  2f4a4c:	1c20      	adds	r0, r4, #0
  2f4a4e:	f78c fce9 	bl	281424 <_ZdlPv>
  2f4a52:	1c20      	adds	r0, r4, #0
  2f4a54:	bd10      	pop	{r4, pc}
  2f4a56:	46c0      	nop			(mov r8, r8)
  2f4a58:	0037f14c 	.word	0x0037f14c
  2f4a5c:	00001a20 	.word	0x00001a20
