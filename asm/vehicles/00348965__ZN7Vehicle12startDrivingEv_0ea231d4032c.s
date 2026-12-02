/* _ZN7Vehicle12startDrivingEv
 * Vehicle::startDriving()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60449
 * Address: 0x00348965  Size: 0xa4
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60449
 * Status: analysis listing
 */

00348964 <_ZN7Vehicle12startDrivingEv>:
  348964:	b570      	push	{r4, r5, r6, lr}
  348966:	22a0      	movs	r2, #160
  348968:	0092      	lsls	r2, r2, #2
  34896a:	4b24      	ldr	r3, [pc, #144]	(3489fc <_ZN7Vehicle12startDrivingEv+0x98>)
  34896c:	5881      	ldr	r1, [r0, r2]
  34896e:	4a24      	ldr	r2, [pc, #144]	(348a00 <_ZN7Vehicle12startDrivingEv+0x9c>)
  348970:	447b      	add	r3, pc
  348972:	1c04      	adds	r4, r0, #0
  348974:	589b      	ldr	r3, [r3, r2]
  348976:	681a      	ldr	r2, [r3, #0]
  348978:	1d13      	adds	r3, r2, #4
  34897a:	1e50      	subs	r0, r2, #1
  34897c:	4182      	sbcs	r2, r0
  34897e:	4252      	negs	r2, r2
  348980:	4013      	ands	r3, r2
  348982:	428b      	cmp	r3, r1
  348984:	d027      	beq.n	3489d6 <_ZN7Vehicle12startDrivingEv+0x72>
  348986:	25c0      	movs	r5, #192
  348988:	006d      	lsls	r5, r5, #1
  34898a:	5962      	ldr	r2, [r4, r5]
  34898c:	03d3      	lsls	r3, r2, #15
  34898e:	d50a      	bpl.n	3489a6 <_ZN7Vehicle12startDrivingEv+0x42>
  348990:	2101      	movs	r1, #1
  348992:	1c20      	adds	r0, r4, #0
  348994:	4249      	negs	r1, r1
  348996:	f759 f99b 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  34899a:	2201      	movs	r2, #1
  34899c:	1c20      	adds	r0, r4, #0
  34899e:	2100      	movs	r1, #0
  3489a0:	f76d ffcc 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  3489a4:	5962      	ldr	r2, [r4, r5]
  3489a6:	2110      	movs	r1, #16
  3489a8:	23c0      	movs	r3, #192
  3489aa:	430a      	orrs	r2, r1
  3489ac:	005b      	lsls	r3, r3, #1
  3489ae:	50e2      	str	r2, [r4, r3]
  3489b0:	4b14      	ldr	r3, [pc, #80]	(348a04 <_ZN7Vehicle12startDrivingEv+0xa0>)
  3489b2:	2200      	movs	r2, #0
  3489b4:	54e2      	strb	r2, [r4, r3]
  3489b6:	2399      	movs	r3, #153
  3489b8:	2200      	movs	r2, #0
  3489ba:	009b      	lsls	r3, r3, #2
  3489bc:	50e2      	str	r2, [r4, r3]
  3489be:	f745 ff3d 	bl	28e83c <_ZN9GS3DStuff11GetTrailMgrEv>
  3489c2:	23f8      	movs	r3, #248
  3489c4:	1c05      	adds	r5, r0, #0
  3489c6:	58e0      	ldr	r0, [r4, r3]
  3489c8:	f735 ef2a 	blx	27e820 <_stack+0x1fe820>
  3489cc:	1c01      	adds	r1, r0, #0
  3489ce:	1c28      	adds	r0, r5, #0
  3489d0:	f79a f966 	bl	2e2ca0 <_ZN8TrailMgr15SetSegmentWidthEf>
  3489d4:	bd70      	pop	{r4, r5, r6, pc}
  3489d6:	88a3      	ldrh	r3, [r4, #4]
  3489d8:	2204      	movs	r2, #4
  3489da:	2101      	movs	r1, #1
  3489dc:	4393      	bics	r3, r2
  3489de:	22ec      	movs	r2, #236
  3489e0:	80a3      	strh	r3, [r4, #4]
  3489e2:	0052      	lsls	r2, r2, #1
  3489e4:	23f2      	movs	r3, #242
  3489e6:	005b      	lsls	r3, r3, #1
  3489e8:	58a2      	ldr	r2, [r4, r2]
  3489ea:	50e1      	str	r1, [r4, r3]
  3489ec:	23f0      	movs	r3, #240
  3489ee:	005b      	lsls	r3, r3, #1
  3489f0:	50e2      	str	r2, [r4, r3]
  3489f2:	23f4      	movs	r3, #244
  3489f4:	005b      	lsls	r3, r3, #1
  3489f6:	54e1      	strb	r1, [r4, r3]
  3489f8:	e7c5      	b.n	348986 <_ZN7Vehicle12startDrivingEv+0x22>
  3489fa:	46c0      	nop			(mov r8, r8)
  3489fc:	0032b214 	.word	0x0032b214
  348a00:	00002844 	.word	0x00002844
  348a04:	00000225 	.word	0x00000225
