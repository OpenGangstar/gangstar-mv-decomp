/* _ZN13ScriptCommandIN4Data11ActorWalkToEED1Ev
 * ScriptCommand<Data::ActorWalkTo>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61792
 * Address: 0x002eddbd  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61792
 * Status: analysis listing
 */

002eddbc <_ZN13ScriptCommandIN4Data11ActorWalkToEED1Ev>:
  2eddbc:	b510      	push	{r4, lr}
  2eddbe:	4b07      	ldr	r3, [pc, #28]	(2edddc <_ZN13ScriptCommandIN4Data11ActorWalkToEED1Ev+0x20>)
  2eddc0:	4a07      	ldr	r2, [pc, #28]	(2edde0 <_ZN13ScriptCommandIN4Data11ActorWalkToEED1Ev+0x24>)
  2eddc2:	1c04      	adds	r4, r0, #0
  2eddc4:	447b      	add	r3, pc
  2eddc6:	589a      	ldr	r2, [r3, r2]
  2eddc8:	1c13      	adds	r3, r2, #0
  2eddca:	3308      	adds	r3, #8
  2eddcc:	323c      	adds	r2, #60
  2eddce:	6003      	str	r3, [r0, #0]
  2eddd0:	6082      	str	r2, [r0, #8]
  2eddd2:	3008      	adds	r0, #8
  2eddd4:	f7ff ffb2 	bl	2edd3c <_ZN4Data11ActorWalkToD2Ev>
  2eddd8:	1c20      	adds	r0, r4, #0
  2eddda:	bd10      	pop	{r4, pc}
  2edddc:	00385dc0 	.word	0x00385dc0
  2edde0:	00001a20 	.word	0x00001a20
