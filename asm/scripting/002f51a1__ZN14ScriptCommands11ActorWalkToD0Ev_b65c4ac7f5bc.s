/* _ZN14ScriptCommands11ActorWalkToD0Ev
 * ScriptCommands::ActorWalkTo::~ActorWalkTo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69935
 * Address: 0x002f51a1  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69935
 * Status: analysis listing
 */

002f51a0 <_ZN14ScriptCommands11ActorWalkToD0Ev>:
  2f51a0:	b510      	push	{r4, lr}
  2f51a2:	4b09      	ldr	r3, [pc, #36]	(2f51c8 <_ZN14ScriptCommands11ActorWalkToD0Ev+0x28>)
  2f51a4:	4a09      	ldr	r2, [pc, #36]	(2f51cc <_ZN14ScriptCommands11ActorWalkToD0Ev+0x2c>)
  2f51a6:	1c04      	adds	r4, r0, #0
  2f51a8:	447b      	add	r3, pc
  2f51aa:	589a      	ldr	r2, [r3, r2]
  2f51ac:	1c13      	adds	r3, r2, #0
  2f51ae:	3308      	adds	r3, #8
  2f51b0:	323c      	adds	r2, #60
  2f51b2:	6003      	str	r3, [r0, #0]
  2f51b4:	6082      	str	r2, [r0, #8]
  2f51b6:	3008      	adds	r0, #8
  2f51b8:	f7f8 fdc0 	bl	2edd3c <_ZN4Data11ActorWalkToD2Ev>
  2f51bc:	1c20      	adds	r0, r4, #0
  2f51be:	f78c f931 	bl	281424 <_ZdlPv>
  2f51c2:	1c20      	adds	r0, r4, #0
  2f51c4:	bd10      	pop	{r4, pc}
  2f51c6:	46c0      	nop			(mov r8, r8)
  2f51c8:	0037e9dc 	.word	0x0037e9dc
  2f51cc:	00001a20 	.word	0x00001a20
