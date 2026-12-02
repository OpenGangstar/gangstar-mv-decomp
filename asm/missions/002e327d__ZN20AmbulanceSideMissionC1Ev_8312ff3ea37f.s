/* _ZN20AmbulanceSideMissionC1Ev
 * AmbulanceSideMission::AmbulanceSideMission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49820
 * Address: 0x002e327d  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:AmbulanceSideMission
 * Source file candidate: AmbulanceSideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49820
 * Status: analysis listing
 */

002e327c <_ZN20AmbulanceSideMissionC1Ev>:
  2e327c:	b570      	push	{r4, r5, r6, lr}
  2e327e:	2200      	movs	r2, #0
  2e3280:	4b10      	ldr	r3, [pc, #64]	(2e32c4 <_ZN20AmbulanceSideMissionC1Ev+0x48>)
  2e3282:	6102      	str	r2, [r0, #16]
  2e3284:	4a10      	ldr	r2, [pc, #64]	(2e32c8 <_ZN20AmbulanceSideMissionC1Ev+0x4c>)
  2e3286:	447b      	add	r3, pc
  2e3288:	2500      	movs	r5, #0
  2e328a:	589a      	ldr	r2, [r3, r2]
  2e328c:	1c04      	adds	r4, r0, #0
  2e328e:	6045      	str	r5, [r0, #4]
  2e3290:	3208      	adds	r2, #8
  2e3292:	6085      	str	r5, [r0, #8]
  2e3294:	60c5      	str	r5, [r0, #12]
  2e3296:	6145      	str	r5, [r0, #20]
  2e3298:	6185      	str	r5, [r0, #24]
  2e329a:	7705      	strb	r5, [r0, #28]
  2e329c:	6002      	str	r2, [r0, #0]
  2e329e:	6245      	str	r5, [r0, #36]
  2e32a0:	6285      	str	r5, [r0, #40]
  2e32a2:	62c5      	str	r5, [r0, #44]
  2e32a4:	f000 fa28 	bl	2e36f8 <_ZN11SideMission4initEv>
  2e32a8:	1c21      	adds	r1, r4, #0
  2e32aa:	6225      	str	r5, [r4, #32]
  2e32ac:	3124      	adds	r1, #36
  2e32ae:	202d      	movs	r0, #45
  2e32b0:	f000 fe42 	bl	2e3f38 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10CheckpointSaIS2_EE>
  2e32b4:	2334      	movs	r3, #52
  2e32b6:	54e5      	strb	r5, [r4, r3]
  2e32b8:	2335      	movs	r3, #53
  2e32ba:	6325      	str	r5, [r4, #48]
  2e32bc:	54e5      	strb	r5, [r4, r3]
  2e32be:	7725      	strb	r5, [r4, #28]
  2e32c0:	1c20      	adds	r0, r4, #0
  2e32c2:	bd70      	pop	{r4, r5, r6, pc}
  2e32c4:	003908fe 	.word	0x003908fe
  2e32c8:	00000a10 	.word	0x00000a10
