/* _ZN13VehicleCamera8goToSideEb
 * VehicleCamera::goToSide(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46015
 * Address: 0x003540bd  Size: 0x162
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:VehicleCamera
 * Source file candidate: VehicleCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46015
 * Status: analysis listing
 */

003540bc <_ZN13VehicleCamera8goToSideEb>:
  3540bc:	b5f0      	push	{r4, r5, r6, r7, lr}
  3540be:	4657      	mov	r7, sl
  3540c0:	4646      	mov	r6, r8
  3540c2:	b4c0      	push	{r6, r7}
  3540c4:	468a      	mov	sl, r1
  3540c6:	6841      	ldr	r1, [r0, #4]
  3540c8:	b097      	sub	sp, #92
  3540ca:	1c04      	adds	r4, r0, #0
  3540cc:	2900      	cmp	r1, #0
  3540ce:	d100      	bne.n	3540d2 <_ZN13VehicleCamera8goToSideEb+0x16>
  3540d0:	e094      	b.n	3541fc <_ZN13VehicleCamera8goToSideEb+0x140>
  3540d2:	680b      	ldr	r3, [r1, #0]
  3540d4:	ae13      	add	r6, sp, #76
  3540d6:	1c30      	adds	r0, r6, #0
  3540d8:	6e9b      	ldr	r3, [r3, #104]
  3540da:	4798      	blx	r3
  3540dc:	6865      	ldr	r5, [r4, #4]
  3540de:	23f0      	movs	r3, #240
  3540e0:	009b      	lsls	r3, r3, #2
  3540e2:	58e8      	ldr	r0, [r5, r3]
  3540e4:	f72a ee54 	blx	27ed90 <_stack+0x1fed90>
  3540e8:	6871      	ldr	r1, [r6, #4]
  3540ea:	1c07      	adds	r7, r0, #0
  3540ec:	f72b e84e 	blx	27f18c <_stack+0x1ff18c>
  3540f0:	68b1      	ldr	r1, [r6, #8]
  3540f2:	4680      	mov	r8, r0
  3540f4:	1c38      	adds	r0, r7, #0
  3540f6:	f72b e84a 	blx	27f18c <_stack+0x1ff18c>
  3540fa:	9913      	ldr	r1, [sp, #76]
  3540fc:	1c06      	adds	r6, r0, #0
  3540fe:	1c38      	adds	r0, r7, #0
  354100:	f72b e844 	blx	27f18c <_stack+0x1ff18c>
  354104:	4642      	mov	r2, r8
  354106:	23ef      	movs	r3, #239
  354108:	63a2      	str	r2, [r4, #56]
  35410a:	63e6      	str	r6, [r4, #60]
  35410c:	009b      	lsls	r3, r3, #2
  35410e:	6360      	str	r0, [r4, #52]
  354110:	58e8      	ldr	r0, [r5, r3]
  354112:	f72a ee3e 	blx	27ed90 <_stack+0x1fed90>
  354116:	63e0      	str	r0, [r4, #60]
  354118:	682b      	ldr	r3, [r5, #0]
  35411a:	ae10      	add	r6, sp, #64
  35411c:	1c30      	adds	r0, r6, #0
  35411e:	6ddb      	ldr	r3, [r3, #92]
  354120:	1c29      	adds	r1, r5, #0
  354122:	4798      	blx	r3
  354124:	6ba1      	ldr	r1, [r4, #56]
  354126:	6870      	ldr	r0, [r6, #4]
  354128:	f72a ef58 	blx	27efdc <_stack+0x1fefdc>
  35412c:	6be1      	ldr	r1, [r4, #60]
  35412e:	1c07      	adds	r7, r0, #0
  354130:	68b0      	ldr	r0, [r6, #8]
  354132:	f72a ef54 	blx	27efdc <_stack+0x1fefdc>
  354136:	6b61      	ldr	r1, [r4, #52]
  354138:	1c06      	adds	r6, r0, #0
  35413a:	9810      	ldr	r0, [sp, #64]
  35413c:	f72a ef4e 	blx	27efdc <_stack+0x1fefdc>
  354140:	ad0d      	add	r5, sp, #52
  354142:	900d      	str	r0, [sp, #52]
  354144:	606f      	str	r7, [r5, #4]
  354146:	60ae      	str	r6, [r5, #8]
  354148:	1c20      	adds	r0, r4, #0
  35414a:	1c29      	adds	r1, r5, #0
  35414c:	f7fb ff1c 	bl	34ff88 <_ZN6Camera9setLookAtERKN6glitch4core8vector3dIfEE>
  354150:	4653      	mov	r3, sl
  354152:	2b00      	cmp	r3, #0
  354154:	d157      	bne.n	354206 <_ZN13VehicleCamera8goToSideEb+0x14a>
  354156:	6861      	ldr	r1, [r4, #4]
  354158:	ad0a      	add	r5, sp, #40
  35415a:	1c28      	adds	r0, r5, #0
  35415c:	680b      	ldr	r3, [r1, #0]
  35415e:	6e5b      	ldr	r3, [r3, #100]
  354160:	4798      	blx	r3
  354162:	9f0a      	ldr	r7, [sp, #40]
  354164:	2380      	movs	r3, #128
  354166:	061b      	lsls	r3, r3, #24
  354168:	18fb      	adds	r3, r7, r3
  35416a:	1c1f      	adds	r7, r3, #0
  35416c:	686b      	ldr	r3, [r5, #4]
  35416e:	2280      	movs	r2, #128
  354170:	0612      	lsls	r2, r2, #24
  354172:	18d2      	adds	r2, r2, r3
  354174:	68ab      	ldr	r3, [r5, #8]
  354176:	4692      	mov	sl, r2
  354178:	2280      	movs	r2, #128
  35417a:	0612      	lsls	r2, r2, #24
  35417c:	18d2      	adds	r2, r2, r3
  35417e:	4690      	mov	r8, r2
  354180:	ab07      	add	r3, sp, #28
  354182:	4652      	mov	r2, sl
  354184:	605a      	str	r2, [r3, #4]
  354186:	4642      	mov	r2, r8
  354188:	9707      	str	r7, [sp, #28]
  35418a:	609a      	str	r2, [r3, #8]
  35418c:	6865      	ldr	r5, [r4, #4]
  35418e:	23ed      	movs	r3, #237
  354190:	009b      	lsls	r3, r3, #2
  354192:	58e8      	ldr	r0, [r5, r3]
  354194:	f72a edfc 	blx	27ed90 <_stack+0x1fed90>
  354198:	1c39      	adds	r1, r7, #0
  35419a:	1c06      	adds	r6, r0, #0
  35419c:	f72a eff6 	blx	27f18c <_stack+0x1ff18c>
  3541a0:	4651      	mov	r1, sl
  3541a2:	6420      	str	r0, [r4, #64]
  3541a4:	1c30      	adds	r0, r6, #0
  3541a6:	f72a eff2 	blx	27f18c <_stack+0x1ff18c>
  3541aa:	4641      	mov	r1, r8
  3541ac:	6460      	str	r0, [r4, #68]
  3541ae:	1c30      	adds	r0, r6, #0
  3541b0:	f72a efec 	blx	27f18c <_stack+0x1ff18c>
  3541b4:	23ee      	movs	r3, #238
  3541b6:	009b      	lsls	r3, r3, #2
  3541b8:	64a0      	str	r0, [r4, #72]
  3541ba:	58e8      	ldr	r0, [r5, r3]
  3541bc:	ae04      	add	r6, sp, #16
  3541be:	4240      	negs	r0, r0
  3541c0:	f72a ede6 	blx	27ed90 <_stack+0x1fed90>
  3541c4:	64a0      	str	r0, [r4, #72]
  3541c6:	682b      	ldr	r3, [r5, #0]
  3541c8:	1c30      	adds	r0, r6, #0
  3541ca:	1c29      	adds	r1, r5, #0
  3541cc:	6ddb      	ldr	r3, [r3, #92]
  3541ce:	4798      	blx	r3
  3541d0:	6c61      	ldr	r1, [r4, #68]
  3541d2:	6870      	ldr	r0, [r6, #4]
  3541d4:	f72a eb66 	blx	27e8a4 <_stack+0x1fe8a4>
  3541d8:	6ca1      	ldr	r1, [r4, #72]
  3541da:	1c07      	adds	r7, r0, #0
  3541dc:	68b0      	ldr	r0, [r6, #8]
  3541de:	f72a eb62 	blx	27e8a4 <_stack+0x1fe8a4>
  3541e2:	6c21      	ldr	r1, [r4, #64]
  3541e4:	1c06      	adds	r6, r0, #0
  3541e6:	9804      	ldr	r0, [sp, #16]
  3541e8:	f72a eb5c 	blx	27e8a4 <_stack+0x1fe8a4>
  3541ec:	ad01      	add	r5, sp, #4
  3541ee:	9001      	str	r0, [sp, #4]
  3541f0:	606f      	str	r7, [r5, #4]
  3541f2:	60ae      	str	r6, [r5, #8]
  3541f4:	1c20      	adds	r0, r4, #0
  3541f6:	1c29      	adds	r1, r5, #0
  3541f8:	f7fb febe 	bl	34ff78 <_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE>
  3541fc:	b017      	add	sp, #92
  3541fe:	bc0c      	pop	{r2, r3}
  354200:	4690      	mov	r8, r2
  354202:	469a      	mov	sl, r3
  354204:	bdf0      	pop	{r4, r5, r6, r7, pc}
  354206:	6861      	ldr	r1, [r4, #4]
  354208:	ad07      	add	r5, sp, #28
  35420a:	1c28      	adds	r0, r5, #0
  35420c:	680b      	ldr	r3, [r1, #0]
  35420e:	6e5b      	ldr	r3, [r3, #100]
  354210:	4798      	blx	r3
  354212:	686a      	ldr	r2, [r5, #4]
  354214:	68ad      	ldr	r5, [r5, #8]
  354216:	9f07      	ldr	r7, [sp, #28]
  354218:	4692      	mov	sl, r2
  35421a:	46a8      	mov	r8, r5
  35421c:	e7b6      	b.n	35418c <_ZN13VehicleCamera8goToSideEb+0xd0>
