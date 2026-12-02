/* _ZN20AmbulanceSideMissionD2Ev
 * AmbulanceSideMission::~AmbulanceSideMission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67818
 * Address: 0x002e331d  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:AmbulanceSideMission
 * Source file candidate: AmbulanceSideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67818
 * Status: analysis listing
 */

002e331c <_ZN20AmbulanceSideMissionD2Ev>:
  2e331c:	b510      	push	{r4, lr}
  2e331e:	4b0c      	ldr	r3, [pc, #48]	(2e3350 <_ZN20AmbulanceSideMissionD2Ev+0x34>)
  2e3320:	4a0c      	ldr	r2, [pc, #48]	(2e3354 <_ZN20AmbulanceSideMissionD2Ev+0x38>)
  2e3322:	6a81      	ldr	r1, [r0, #40]
  2e3324:	447b      	add	r3, pc
  2e3326:	589a      	ldr	r2, [r3, r2]
  2e3328:	6a43      	ldr	r3, [r0, #36]
  2e332a:	1c04      	adds	r4, r0, #0
  2e332c:	3208      	adds	r2, #8
  2e332e:	6002      	str	r2, [r0, #0]
  2e3330:	428b      	cmp	r3, r1
  2e3332:	d001      	beq.n	2e3338 <_ZN20AmbulanceSideMissionD2Ev+0x1c>
  2e3334:	6283      	str	r3, [r0, #40]
  2e3336:	1c19      	adds	r1, r3, #0
  2e3338:	2900      	cmp	r1, #0
  2e333a:	d006      	beq.n	2e334a <_ZN20AmbulanceSideMissionD2Ev+0x2e>
  2e333c:	6ae2      	ldr	r2, [r4, #44]
  2e333e:	1c20      	adds	r0, r4, #0
  2e3340:	302c      	adds	r0, #44
  2e3342:	1a52      	subs	r2, r2, r1
  2e3344:	1092      	asrs	r2, r2, #2
  2e3346:	f7ff ff6f 	bl	2e3228 <_ZNSaIP10CheckpointE10deallocateEPS0_j>
  2e334a:	1c20      	adds	r0, r4, #0
  2e334c:	bd10      	pop	{r4, pc}
  2e334e:	46c0      	nop			(mov r8, r8)
  2e3350:	00390860 	.word	0x00390860
  2e3354:	00000a10 	.word	0x00000a10
