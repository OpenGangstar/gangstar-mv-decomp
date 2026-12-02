/* _ZN9GS3DStuff6resumeEPK12StateMachine
 * GS3DStuff::resume(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70161
 * Address: 0x002906f5  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70161
 * Status: analysis listing
 */

002906f4 <_ZN9GS3DStuff6resumeEPK12StateMachine>:
  2906f4:	b510      	push	{r4, lr}
  2906f6:	f7f1 fe87 	bl	282408 <_ZN11Application11GetInstanceEv>
  2906fa:	4b09      	ldr	r3, [pc, #36]	(290720 <_ZN9GS3DStuff6resumeEPK12StateMachine+0x2c>)
  2906fc:	4c09      	ldr	r4, [pc, #36]	(290724 <_ZN9GS3DStuff6resumeEPK12StateMachine+0x30>)
  2906fe:	58c3      	ldr	r3, [r0, r3]
  290700:	447c      	add	r4, pc
  290702:	6a18      	ldr	r0, [r3, #32]
  290704:	6803      	ldr	r3, [r0, #0]
  290706:	68db      	ldr	r3, [r3, #12]
  290708:	4798      	blx	r3
  29070a:	4b07      	ldr	r3, [pc, #28]	(290728 <_ZN9GS3DStuff6resumeEPK12StateMachine+0x34>)
  29070c:	3801      	subs	r0, #1
  29070e:	58e3      	ldr	r3, [r4, r3]
  290710:	6018      	str	r0, [r3, #0]
  290712:	4b06      	ldr	r3, [pc, #24]	(29072c <_ZN9GS3DStuff6resumeEPK12StateMachine+0x38>)
  290714:	58e3      	ldr	r3, [r4, r3]
  290716:	6818      	ldr	r0, [r3, #0]
  290718:	f0d6 fd90 	bl	36723c <_ZN15TouchScreenBase5clearEv>
  29071c:	bd10      	pop	{r4, pc}
  29071e:	46c0      	nop			(mov r8, r8)
  290720:	000179bc 	.word	0x000179bc
  290724:	003e3484 	.word	0x003e3484
  290728:	00001c40 	.word	0x00001c40
  29072c:	00000554 	.word	0x00000554
