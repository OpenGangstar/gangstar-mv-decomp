/* _ZN30CustomSceneNodeAnimatorBlenderD1Ev
 * CustomSceneNodeAnimatorBlender::~CustomSceneNodeAnimatorBlender()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46287
 * Address: 0x002dc3d5  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSceneNodeAnimatorBlender
 * Source file candidate: CustomSceneNodeAnimator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46287
 * Status: analysis listing
 */

002dc3d4 <_ZN30CustomSceneNodeAnimatorBlenderD1Ev>:
  2dc3d4:	b570      	push	{r4, r5, r6, lr}
  2dc3d6:	4d14      	ldr	r5, [pc, #80]	(2dc428 <_ZN30CustomSceneNodeAnimatorBlenderD1Ev+0x54>)
  2dc3d8:	4b14      	ldr	r3, [pc, #80]	(2dc42c <_ZN30CustomSceneNodeAnimatorBlenderD1Ev+0x58>)
  2dc3da:	1c04      	adds	r4, r0, #0
  2dc3dc:	447d      	add	r5, pc
  2dc3de:	58eb      	ldr	r3, [r5, r3]
  2dc3e0:	1c1a      	adds	r2, r3, #0
  2dc3e2:	320c      	adds	r2, #12
  2dc3e4:	1c19      	adds	r1, r3, #0
  2dc3e6:	6002      	str	r2, [r0, #0]
  2dc3e8:	31cc      	adds	r1, #204
  2dc3ea:	228c      	movs	r2, #140
  2dc3ec:	5081      	str	r1, [r0, r2]
  2dc3ee:	1c1a      	adds	r2, r3, #0
  2dc3f0:	33b4      	adds	r3, #180
  2dc3f2:	6703      	str	r3, [r0, #112]
  2dc3f4:	32a0      	adds	r2, #160
  2dc3f6:	2380      	movs	r3, #128
  2dc3f8:	6042      	str	r2, [r0, #4]
  2dc3fa:	58c0      	ldr	r0, [r0, r3]
  2dc3fc:	2800      	cmp	r0, #0
  2dc3fe:	d002      	beq.n	2dc406 <_ZN30CustomSceneNodeAnimatorBlenderD1Ev+0x32>
  2dc400:	2100      	movs	r1, #0
  2dc402:	f7a4 ffd9 	bl	2813b8 <_Z10CustomFreePvi>
  2dc406:	4b0a      	ldr	r3, [pc, #40]	(2dc430 <_ZN30CustomSceneNodeAnimatorBlenderD1Ev+0x5c>)
  2dc408:	490a      	ldr	r1, [pc, #40]	(2dc434 <_ZN30CustomSceneNodeAnimatorBlenderD1Ev+0x60>)
  2dc40a:	1c20      	adds	r0, r4, #0
  2dc40c:	58eb      	ldr	r3, [r5, r3]
  2dc40e:	5869      	ldr	r1, [r5, r1]
  2dc410:	3308      	adds	r3, #8
  2dc412:	6723      	str	r3, [r4, #112]
  2dc414:	3104      	adds	r1, #4
  2dc416:	f1bc f925 	bl	498664 <_ZN6glitch7collada25CSceneNodeAnimatorBlenderD2Ev>
  2dc41a:	4b07      	ldr	r3, [pc, #28]	(2dc438 <_ZN30CustomSceneNodeAnimatorBlenderD1Ev+0x64>)
  2dc41c:	228c      	movs	r2, #140
  2dc41e:	1c20      	adds	r0, r4, #0
  2dc420:	58eb      	ldr	r3, [r5, r3]
  2dc422:	3308      	adds	r3, #8
  2dc424:	50a3      	str	r3, [r4, r2]
  2dc426:	bd70      	pop	{r4, r5, r6, pc}
  2dc428:	003977a8 	.word	0x003977a8
  2dc42c:	00001410 	.word	0x00001410
  2dc430:	00002b78 	.word	0x00002b78
  2dc434:	000032f4 	.word	0x000032f4
  2dc438:	00001f2c 	.word	0x00001f2c
