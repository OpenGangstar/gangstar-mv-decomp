/* _ZN14ScriptCommands14ActorMeleeKickD1Ev
 * ScriptCommands::ActorMeleeKick::~ActorMeleeKick()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48658
 * Address: 0x002ee331  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48658
 * Status: analysis listing
 */

002ee330 <_ZN14ScriptCommands14ActorMeleeKickD1Ev>:
  2ee330:	b510      	push	{r4, lr}
  2ee332:	4b09      	ldr	r3, [pc, #36]	(2ee358 <_ZN14ScriptCommands14ActorMeleeKickD1Ev+0x28>)
  2ee334:	4a09      	ldr	r2, [pc, #36]	(2ee35c <_ZN14ScriptCommands14ActorMeleeKickD1Ev+0x2c>)
  2ee336:	1c04      	adds	r4, r0, #0
  2ee338:	447b      	add	r3, pc
  2ee33a:	589a      	ldr	r2, [r3, r2]
  2ee33c:	3208      	adds	r2, #8
  2ee33e:	6002      	str	r2, [r0, #0]
  2ee340:	4a07      	ldr	r2, [pc, #28]	(2ee360 <_ZN14ScriptCommands14ActorMeleeKickD1Ev+0x30>)
  2ee342:	589a      	ldr	r2, [r3, r2]
  2ee344:	3208      	adds	r2, #8
  2ee346:	6082      	str	r2, [r0, #8]
  2ee348:	6940      	ldr	r0, [r0, #20]
  2ee34a:	2800      	cmp	r0, #0
  2ee34c:	d001      	beq.n	2ee352 <_ZN14ScriptCommands14ActorMeleeKickD1Ev+0x22>
  2ee34e:	f793 f863 	bl	281418 <_ZdaPv>
  2ee352:	1c20      	adds	r0, r4, #0
  2ee354:	bd10      	pop	{r4, pc}
  2ee356:	46c0      	nop			(mov r8, r8)
  2ee358:	0038584c 	.word	0x0038584c
  2ee35c:	000007d8 	.word	0x000007d8
  2ee360:	00002f48 	.word	0x00002f48
