/* _ZN18BulletTraceManagerD1Ev
 * BulletTraceManager::~BulletTraceManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71511
 * Address: 0x0030b4c5  Size: 0xd0
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:BulletTraceManager
 * Source file candidate: BulletTraceManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71511
 * Status: analysis listing
 */

0030b4c4 <_ZN18BulletTraceManagerD1Ev>:
  30b4c4:	b5f0      	push	{r4, r5, r6, r7, lr}
  30b4c6:	4647      	mov	r7, r8
  30b4c8:	b480      	push	{r7}
  30b4ca:	492e      	ldr	r1, [pc, #184]	(30b584 <_ZN18BulletTraceManagerD1Ev+0xc0>)
  30b4cc:	4b2e      	ldr	r3, [pc, #184]	(30b588 <_ZN18BulletTraceManagerD1Ev+0xc4>)
  30b4ce:	27bf      	movs	r7, #191
  30b4d0:	4688      	mov	r8, r1
  30b4d2:	44f8      	add	r8, pc
  30b4d4:	4642      	mov	r2, r8
  30b4d6:	58d3      	ldr	r3, [r2, r3]
  30b4d8:	1c06      	adds	r6, r0, #0
  30b4da:	2400      	movs	r4, #0
  30b4dc:	1c1a      	adds	r2, r3, #0
  30b4de:	321c      	adds	r2, #28
  30b4e0:	6002      	str	r2, [r0, #0]
  30b4e2:	3321      	adds	r3, #33
  30b4e4:	22c0      	movs	r2, #192
  30b4e6:	0092      	lsls	r2, r2, #2
  30b4e8:	33ff      	adds	r3, #255
  30b4ea:	5083      	str	r3, [r0, r2]
  30b4ec:	00bf      	lsls	r7, r7, #2
  30b4ee:	59f3      	ldr	r3, [r6, r7]
  30b4f0:	25bf      	movs	r5, #191
  30b4f2:	00ad      	lsls	r5, r5, #2
  30b4f4:	591b      	ldr	r3, [r3, r4]
  30b4f6:	3404      	adds	r4, #4
  30b4f8:	681a      	ldr	r2, [r3, #0]
  30b4fa:	3a0c      	subs	r2, #12
  30b4fc:	6810      	ldr	r0, [r2, #0]
  30b4fe:	1818      	adds	r0, r3, r0
  30b500:	f776 fdf4 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  30b504:	2c20      	cmp	r4, #32
  30b506:	d1f2      	bne.n	30b4ee <_ZN18BulletTraceManagerD1Ev+0x2a>
  30b508:	5970      	ldr	r0, [r6, r5]
  30b50a:	2800      	cmp	r0, #0
  30b50c:	d001      	beq.n	30b512 <_ZN18BulletTraceManagerD1Ev+0x4e>
  30b50e:	f775 ff83 	bl	281418 <_ZdaPv>
  30b512:	23bf      	movs	r3, #191
  30b514:	009b      	lsls	r3, r3, #2
  30b516:	2200      	movs	r2, #0
  30b518:	50f2      	str	r2, [r6, r3]
  30b51a:	23be      	movs	r3, #190
  30b51c:	009b      	lsls	r3, r3, #2
  30b51e:	58f0      	ldr	r0, [r6, r3]
  30b520:	2800      	cmp	r0, #0
  30b522:	d001      	beq.n	30b528 <_ZN18BulletTraceManagerD1Ev+0x64>
  30b524:	f776 fde2 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  30b528:	23bd      	movs	r3, #189
  30b52a:	009b      	lsls	r3, r3, #2
  30b52c:	58f4      	ldr	r4, [r6, r3]
  30b52e:	2c00      	cmp	r4, #0
  30b530:	d004      	beq.n	30b53c <_ZN18BulletTraceManagerD1Ev+0x78>
  30b532:	6823      	ldr	r3, [r4, #0]
  30b534:	3b01      	subs	r3, #1
  30b536:	6023      	str	r3, [r4, #0]
  30b538:	2b00      	cmp	r3, #0
  30b53a:	d01c      	beq.n	30b576 <_ZN18BulletTraceManagerD1Ev+0xb2>
  30b53c:	23bc      	movs	r3, #188
  30b53e:	009b      	lsls	r3, r3, #2
  30b540:	4c12      	ldr	r4, [pc, #72]	(30b58c <_ZN18BulletTraceManagerD1Ev+0xc8>)
  30b542:	18f0      	adds	r0, r6, r3
  30b544:	f778 fb3e 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  30b548:	4641      	mov	r1, r8
  30b54a:	590c      	ldr	r4, [r1, r4]
  30b54c:	1c30      	adds	r0, r6, #0
  30b54e:	1d21      	adds	r1, r4, #4
  30b550:	f0df fa72 	bl	3eaa38 <_ZN6glitch5scene10ISceneNodeD2Ev>
  30b554:	69a3      	ldr	r3, [r4, #24]
  30b556:	69e2      	ldr	r2, [r4, #28]
  30b558:	4641      	mov	r1, r8
  30b55a:	6033      	str	r3, [r6, #0]
  30b55c:	3b0c      	subs	r3, #12
  30b55e:	681b      	ldr	r3, [r3, #0]
  30b560:	1c30      	adds	r0, r6, #0
  30b562:	50f2      	str	r2, [r6, r3]
  30b564:	4a0a      	ldr	r2, [pc, #40]	(30b590 <_ZN18BulletTraceManagerD1Ev+0xcc>)
  30b566:	23c0      	movs	r3, #192
  30b568:	009b      	lsls	r3, r3, #2
  30b56a:	588a      	ldr	r2, [r1, r2]
  30b56c:	3208      	adds	r2, #8
  30b56e:	50f2      	str	r2, [r6, r3]
  30b570:	bc04      	pop	{r2}
  30b572:	4690      	mov	r8, r2
  30b574:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30b576:	1c20      	adds	r0, r4, #0
  30b578:	f11f fab8 	bl	42aaec <_ZN6glitch5video14CVertexStreamsD1Ev>
  30b57c:	1c20      	adds	r0, r4, #0
  30b57e:	f775 ff51 	bl	281424 <_ZdlPv>
  30b582:	e7db      	b.n	30b53c <_ZN18BulletTraceManagerD1Ev+0x78>
  30b584:	003686b2 	.word	0x003686b2
  30b588:	000031a4 	.word	0x000031a4
  30b58c:	00002e18 	.word	0x00002e18
  30b590:	00001f2c 	.word	0x00001f2c
