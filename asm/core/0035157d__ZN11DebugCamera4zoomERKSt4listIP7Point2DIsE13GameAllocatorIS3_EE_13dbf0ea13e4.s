/* _ZN11DebugCamera4zoomERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE
 * DebugCamera::zoom(std::list<Point2D<short>*, GameAllocator<Point2D<short>*> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49901
 * Address: 0x0035157d  Size: 0xdc
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugCamera
 * Source file candidate: DebugCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49901
 * Status: analysis listing
 */

0035157c <_ZN11DebugCamera4zoomERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE>:
  35157c:	b5f0      	push	{r4, r5, r6, r7, lr}
  35157e:	4647      	mov	r7, r8
  351580:	b480      	push	{r7}
  351582:	680b      	ldr	r3, [r1, #0]
  351584:	1c04      	adds	r4, r0, #0
  351586:	689e      	ldr	r6, [r3, #8]
  351588:	684b      	ldr	r3, [r1, #4]
  35158a:	2206      	movs	r2, #6
  35158c:	5eb0      	ldrsh	r0, [r6, r2]
  35158e:	689d      	ldr	r5, [r3, #8]
  351590:	2206      	movs	r2, #6
  351592:	5eab      	ldrsh	r3, [r5, r2]
  351594:	1ac0      	subs	r0, r0, r3
  351596:	f72d ebfc 	blx	27ed90 <_stack+0x1fed90>
  35159a:	1c07      	adds	r7, r0, #0
  35159c:	2304      	movs	r3, #4
  35159e:	5ef0      	ldrsh	r0, [r6, r3]
  3515a0:	2204      	movs	r2, #4
  3515a2:	5eab      	ldrsh	r3, [r5, r2]
  3515a4:	1ac0      	subs	r0, r0, r3
  3515a6:	f72d ebf4 	blx	27ed90 <_stack+0x1fed90>
  3515aa:	1c01      	adds	r1, r0, #0
  3515ac:	f72d edee 	blx	27f18c <_stack+0x1ff18c>
  3515b0:	1c39      	adds	r1, r7, #0
  3515b2:	1c05      	adds	r5, r0, #0
  3515b4:	1c38      	adds	r0, r7, #0
  3515b6:	f72d edea 	blx	27f18c <_stack+0x1ff18c>
  3515ba:	1c01      	adds	r1, r0, #0
  3515bc:	1c28      	adds	r0, r5, #0
  3515be:	f72d ed0e 	blx	27efdc <_stack+0x1fefdc>
  3515c2:	f72d e87a 	blx	27e6b8 <_stack+0x1fe6b8>
  3515c6:	f72d e9e6 	blx	27e994 <_stack+0x1fe994>
  3515ca:	6b63      	ldr	r3, [r4, #52]
  3515cc:	1c06      	adds	r6, r0, #0
  3515ce:	6c25      	ldr	r5, [r4, #64]
  3515d0:	1ac0      	subs	r0, r0, r3
  3515d2:	17c2      	asrs	r2, r0, #31
  3515d4:	1880      	adds	r0, r0, r2
  3515d6:	4050      	eors	r0, r2
  3515d8:	1c2f      	adds	r7, r5, #0
  3515da:	429e      	cmp	r6, r3
  3515dc:	dd20      	ble.n	351620 <_ZN11DebugCamera4zoomERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0xa4>
  3515de:	f72d ebd8 	blx	27ed90 <_stack+0x1fed90>
  3515e2:	6c61      	ldr	r1, [r4, #68]
  3515e4:	f72d edd2 	blx	27f18c <_stack+0x1ff18c>
  3515e8:	1c01      	adds	r1, r0, #0
  3515ea:	1c28      	adds	r0, r5, #0
  3515ec:	f72d e95a 	blx	27e8a4 <_stack+0x1fe8a4>
  3515f0:	4b17      	ldr	r3, [pc, #92]	(351650 <_ZN11DebugCamera4zoomERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0xd4>)
  3515f2:	6420      	str	r0, [r4, #64]
  3515f4:	1c05      	adds	r5, r0, #0
  3515f6:	1c19      	adds	r1, r3, #0
  3515f8:	4698      	mov	r8, r3
  3515fa:	f72d eaf2 	blx	27ebe0 <_stack+0x1febe0>
  3515fe:	2800      	cmp	r0, #0
  351600:	d122      	bne.n	351648 <_ZN11DebugCamera4zoomERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0xcc>
  351602:	6366      	str	r6, [r4, #52]
  351604:	1c28      	adds	r0, r5, #0
  351606:	1c39      	adds	r1, r7, #0
  351608:	f72c efba 	blx	27e580 <_stack+0x1fe580>
  35160c:	2800      	cmp	r0, #0
  35160e:	d104      	bne.n	35161a <_ZN11DebugCamera4zoomERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x9e>
  351610:	6823      	ldr	r3, [r4, #0]
  351612:	1c20      	adds	r0, r4, #0
  351614:	1c29      	adds	r1, r5, #0
  351616:	6a5b      	ldr	r3, [r3, #36]
  351618:	4798      	blx	r3
  35161a:	bc04      	pop	{r2}
  35161c:	4690      	mov	r8, r2
  35161e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  351620:	429e      	cmp	r6, r3
  351622:	daee      	bge.n	351602 <_ZN11DebugCamera4zoomERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x86>
  351624:	f72d ebb4 	blx	27ed90 <_stack+0x1fed90>
  351628:	6c61      	ldr	r1, [r4, #68]
  35162a:	f72d edb0 	blx	27f18c <_stack+0x1ff18c>
  35162e:	1c01      	adds	r1, r0, #0
  351630:	1c28      	adds	r0, r5, #0
  351632:	f72d ecd4 	blx	27efdc <_stack+0x1fefdc>
  351636:	4b07      	ldr	r3, [pc, #28]	(351654 <_ZN11DebugCamera4zoomERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0xd8>)
  351638:	6420      	str	r0, [r4, #64]
  35163a:	1c05      	adds	r5, r0, #0
  35163c:	1c19      	adds	r1, r3, #0
  35163e:	4698      	mov	r8, r3
  351640:	f72d e8fa 	blx	27e838 <_stack+0x1fe838>
  351644:	2800      	cmp	r0, #0
  351646:	d0dc      	beq.n	351602 <_ZN11DebugCamera4zoomERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x86>
  351648:	4642      	mov	r2, r8
  35164a:	6422      	str	r2, [r4, #64]
  35164c:	4645      	mov	r5, r8
  35164e:	e7d8      	b.n	351602 <_ZN11DebugCamera4zoomERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x86>
  351650:	40c00000 	.word	0x40c00000
  351654:	42480000 	.word	0x42480000
