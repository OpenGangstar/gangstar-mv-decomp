/* _ZN19DeliverySideMissionC1Ev
 * DeliverySideMission::DeliverySideMission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54229
 * Address: 0x002e35c1  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:DeliverySideMission
 * Source file candidate: DeliverySideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54229
 * Status: analysis listing
 */

002e35c0 <_ZN19DeliverySideMissionC1Ev>:
  2e35c0:	b570      	push	{r4, r5, r6, lr}
  2e35c2:	2200      	movs	r2, #0
  2e35c4:	4b0e      	ldr	r3, [pc, #56]	(2e3600 <_ZN19DeliverySideMissionC1Ev+0x40>)
  2e35c6:	6102      	str	r2, [r0, #16]
  2e35c8:	4a0e      	ldr	r2, [pc, #56]	(2e3604 <_ZN19DeliverySideMissionC1Ev+0x44>)
  2e35ca:	447b      	add	r3, pc
  2e35cc:	2500      	movs	r5, #0
  2e35ce:	589a      	ldr	r2, [r3, r2]
  2e35d0:	1c04      	adds	r4, r0, #0
  2e35d2:	6045      	str	r5, [r0, #4]
  2e35d4:	3208      	adds	r2, #8
  2e35d6:	6085      	str	r5, [r0, #8]
  2e35d8:	60c5      	str	r5, [r0, #12]
  2e35da:	6145      	str	r5, [r0, #20]
  2e35dc:	6185      	str	r5, [r0, #24]
  2e35de:	7705      	strb	r5, [r0, #28]
  2e35e0:	6002      	str	r2, [r0, #0]
  2e35e2:	6205      	str	r5, [r0, #32]
  2e35e4:	6245      	str	r5, [r0, #36]
  2e35e6:	6285      	str	r5, [r0, #40]
  2e35e8:	f000 f886 	bl	2e36f8 <_ZN11SideMission4initEv>
  2e35ec:	1c21      	adds	r1, r4, #0
  2e35ee:	3120      	adds	r1, #32
  2e35f0:	202b      	movs	r0, #43
  2e35f2:	f000 fca1 	bl	2e3f38 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10CheckpointSaIS2_EE>
  2e35f6:	62e5      	str	r5, [r4, #44]
  2e35f8:	7725      	strb	r5, [r4, #28]
  2e35fa:	1c20      	adds	r0, r4, #0
  2e35fc:	bd70      	pop	{r4, r5, r6, pc}
  2e35fe:	46c0      	nop			(mov r8, r8)
  2e3600:	003905ba 	.word	0x003905ba
  2e3604:	00001464 	.word	0x00001464
