/* _ZN14ScriptCommands14ActorWaitGetInD1Ev
 * ScriptCommands::ActorWaitGetIn::~ActorWaitGetIn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47436
 * Address: 0x002ef279  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47436
 * Status: analysis listing
 */

002ef278 <_ZN14ScriptCommands14ActorWaitGetInD1Ev>:
  2ef278:	b510      	push	{r4, lr}
  2ef27a:	4b07      	ldr	r3, [pc, #28]	(2ef298 <_ZN14ScriptCommands14ActorWaitGetInD1Ev+0x20>)
  2ef27c:	4a07      	ldr	r2, [pc, #28]	(2ef29c <_ZN14ScriptCommands14ActorWaitGetInD1Ev+0x24>)
  2ef27e:	1c04      	adds	r4, r0, #0
  2ef280:	447b      	add	r3, pc
  2ef282:	589a      	ldr	r2, [r3, r2]
  2ef284:	1c13      	adds	r3, r2, #0
  2ef286:	3308      	adds	r3, #8
  2ef288:	323c      	adds	r2, #60
  2ef28a:	6003      	str	r3, [r0, #0]
  2ef28c:	6082      	str	r2, [r0, #8]
  2ef28e:	3008      	adds	r0, #8
  2ef290:	f7ff ffd0 	bl	2ef234 <_ZN4Data14ActorWaitGetInD2Ev>
  2ef294:	1c20      	adds	r0, r4, #0
  2ef296:	bd10      	pop	{r4, pc}
  2ef298:	00384904 	.word	0x00384904
  2ef29c:	00001e40 	.word	0x00001e40
