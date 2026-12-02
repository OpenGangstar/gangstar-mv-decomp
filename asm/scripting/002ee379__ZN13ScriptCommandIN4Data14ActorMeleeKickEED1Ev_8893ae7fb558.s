/* _ZN13ScriptCommandIN4Data14ActorMeleeKickEED1Ev
 * ScriptCommand<Data::ActorMeleeKick>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61742
 * Address: 0x002ee379  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61742
 * Status: analysis listing
 */

002ee378 <_ZN13ScriptCommandIN4Data14ActorMeleeKickEED1Ev>:
  2ee378:	b510      	push	{r4, lr}
  2ee37a:	4b09      	ldr	r3, [pc, #36]	(2ee3a0 <_ZN13ScriptCommandIN4Data14ActorMeleeKickEED1Ev+0x28>)
  2ee37c:	4a09      	ldr	r2, [pc, #36]	(2ee3a4 <_ZN13ScriptCommandIN4Data14ActorMeleeKickEED1Ev+0x2c>)
  2ee37e:	1c04      	adds	r4, r0, #0
  2ee380:	447b      	add	r3, pc
  2ee382:	589a      	ldr	r2, [r3, r2]
  2ee384:	3208      	adds	r2, #8
  2ee386:	6002      	str	r2, [r0, #0]
  2ee388:	4a07      	ldr	r2, [pc, #28]	(2ee3a8 <_ZN13ScriptCommandIN4Data14ActorMeleeKickEED1Ev+0x30>)
  2ee38a:	589a      	ldr	r2, [r3, r2]
  2ee38c:	3208      	adds	r2, #8
  2ee38e:	6082      	str	r2, [r0, #8]
  2ee390:	6940      	ldr	r0, [r0, #20]
  2ee392:	2800      	cmp	r0, #0
  2ee394:	d001      	beq.n	2ee39a <_ZN13ScriptCommandIN4Data14ActorMeleeKickEED1Ev+0x22>
  2ee396:	f793 f83f 	bl	281418 <_ZdaPv>
  2ee39a:	1c20      	adds	r0, r4, #0
  2ee39c:	bd10      	pop	{r4, pc}
  2ee39e:	46c0      	nop			(mov r8, r8)
  2ee3a0:	00385804 	.word	0x00385804
  2ee3a4:	000007d8 	.word	0x000007d8
  2ee3a8:	00002f48 	.word	0x00002f48
