/* _ZN15TaxiSideMission7dropOffEN6glitch4core8vector3dIfEEi
 * TaxiSideMission::dropOff(glitch::core::vector3d<float>, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69735
 * Address: 0x002e4875  Size: 0xe0
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:TaxiSideMission
 * Source file candidate: TaxiSideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69735
 * Status: analysis listing
 */

002e4874 <_ZN15TaxiSideMission7dropOffEN6glitch4core8vector3dIfEEi>:
  2e4874:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e4876:	4c33      	ldr	r4, [pc, #204]	(2e4944 <_ZN15TaxiSideMission7dropOffEN6glitch4core8vector3dIfEEi+0xd0>)
  2e4878:	6a03      	ldr	r3, [r0, #32]
  2e487a:	b085      	sub	sp, #20
  2e487c:	447c      	add	r4, pc
  2e487e:	1c05      	adds	r5, r0, #0
  2e4880:	2b00      	cmp	r3, #0
  2e4882:	d02a      	beq.n	2e48da <_ZN15TaxiSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x66>
  2e4884:	680a      	ldr	r2, [r1, #0]
  2e4886:	a801      	add	r0, sp, #4
  2e4888:	9201      	str	r2, [sp, #4]
  2e488a:	684a      	ldr	r2, [r1, #4]
  2e488c:	6042      	str	r2, [r0, #4]
  2e488e:	688a      	ldr	r2, [r1, #8]
  2e4890:	1c19      	adds	r1, r3, #0
  2e4892:	6082      	str	r2, [r0, #8]
  2e4894:	f7ff fbc2 	bl	2e401c <_ZN11SideMission19isInCheckpointRangeEN6glitch4core8vector3dIfEEP10Checkpoint>
  2e4898:	2800      	cmp	r0, #0
  2e489a:	d01e      	beq.n	2e48da <_ZN15TaxiSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x66>
  2e489c:	4f2a      	ldr	r7, [pc, #168]	(2e4948 <_ZN15TaxiSideMission7dropOffEN6glitch4core8vector3dIfEEi+0xd4>)
  2e489e:	59e6      	ldr	r6, [r4, r7]
  2e48a0:	6830      	ldr	r0, [r6, #0]
  2e48a2:	6803      	ldr	r3, [r0, #0]
  2e48a4:	6c5b      	ldr	r3, [r3, #68]
  2e48a6:	4798      	blx	r3
  2e48a8:	4b28      	ldr	r3, [pc, #160]	(2e494c <_ZN15TaxiSideMission7dropOffEN6glitch4core8vector3dIfEEi+0xd8>)
  2e48aa:	5cc3      	ldrb	r3, [r0, r3]
  2e48ac:	2b00      	cmp	r3, #0
  2e48ae:	d01a      	beq.n	2e48e6 <_ZN15TaxiSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x72>
  2e48b0:	69a8      	ldr	r0, [r5, #24]
  2e48b2:	2394      	movs	r3, #148
  2e48b4:	00db      	lsls	r3, r3, #3
  2e48b6:	5cc3      	ldrb	r3, [r0, r3]
  2e48b8:	2b00      	cmp	r3, #0
  2e48ba:	d122      	bne.n	2e4902 <_ZN15TaxiSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x8e>
  2e48bc:	4b24      	ldr	r3, [pc, #144]	(2e4950 <_ZN15TaxiSideMission7dropOffEN6glitch4core8vector3dIfEEi+0xdc>)
  2e48be:	58c3      	ldr	r3, [r0, r3]
  2e48c0:	019a      	lsls	r2, r3, #6
  2e48c2:	d437      	bmi.n	2e4934 <_ZN15TaxiSideMission7dropOffEN6glitch4core8vector3dIfEEi+0xc0>
  2e48c4:	59e3      	ldr	r3, [r4, r7]
  2e48c6:	6818      	ldr	r0, [r3, #0]
  2e48c8:	6803      	ldr	r3, [r0, #0]
  2e48ca:	6c5b      	ldr	r3, [r3, #68]
  2e48cc:	4798      	blx	r3
  2e48ce:	f063 fa79 	bl	347dc4 <_ZN7Vehicle8mobilizeEv>
  2e48d2:	2300      	movs	r3, #0
  2e48d4:	626b      	str	r3, [r5, #36]
  2e48d6:	2001      	movs	r0, #1
  2e48d8:	e003      	b.n	2e48e2 <_ZN15TaxiSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x6e>
  2e48da:	6a6b      	ldr	r3, [r5, #36]
  2e48dc:	2b00      	cmp	r3, #0
  2e48de:	dcdd      	bgt.n	2e489c <_ZN15TaxiSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x28>
  2e48e0:	2000      	movs	r0, #0
  2e48e2:	b005      	add	sp, #20
  2e48e4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e48e6:	6830      	ldr	r0, [r6, #0]
  2e48e8:	6803      	ldr	r3, [r0, #0]
  2e48ea:	6c5b      	ldr	r3, [r3, #68]
  2e48ec:	4798      	blx	r3
  2e48ee:	f063 fa35 	bl	347d5c <_ZN7Vehicle10immobilizeEv>
  2e48f2:	1c28      	adds	r0, r5, #0
  2e48f4:	3020      	adds	r0, #32
  2e48f6:	f7ff faad 	bl	2e3e54 <_ZN11SideMission16removeCheckpointERP10Checkpoint>
  2e48fa:	2301      	movs	r3, #1
  2e48fc:	626b      	str	r3, [r5, #36]
  2e48fe:	2000      	movs	r0, #0
  2e4900:	e7ef      	b.n	2e48e2 <_ZN15TaxiSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x6e>
  2e4902:	2100      	movs	r1, #0
  2e4904:	f028 fb80 	bl	30d008 <_ZN9Character8shutDownEb>
  2e4908:	69aa      	ldr	r2, [r5, #24]
  2e490a:	23ce      	movs	r3, #206
  2e490c:	00db      	lsls	r3, r3, #3
  2e490e:	2102      	movs	r1, #2
  2e4910:	50d1      	str	r1, [r2, r3]
  2e4912:	69a8      	ldr	r0, [r5, #24]
  2e4914:	23ae      	movs	r3, #174
  2e4916:	005b      	lsls	r3, r3, #1
  2e4918:	6802      	ldr	r2, [r0, #0]
  2e491a:	2100      	movs	r1, #0
  2e491c:	58d3      	ldr	r3, [r2, r3]
  2e491e:	4798      	blx	r3
  2e4920:	69a8      	ldr	r0, [r5, #24]
  2e4922:	f029 faf7 	bl	30df14 <_ZN9Character11stopDrivingEv>
  2e4926:	69ab      	ldr	r3, [r5, #24]
  2e4928:	2280      	movs	r2, #128
  2e492a:	2000      	movs	r0, #0
  2e492c:	8899      	ldrh	r1, [r3, #4]
  2e492e:	430a      	orrs	r2, r1
  2e4930:	809a      	strh	r2, [r3, #4]
  2e4932:	e7d6      	b.n	2e48e2 <_ZN15TaxiSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x6e>
  2e4934:	6802      	ldr	r2, [r0, #0]
  2e4936:	2386      	movs	r3, #134
  2e4938:	005b      	lsls	r3, r3, #1
  2e493a:	58d3      	ldr	r3, [r2, r3]
  2e493c:	4798      	blx	r3
  2e493e:	2800      	cmp	r0, #0
  2e4940:	d1ce      	bne.n	2e48e0 <_ZN15TaxiSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x6c>
  2e4942:	e7bf      	b.n	2e48c4 <_ZN15TaxiSideMission7dropOffEN6glitch4core8vector3dIfEEi+0x50>
  2e4944:	0038f308 	.word	0x0038f308
  2e4948:	00002844 	.word	0x00002844
  2e494c:	000003fb 	.word	0x000003fb
  2e4950:	00000584 	.word	0x00000584
