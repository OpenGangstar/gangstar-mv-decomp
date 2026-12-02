/* _ZN13ScriptCommandIN4Data11ActorAttackEED1Ev
 * ScriptCommand<Data::ActorAttack>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46461
 * Address: 0x002ec265  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46461
 * Status: analysis listing
 */

002ec264 <_ZN13ScriptCommandIN4Data11ActorAttackEED1Ev>:
  2ec264:	b510      	push	{r4, lr}
  2ec266:	4b07      	ldr	r3, [pc, #28]	(2ec284 <_ZN13ScriptCommandIN4Data11ActorAttackEED1Ev+0x20>)
  2ec268:	4a07      	ldr	r2, [pc, #28]	(2ec288 <_ZN13ScriptCommandIN4Data11ActorAttackEED1Ev+0x24>)
  2ec26a:	1c04      	adds	r4, r0, #0
  2ec26c:	447b      	add	r3, pc
  2ec26e:	589a      	ldr	r2, [r3, r2]
  2ec270:	1c13      	adds	r3, r2, #0
  2ec272:	3308      	adds	r3, #8
  2ec274:	323c      	adds	r2, #60
  2ec276:	6003      	str	r3, [r0, #0]
  2ec278:	6082      	str	r2, [r0, #8]
  2ec27a:	3008      	adds	r0, #8
  2ec27c:	f7ff ffb2 	bl	2ec1e4 <_ZN4Data11ActorAttackD2Ev>
  2ec280:	1c20      	adds	r0, r4, #0
  2ec282:	bd10      	pop	{r4, pc}
  2ec284:	00387918 	.word	0x00387918
  2ec288:	00000af8 	.word	0x00000af8
