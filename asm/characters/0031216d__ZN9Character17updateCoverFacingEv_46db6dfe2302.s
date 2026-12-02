/* _ZN9Character17updateCoverFacingEv
 * Character::updateCoverFacing()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64089
 * Address: 0x0031216d  Size: 0xa4
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64089
 * Status: analysis listing
 */

0031216c <_ZN9Character17updateCoverFacingEv>:
  31216c:	b5f0      	push	{r4, r5, r6, r7, lr}
  31216e:	6803      	ldr	r3, [r0, #0]
  312170:	b08d      	sub	sp, #52
  312172:	1c04      	adds	r4, r0, #0
  312174:	ae09      	add	r6, sp, #36
  312176:	6ddb      	ldr	r3, [r3, #92]
  312178:	ad06      	add	r5, sp, #24
  31217a:	1c30      	adds	r0, r6, #0
  31217c:	1c21      	adds	r1, r4, #0
  31217e:	4798      	blx	r3
  312180:	1c28      	adds	r0, r5, #0
  312182:	1c21      	adds	r1, r4, #0
  312184:	f7fa f9c4 	bl	30c510 <_ZNK9Character14getCoverFacingEv>
  312188:	6869      	ldr	r1, [r5, #4]
  31218a:	6870      	ldr	r0, [r6, #4]
  31218c:	f76c ef26 	blx	27efdc <_stack+0x1fefdc>
  312190:	68a9      	ldr	r1, [r5, #8]
  312192:	1c07      	adds	r7, r0, #0
  312194:	68b0      	ldr	r0, [r6, #8]
  312196:	f76c ef22 	blx	27efdc <_stack+0x1fefdc>
  31219a:	9906      	ldr	r1, [sp, #24]
  31219c:	1c06      	adds	r6, r0, #0
  31219e:	9809      	ldr	r0, [sp, #36]
  3121a0:	f76c ef1c 	blx	27efdc <_stack+0x1fefdc>
  3121a4:	ad03      	add	r5, sp, #12
  3121a6:	606f      	str	r7, [r5, #4]
  3121a8:	60ae      	str	r6, [r5, #8]
  3121aa:	1c29      	adds	r1, r5, #0
  3121ac:	25f7      	movs	r5, #247
  3121ae:	9003      	str	r0, [sp, #12]
  3121b0:	2200      	movs	r2, #0
  3121b2:	1c20      	adds	r0, r4, #0
  3121b4:	00ad      	lsls	r5, r5, #2
  3121b6:	f7fb f8ed 	bl	30d394 <_ZN9Character10turnTowardERKN6glitch4core8vector3dIfEEb>
  3121ba:	5963      	ldr	r3, [r4, r5]
  3121bc:	2b01      	cmp	r3, #1
  3121be:	dd01      	ble.n	3121c4 <_ZN9Character17updateCoverFacingEv+0x58>
  3121c0:	b00d      	add	sp, #52
  3121c2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3121c4:	1c20      	adds	r0, r4, #0
  3121c6:	f7fa f953 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  3121ca:	2800      	cmp	r0, #0
  3121cc:	d0f8      	beq.n	3121c0 <_ZN9Character17updateCoverFacingEv+0x54>
  3121ce:	6822      	ldr	r2, [r4, #0]
  3121d0:	2388      	movs	r3, #136
  3121d2:	005b      	lsls	r3, r3, #1
  3121d4:	58d3      	ldr	r3, [r2, r3]
  3121d6:	1c20      	adds	r0, r4, #0
  3121d8:	4798      	blx	r3
  3121da:	2800      	cmp	r0, #0
  3121dc:	d0f0      	beq.n	3121c0 <_ZN9Character17updateCoverFacingEv+0x54>
  3121de:	5962      	ldr	r2, [r4, r5]
  3121e0:	2a01      	cmp	r2, #1
  3121e2:	d10e      	bne.n	312202 <_ZN9Character17updateCoverFacingEv+0x96>
  3121e4:	f03e fe42 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  3121e8:	23f6      	movs	r3, #246
  3121ea:	009b      	lsls	r3, r3, #2
  3121ec:	5ce3      	ldrb	r3, [r4, r3]
  3121ee:	2100      	movs	r1, #0
  3121f0:	1e5a      	subs	r2, r3, #1
  3121f2:	4193      	sbcs	r3, r2
  3121f4:	3304      	adds	r3, #4
  3121f6:	9300      	str	r3, [sp, #0]
  3121f8:	1c22      	adds	r2, r4, #0
  3121fa:	4b04      	ldr	r3, [pc, #16]	(31220c <_ZN9Character17updateCoverFacingEv+0xa0>)
  3121fc:	f03e fbd4 	bl	3509a8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  312200:	5962      	ldr	r2, [r4, r5]
  312202:	23f7      	movs	r3, #247
  312204:	009b      	lsls	r3, r3, #2
  312206:	3201      	adds	r2, #1
  312208:	50e2      	str	r2, [r4, r3]
  31220a:	e7d9      	b.n	3121c0 <_ZN9Character17updateCoverFacingEv+0x54>
  31220c:	3e99999a 	.word	0x3e99999a
