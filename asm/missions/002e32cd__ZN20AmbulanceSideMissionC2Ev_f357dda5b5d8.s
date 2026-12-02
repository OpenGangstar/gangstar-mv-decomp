/* _ZN20AmbulanceSideMissionC2Ev
 * AmbulanceSideMission::AmbulanceSideMission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53751
 * Address: 0x002e32cd  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:AmbulanceSideMission
 * Source file candidate: AmbulanceSideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53751
 * Status: analysis listing
 */

002e32cc <_ZN20AmbulanceSideMissionC2Ev>:
  2e32cc:	b570      	push	{r4, r5, r6, lr}
  2e32ce:	2200      	movs	r2, #0
  2e32d0:	4b10      	ldr	r3, [pc, #64]	(2e3314 <_ZN20AmbulanceSideMissionC2Ev+0x48>)
  2e32d2:	6102      	str	r2, [r0, #16]
  2e32d4:	4a10      	ldr	r2, [pc, #64]	(2e3318 <_ZN20AmbulanceSideMissionC2Ev+0x4c>)
  2e32d6:	447b      	add	r3, pc
  2e32d8:	2500      	movs	r5, #0
  2e32da:	589a      	ldr	r2, [r3, r2]
  2e32dc:	1c04      	adds	r4, r0, #0
  2e32de:	6045      	str	r5, [r0, #4]
  2e32e0:	3208      	adds	r2, #8
  2e32e2:	6085      	str	r5, [r0, #8]
  2e32e4:	60c5      	str	r5, [r0, #12]
  2e32e6:	6145      	str	r5, [r0, #20]
  2e32e8:	6185      	str	r5, [r0, #24]
  2e32ea:	7705      	strb	r5, [r0, #28]
  2e32ec:	6002      	str	r2, [r0, #0]
  2e32ee:	6245      	str	r5, [r0, #36]
  2e32f0:	6285      	str	r5, [r0, #40]
  2e32f2:	62c5      	str	r5, [r0, #44]
  2e32f4:	f000 fa00 	bl	2e36f8 <_ZN11SideMission4initEv>
  2e32f8:	1c21      	adds	r1, r4, #0
  2e32fa:	6225      	str	r5, [r4, #32]
  2e32fc:	3124      	adds	r1, #36
  2e32fe:	202d      	movs	r0, #45
  2e3300:	f000 fe1a 	bl	2e3f38 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10CheckpointSaIS2_EE>
  2e3304:	2334      	movs	r3, #52
  2e3306:	54e5      	strb	r5, [r4, r3]
  2e3308:	2335      	movs	r3, #53
  2e330a:	6325      	str	r5, [r4, #48]
  2e330c:	54e5      	strb	r5, [r4, r3]
  2e330e:	7725      	strb	r5, [r4, #28]
  2e3310:	1c20      	adds	r0, r4, #0
  2e3312:	bd70      	pop	{r4, r5, r6, pc}
  2e3314:	003908ae 	.word	0x003908ae
  2e3318:	00000a10 	.word	0x00000a10
