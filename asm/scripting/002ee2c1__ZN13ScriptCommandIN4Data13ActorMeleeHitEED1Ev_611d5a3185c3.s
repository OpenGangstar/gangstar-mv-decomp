/* _ZN13ScriptCommandIN4Data13ActorMeleeHitEED1Ev
 * ScriptCommand<Data::ActorMeleeHit>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60019
 * Address: 0x002ee2c1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60019
 * Status: analysis listing
 */

002ee2c0 <_ZN13ScriptCommandIN4Data13ActorMeleeHitEED1Ev>:
  2ee2c0:	b510      	push	{r4, lr}
  2ee2c2:	4b09      	ldr	r3, [pc, #36]	(2ee2e8 <_ZN13ScriptCommandIN4Data13ActorMeleeHitEED1Ev+0x28>)
  2ee2c4:	4a09      	ldr	r2, [pc, #36]	(2ee2ec <_ZN13ScriptCommandIN4Data13ActorMeleeHitEED1Ev+0x2c>)
  2ee2c6:	1c04      	adds	r4, r0, #0
  2ee2c8:	447b      	add	r3, pc
  2ee2ca:	589a      	ldr	r2, [r3, r2]
  2ee2cc:	3208      	adds	r2, #8
  2ee2ce:	6002      	str	r2, [r0, #0]
  2ee2d0:	4a07      	ldr	r2, [pc, #28]	(2ee2f0 <_ZN13ScriptCommandIN4Data13ActorMeleeHitEED1Ev+0x30>)
  2ee2d2:	589a      	ldr	r2, [r3, r2]
  2ee2d4:	3208      	adds	r2, #8
  2ee2d6:	6082      	str	r2, [r0, #8]
  2ee2d8:	6940      	ldr	r0, [r0, #20]
  2ee2da:	2800      	cmp	r0, #0
  2ee2dc:	d001      	beq.n	2ee2e2 <_ZN13ScriptCommandIN4Data13ActorMeleeHitEED1Ev+0x22>
  2ee2de:	f793 f89b 	bl	281418 <_ZdaPv>
  2ee2e2:	1c20      	adds	r0, r4, #0
  2ee2e4:	bd10      	pop	{r4, pc}
  2ee2e6:	46c0      	nop			(mov r8, r8)
  2ee2e8:	003858bc 	.word	0x003858bc
  2ee2ec:	00000fd8 	.word	0x00000fd8
  2ee2f0:	00003464 	.word	0x00003464
