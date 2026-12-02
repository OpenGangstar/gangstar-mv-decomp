/* _ZN14ScriptCommands13ActorMeleeHitD1Ev
 * ScriptCommands::ActorMeleeHit::~ActorMeleeHit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58204
 * Address: 0x002ee279  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58204
 * Status: analysis listing
 */

002ee278 <_ZN14ScriptCommands13ActorMeleeHitD1Ev>:
  2ee278:	b510      	push	{r4, lr}
  2ee27a:	4b09      	ldr	r3, [pc, #36]	(2ee2a0 <_ZN14ScriptCommands13ActorMeleeHitD1Ev+0x28>)
  2ee27c:	4a09      	ldr	r2, [pc, #36]	(2ee2a4 <_ZN14ScriptCommands13ActorMeleeHitD1Ev+0x2c>)
  2ee27e:	1c04      	adds	r4, r0, #0
  2ee280:	447b      	add	r3, pc
  2ee282:	589a      	ldr	r2, [r3, r2]
  2ee284:	3208      	adds	r2, #8
  2ee286:	6002      	str	r2, [r0, #0]
  2ee288:	4a07      	ldr	r2, [pc, #28]	(2ee2a8 <_ZN14ScriptCommands13ActorMeleeHitD1Ev+0x30>)
  2ee28a:	589a      	ldr	r2, [r3, r2]
  2ee28c:	3208      	adds	r2, #8
  2ee28e:	6082      	str	r2, [r0, #8]
  2ee290:	6940      	ldr	r0, [r0, #20]
  2ee292:	2800      	cmp	r0, #0
  2ee294:	d001      	beq.n	2ee29a <_ZN14ScriptCommands13ActorMeleeHitD1Ev+0x22>
  2ee296:	f793 f8bf 	bl	281418 <_ZdaPv>
  2ee29a:	1c20      	adds	r0, r4, #0
  2ee29c:	bd10      	pop	{r4, pc}
  2ee29e:	46c0      	nop			(mov r8, r8)
  2ee2a0:	00385904 	.word	0x00385904
  2ee2a4:	00000fd8 	.word	0x00000fd8
  2ee2a8:	00003464 	.word	0x00003464
