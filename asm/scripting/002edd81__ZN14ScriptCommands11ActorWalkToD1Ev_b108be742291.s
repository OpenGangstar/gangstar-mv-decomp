/* _ZN14ScriptCommands11ActorWalkToD1Ev
 * ScriptCommands::ActorWalkTo::~ActorWalkTo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48689
 * Address: 0x002edd81  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48689
 * Status: analysis listing
 */

002edd80 <_ZN14ScriptCommands11ActorWalkToD1Ev>:
  2edd80:	b510      	push	{r4, lr}
  2edd82:	4b07      	ldr	r3, [pc, #28]	(2edda0 <_ZN14ScriptCommands11ActorWalkToD1Ev+0x20>)
  2edd84:	4a07      	ldr	r2, [pc, #28]	(2edda4 <_ZN14ScriptCommands11ActorWalkToD1Ev+0x24>)
  2edd86:	1c04      	adds	r4, r0, #0
  2edd88:	447b      	add	r3, pc
  2edd8a:	589a      	ldr	r2, [r3, r2]
  2edd8c:	1c13      	adds	r3, r2, #0
  2edd8e:	3308      	adds	r3, #8
  2edd90:	323c      	adds	r2, #60
  2edd92:	6003      	str	r3, [r0, #0]
  2edd94:	6082      	str	r2, [r0, #8]
  2edd96:	3008      	adds	r0, #8
  2edd98:	f7ff ffd0 	bl	2edd3c <_ZN4Data11ActorWalkToD2Ev>
  2edd9c:	1c20      	adds	r0, r4, #0
  2edd9e:	bd10      	pop	{r4, pc}
  2edda0:	00385dfc 	.word	0x00385dfc
  2edda4:	00001a20 	.word	0x00001a20
