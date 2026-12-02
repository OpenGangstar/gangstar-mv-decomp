/* _ZN14ScriptCommands15ActorWaitGetOutD1Ev
 * ScriptCommands::ActorWaitGetOut::~ActorWaitGetOut()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59001
 * Address: 0x002ef321  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59001
 * Status: analysis listing
 */

002ef320 <_ZN14ScriptCommands15ActorWaitGetOutD1Ev>:
  2ef320:	b510      	push	{r4, lr}
  2ef322:	4b09      	ldr	r3, [pc, #36]	(2ef348 <_ZN14ScriptCommands15ActorWaitGetOutD1Ev+0x28>)
  2ef324:	4a09      	ldr	r2, [pc, #36]	(2ef34c <_ZN14ScriptCommands15ActorWaitGetOutD1Ev+0x2c>)
  2ef326:	1c04      	adds	r4, r0, #0
  2ef328:	447b      	add	r3, pc
  2ef32a:	589a      	ldr	r2, [r3, r2]
  2ef32c:	3208      	adds	r2, #8
  2ef32e:	6002      	str	r2, [r0, #0]
  2ef330:	4a07      	ldr	r2, [pc, #28]	(2ef350 <_ZN14ScriptCommands15ActorWaitGetOutD1Ev+0x30>)
  2ef332:	589a      	ldr	r2, [r3, r2]
  2ef334:	3208      	adds	r2, #8
  2ef336:	6082      	str	r2, [r0, #8]
  2ef338:	6940      	ldr	r0, [r0, #20]
  2ef33a:	2800      	cmp	r0, #0
  2ef33c:	d001      	beq.n	2ef342 <_ZN14ScriptCommands15ActorWaitGetOutD1Ev+0x22>
  2ef33e:	f792 f86b 	bl	281418 <_ZdaPv>
  2ef342:	1c20      	adds	r0, r4, #0
  2ef344:	bd10      	pop	{r4, pc}
  2ef346:	46c0      	nop			(mov r8, r8)
  2ef348:	0038485c 	.word	0x0038485c
  2ef34c:	00000b94 	.word	0x00000b94
  2ef350:	00001ba4 	.word	0x00001ba4
