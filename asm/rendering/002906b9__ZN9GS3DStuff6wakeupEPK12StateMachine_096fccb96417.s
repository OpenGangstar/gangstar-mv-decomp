/* _ZN9GS3DStuff6wakeupEPK12StateMachine
 * GS3DStuff::wakeup(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50037
 * Address: 0x002906b9  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50037
 * Status: analysis listing
 */

002906b8 <_ZN9GS3DStuff6wakeupEPK12StateMachine>:
  2906b8:	b510      	push	{r4, lr}
  2906ba:	f7f1 fea5 	bl	282408 <_ZN11Application11GetInstanceEv>
  2906be:	4b09      	ldr	r3, [pc, #36]	(2906e4 <_ZN9GS3DStuff6wakeupEPK12StateMachine+0x2c>)
  2906c0:	4c09      	ldr	r4, [pc, #36]	(2906e8 <_ZN9GS3DStuff6wakeupEPK12StateMachine+0x30>)
  2906c2:	58c3      	ldr	r3, [r0, r3]
  2906c4:	447c      	add	r4, pc
  2906c6:	6a18      	ldr	r0, [r3, #32]
  2906c8:	6803      	ldr	r3, [r0, #0]
  2906ca:	68db      	ldr	r3, [r3, #12]
  2906cc:	4798      	blx	r3
  2906ce:	4b07      	ldr	r3, [pc, #28]	(2906ec <_ZN9GS3DStuff6wakeupEPK12StateMachine+0x34>)
  2906d0:	3801      	subs	r0, #1
  2906d2:	58e3      	ldr	r3, [r4, r3]
  2906d4:	6018      	str	r0, [r3, #0]
  2906d6:	4b06      	ldr	r3, [pc, #24]	(2906f0 <_ZN9GS3DStuff6wakeupEPK12StateMachine+0x38>)
  2906d8:	58e3      	ldr	r3, [r4, r3]
  2906da:	6818      	ldr	r0, [r3, #0]
  2906dc:	f0d6 fdae 	bl	36723c <_ZN15TouchScreenBase5clearEv>
  2906e0:	bd10      	pop	{r4, pc}
  2906e2:	46c0      	nop			(mov r8, r8)
  2906e4:	000179bc 	.word	0x000179bc
  2906e8:	003e34c0 	.word	0x003e34c0
  2906ec:	00001c40 	.word	0x00001c40
  2906f0:	00000554 	.word	0x00000554
