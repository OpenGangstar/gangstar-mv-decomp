/* _ZN19DeliverySideMissionD1Ev
 * DeliverySideMission::~DeliverySideMission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58854
 * Address: 0x002e3585  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:DeliverySideMission
 * Source file candidate: DeliverySideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58854
 * Status: analysis listing
 */

002e3584 <_ZN19DeliverySideMissionD1Ev>:
  2e3584:	b510      	push	{r4, lr}
  2e3586:	4b0c      	ldr	r3, [pc, #48]	(2e35b8 <_ZN19DeliverySideMissionD1Ev+0x34>)
  2e3588:	4a0c      	ldr	r2, [pc, #48]	(2e35bc <_ZN19DeliverySideMissionD1Ev+0x38>)
  2e358a:	6a41      	ldr	r1, [r0, #36]
  2e358c:	447b      	add	r3, pc
  2e358e:	589a      	ldr	r2, [r3, r2]
  2e3590:	6a03      	ldr	r3, [r0, #32]
  2e3592:	1c04      	adds	r4, r0, #0
  2e3594:	3208      	adds	r2, #8
  2e3596:	6002      	str	r2, [r0, #0]
  2e3598:	428b      	cmp	r3, r1
  2e359a:	d001      	beq.n	2e35a0 <_ZN19DeliverySideMissionD1Ev+0x1c>
  2e359c:	6243      	str	r3, [r0, #36]
  2e359e:	1c19      	adds	r1, r3, #0
  2e35a0:	2900      	cmp	r1, #0
  2e35a2:	d006      	beq.n	2e35b2 <_ZN19DeliverySideMissionD1Ev+0x2e>
  2e35a4:	6aa2      	ldr	r2, [r4, #40]
  2e35a6:	1c20      	adds	r0, r4, #0
  2e35a8:	3028      	adds	r0, #40
  2e35aa:	1a52      	subs	r2, r2, r1
  2e35ac:	1092      	asrs	r2, r2, #2
  2e35ae:	f7ff fe3b 	bl	2e3228 <_ZNSaIP10CheckpointE10deallocateEPS0_j>
  2e35b2:	1c20      	adds	r0, r4, #0
  2e35b4:	bd10      	pop	{r4, pc}
  2e35b6:	46c0      	nop			(mov r8, r8)
  2e35b8:	003905f8 	.word	0x003905f8
  2e35bc:	00001464 	.word	0x00001464
