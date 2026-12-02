/* _ZN7Vehicle11stopDrivingEv
 * Vehicle::stopDriving()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49821
 * Address: 0x0034c14d  Size: 0xdc
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49821
 * Status: analysis listing
 */

0034c14c <_ZN7Vehicle11stopDrivingEv>:
  34c14c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  34c14e:	4657      	mov	r7, sl
  34c150:	4646      	mov	r6, r8
  34c152:	b4c0      	push	{r6, r7}
  34c154:	4a32      	ldr	r2, [pc, #200]	(34c220 <_ZN7Vehicle11stopDrivingEv+0xd4>)
  34c156:	2100      	movs	r1, #0
  34c158:	1c04      	adds	r4, r0, #0
  34c15a:	4692      	mov	sl, r2
  34c15c:	f7ff ff78 	bl	34c050 <_ZN7Vehicle14_cleanupSoundsEb>
  34c160:	2384      	movs	r3, #132
  34c162:	58e3      	ldr	r3, [r4, r3]
  34c164:	44fa      	add	sl, pc
  34c166:	2b00      	cmp	r3, #0
  34c168:	dd13      	ble.n	34c192 <_ZN7Vehicle11stopDrivingEv+0x46>
  34c16a:	2384      	movs	r3, #132
  34c16c:	2600      	movs	r6, #0
  34c16e:	2500      	movs	r5, #0
  34c170:	2788      	movs	r7, #136
  34c172:	4698      	mov	r8, r3
  34c174:	59e3      	ldr	r3, [r4, r7]
  34c176:	199b      	adds	r3, r3, r6
  34c178:	6858      	ldr	r0, [r3, #4]
  34c17a:	2800      	cmp	r0, #0
  34c17c:	d003      	beq.n	34c186 <_ZN7Vehicle11stopDrivingEv+0x3a>
  34c17e:	6803      	ldr	r3, [r0, #0]
  34c180:	2100      	movs	r1, #0
  34c182:	6c9b      	ldr	r3, [r3, #72]
  34c184:	4798      	blx	r3
  34c186:	4642      	mov	r2, r8
  34c188:	58a3      	ldr	r3, [r4, r2]
  34c18a:	3501      	adds	r5, #1
  34c18c:	3648      	adds	r6, #72
  34c18e:	42ab      	cmp	r3, r5
  34c190:	dcf0      	bgt.n	34c174 <_ZN7Vehicle11stopDrivingEv+0x28>
  34c192:	23a0      	movs	r3, #160
  34c194:	009b      	lsls	r3, r3, #2
  34c196:	58e1      	ldr	r1, [r4, r3]
  34c198:	4b22      	ldr	r3, [pc, #136]	(34c224 <_ZN7Vehicle11stopDrivingEv+0xd8>)
  34c19a:	4652      	mov	r2, sl
  34c19c:	58d3      	ldr	r3, [r2, r3]
  34c19e:	681a      	ldr	r2, [r3, #0]
  34c1a0:	1d13      	adds	r3, r2, #4
  34c1a2:	1e50      	subs	r0, r2, #1
  34c1a4:	4182      	sbcs	r2, r0
  34c1a6:	4252      	negs	r2, r2
  34c1a8:	4013      	ands	r3, r2
  34c1aa:	428b      	cmp	r3, r1
  34c1ac:	d017      	beq.n	34c1de <_ZN7Vehicle11stopDrivingEv+0x92>
  34c1ae:	23c0      	movs	r3, #192
  34c1b0:	005b      	lsls	r3, r3, #1
  34c1b2:	58e2      	ldr	r2, [r4, r3]
  34c1b4:	2110      	movs	r1, #16
  34c1b6:	438a      	bics	r2, r1
  34c1b8:	50e2      	str	r2, [r4, r3]
  34c1ba:	88a2      	ldrh	r2, [r4, #4]
  34c1bc:	2304      	movs	r3, #4
  34c1be:	4313      	orrs	r3, r2
  34c1c0:	80a3      	strh	r3, [r4, #4]
  34c1c2:	23f8      	movs	r3, #248
  34c1c4:	2200      	movs	r2, #0
  34c1c6:	009b      	lsls	r3, r3, #2
  34c1c8:	50e2      	str	r2, [r4, r3]
  34c1ca:	23f7      	movs	r3, #247
  34c1cc:	009b      	lsls	r3, r3, #2
  34c1ce:	50e2      	str	r2, [r4, r3]
  34c1d0:	23fa      	movs	r3, #250
  34c1d2:	009b      	lsls	r3, r3, #2
  34c1d4:	50e2      	str	r2, [r4, r3]
  34c1d6:	bc0c      	pop	{r2, r3}
  34c1d8:	4690      	mov	r8, r2
  34c1da:	469a      	mov	sl, r3
  34c1dc:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  34c1de:	2384      	movs	r3, #132
  34c1e0:	58e3      	ldr	r3, [r4, r3]
  34c1e2:	2b00      	cmp	r3, #0
  34c1e4:	dde3      	ble.n	34c1ae <_ZN7Vehicle11stopDrivingEv+0x62>
  34c1e6:	2700      	movs	r7, #0
  34c1e8:	2384      	movs	r3, #132
  34c1ea:	2500      	movs	r5, #0
  34c1ec:	2688      	movs	r6, #136
  34c1ee:	46ba      	mov	sl, r7
  34c1f0:	4698      	mov	r8, r3
  34c1f2:	59a3      	ldr	r3, [r4, r6]
  34c1f4:	195b      	adds	r3, r3, r5
  34c1f6:	6c5b      	ldr	r3, [r3, #68]
  34c1f8:	2b00      	cmp	r3, #0
  34c1fa:	d00a      	beq.n	34c212 <_ZN7Vehicle11stopDrivingEv+0xc6>
  34c1fc:	f742 fb1e 	bl	28e83c <_ZN9GS3DStuff11GetTrailMgrEv>
  34c200:	59a3      	ldr	r3, [r4, r6]
  34c202:	195b      	adds	r3, r3, r5
  34c204:	6c59      	ldr	r1, [r3, #68]
  34c206:	f796 fced 	bl	2e2be4 <_ZN8TrailMgr9FreeTrailEP5Trail>
  34c20a:	59a3      	ldr	r3, [r4, r6]
  34c20c:	4652      	mov	r2, sl
  34c20e:	195b      	adds	r3, r3, r5
  34c210:	645a      	str	r2, [r3, #68]
  34c212:	4642      	mov	r2, r8
  34c214:	58a3      	ldr	r3, [r4, r2]
  34c216:	3701      	adds	r7, #1
  34c218:	3548      	adds	r5, #72
  34c21a:	42bb      	cmp	r3, r7
  34c21c:	dce9      	bgt.n	34c1f2 <_ZN7Vehicle11stopDrivingEv+0xa6>
  34c21e:	e7c6      	b.n	34c1ae <_ZN7Vehicle11stopDrivingEv+0x62>
  34c220:	00327a20 	.word	0x00327a20
  34c224:	00002844 	.word	0x00002844
