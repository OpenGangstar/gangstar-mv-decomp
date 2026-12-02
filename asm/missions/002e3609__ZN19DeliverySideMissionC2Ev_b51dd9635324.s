/* _ZN19DeliverySideMissionC2Ev
 * DeliverySideMission::DeliverySideMission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54977
 * Address: 0x002e3609  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:DeliverySideMission
 * Source file candidate: DeliverySideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54977
 * Status: analysis listing
 */

002e3608 <_ZN19DeliverySideMissionC2Ev>:
  2e3608:	b570      	push	{r4, r5, r6, lr}
  2e360a:	2200      	movs	r2, #0
  2e360c:	4b0e      	ldr	r3, [pc, #56]	(2e3648 <_ZN19DeliverySideMissionC2Ev+0x40>)
  2e360e:	6102      	str	r2, [r0, #16]
  2e3610:	4a0e      	ldr	r2, [pc, #56]	(2e364c <_ZN19DeliverySideMissionC2Ev+0x44>)
  2e3612:	447b      	add	r3, pc
  2e3614:	2500      	movs	r5, #0
  2e3616:	589a      	ldr	r2, [r3, r2]
  2e3618:	1c04      	adds	r4, r0, #0
  2e361a:	6045      	str	r5, [r0, #4]
  2e361c:	3208      	adds	r2, #8
  2e361e:	6085      	str	r5, [r0, #8]
  2e3620:	60c5      	str	r5, [r0, #12]
  2e3622:	6145      	str	r5, [r0, #20]
  2e3624:	6185      	str	r5, [r0, #24]
  2e3626:	7705      	strb	r5, [r0, #28]
  2e3628:	6002      	str	r2, [r0, #0]
  2e362a:	6205      	str	r5, [r0, #32]
  2e362c:	6245      	str	r5, [r0, #36]
  2e362e:	6285      	str	r5, [r0, #40]
  2e3630:	f000 f862 	bl	2e36f8 <_ZN11SideMission4initEv>
  2e3634:	1c21      	adds	r1, r4, #0
  2e3636:	3120      	adds	r1, #32
  2e3638:	202b      	movs	r0, #43
  2e363a:	f000 fc7d 	bl	2e3f38 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10CheckpointSaIS2_EE>
  2e363e:	62e5      	str	r5, [r4, #44]
  2e3640:	7725      	strb	r5, [r4, #28]
  2e3642:	1c20      	adds	r0, r4, #0
  2e3644:	bd70      	pop	{r4, r5, r6, pc}
  2e3646:	46c0      	nop			(mov r8, r8)
  2e3648:	00390572 	.word	0x00390572
  2e364c:	00001464 	.word	0x00001464
