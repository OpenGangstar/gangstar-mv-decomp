/* _ZN9FPSCamera4zoomERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE
 * FPSCamera::zoom(std::list<Point2D<short>*, GameAllocator<Point2D<short>*> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64372
 * Address: 0x003530a5  Size: 0xdc
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FPSCamera
 * Source file candidate: FPSCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64372
 * Status: analysis listing
 */

003530a4 <_ZN9FPSCamera4zoomERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE>:
  3530a4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3530a6:	4647      	mov	r7, r8
  3530a8:	b480      	push	{r7}
  3530aa:	680b      	ldr	r3, [r1, #0]
  3530ac:	1c04      	adds	r4, r0, #0
  3530ae:	689e      	ldr	r6, [r3, #8]
  3530b0:	684b      	ldr	r3, [r1, #4]
  3530b2:	2206      	movs	r2, #6
  3530b4:	5eb0      	ldrsh	r0, [r6, r2]
  3530b6:	689d      	ldr	r5, [r3, #8]
  3530b8:	2206      	movs	r2, #6
  3530ba:	5eab      	ldrsh	r3, [r5, r2]
  3530bc:	1ac0      	subs	r0, r0, r3
  3530be:	f72b ee68 	blx	27ed90 <_stack+0x1fed90>
  3530c2:	1c07      	adds	r7, r0, #0
  3530c4:	2304      	movs	r3, #4
  3530c6:	5ef0      	ldrsh	r0, [r6, r3]
  3530c8:	2204      	movs	r2, #4
  3530ca:	5eab      	ldrsh	r3, [r5, r2]
  3530cc:	1ac0      	subs	r0, r0, r3
  3530ce:	f72b ee60 	blx	27ed90 <_stack+0x1fed90>
  3530d2:	1c01      	adds	r1, r0, #0
  3530d4:	f72c e85a 	blx	27f18c <_stack+0x1ff18c>
  3530d8:	1c39      	adds	r1, r7, #0
  3530da:	1c05      	adds	r5, r0, #0
  3530dc:	1c38      	adds	r0, r7, #0
  3530de:	f72c e856 	blx	27f18c <_stack+0x1ff18c>
  3530e2:	1c01      	adds	r1, r0, #0
  3530e4:	1c28      	adds	r0, r5, #0
  3530e6:	f72b ef7a 	blx	27efdc <_stack+0x1fefdc>
  3530ea:	f72b eae6 	blx	27e6b8 <_stack+0x1fe6b8>
  3530ee:	f72b ec52 	blx	27e994 <_stack+0x1fe994>
  3530f2:	6b63      	ldr	r3, [r4, #52]
  3530f4:	1c06      	adds	r6, r0, #0
  3530f6:	6c25      	ldr	r5, [r4, #64]
  3530f8:	1ac0      	subs	r0, r0, r3
  3530fa:	17c2      	asrs	r2, r0, #31
  3530fc:	1880      	adds	r0, r0, r2
  3530fe:	4050      	eors	r0, r2
  353100:	1c2f      	adds	r7, r5, #0
  353102:	429e      	cmp	r6, r3
  353104:	dd20      	ble.n	353148 <_ZN9FPSCamera4zoomERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0xa4>
  353106:	f72b ee44 	blx	27ed90 <_stack+0x1fed90>
  35310a:	6c61      	ldr	r1, [r4, #68]
  35310c:	f72c e83e 	blx	27f18c <_stack+0x1ff18c>
  353110:	1c01      	adds	r1, r0, #0
  353112:	1c28      	adds	r0, r5, #0
  353114:	f72b ebc6 	blx	27e8a4 <_stack+0x1fe8a4>
  353118:	4b17      	ldr	r3, [pc, #92]	(353178 <_ZN9FPSCamera4zoomERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0xd4>)
  35311a:	6420      	str	r0, [r4, #64]
  35311c:	1c05      	adds	r5, r0, #0
  35311e:	1c19      	adds	r1, r3, #0
  353120:	4698      	mov	r8, r3
  353122:	f72b ed5e 	blx	27ebe0 <_stack+0x1febe0>
  353126:	2800      	cmp	r0, #0
  353128:	d122      	bne.n	353170 <_ZN9FPSCamera4zoomERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0xcc>
  35312a:	6366      	str	r6, [r4, #52]
  35312c:	1c28      	adds	r0, r5, #0
  35312e:	1c39      	adds	r1, r7, #0
  353130:	f72b ea26 	blx	27e580 <_stack+0x1fe580>
  353134:	2800      	cmp	r0, #0
  353136:	d104      	bne.n	353142 <_ZN9FPSCamera4zoomERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x9e>
  353138:	6823      	ldr	r3, [r4, #0]
  35313a:	1c20      	adds	r0, r4, #0
  35313c:	1c29      	adds	r1, r5, #0
  35313e:	6a5b      	ldr	r3, [r3, #36]
  353140:	4798      	blx	r3
  353142:	bc04      	pop	{r2}
  353144:	4690      	mov	r8, r2
  353146:	bdf0      	pop	{r4, r5, r6, r7, pc}
  353148:	429e      	cmp	r6, r3
  35314a:	daee      	bge.n	35312a <_ZN9FPSCamera4zoomERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x86>
  35314c:	f72b ee20 	blx	27ed90 <_stack+0x1fed90>
  353150:	6c61      	ldr	r1, [r4, #68]
  353152:	f72c e81c 	blx	27f18c <_stack+0x1ff18c>
  353156:	1c01      	adds	r1, r0, #0
  353158:	1c28      	adds	r0, r5, #0
  35315a:	f72b ef40 	blx	27efdc <_stack+0x1fefdc>
  35315e:	4b07      	ldr	r3, [pc, #28]	(35317c <_ZN9FPSCamera4zoomERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0xd8>)
  353160:	6420      	str	r0, [r4, #64]
  353162:	1c05      	adds	r5, r0, #0
  353164:	1c19      	adds	r1, r3, #0
  353166:	4698      	mov	r8, r3
  353168:	f72b eb66 	blx	27e838 <_stack+0x1fe838>
  35316c:	2800      	cmp	r0, #0
  35316e:	d0dc      	beq.n	35312a <_ZN9FPSCamera4zoomERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x86>
  353170:	4642      	mov	r2, r8
  353172:	6422      	str	r2, [r4, #64]
  353174:	4645      	mov	r5, r8
  353176:	e7d8      	b.n	35312a <_ZN9FPSCamera4zoomERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x86>
  353178:	40c00000 	.word	0x40c00000
  35317c:	42480000 	.word	0x42480000
