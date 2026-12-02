/* _ZN18BulletTraceManagerD2Ev
 * BulletTraceManager::~BulletTraceManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66586
 * Address: 0x0030b5a9  Size: 0x9e
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:BulletTraceManager
 * Source file candidate: BulletTraceManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66586
 * Status: analysis listing
 */

0030b5a8 <_ZN18BulletTraceManagerD2Ev>:
  30b5a8:	b5f0      	push	{r4, r5, r6, r7, lr}
  30b5aa:	4647      	mov	r7, r8
  30b5ac:	b480      	push	{r7}
  30b5ae:	680b      	ldr	r3, [r1, #0]
  30b5b0:	27bf      	movs	r7, #191
  30b5b2:	1c06      	adds	r6, r0, #0
  30b5b4:	6003      	str	r3, [r0, #0]
  30b5b6:	3b1c      	subs	r3, #28
  30b5b8:	681b      	ldr	r3, [r3, #0]
  30b5ba:	690a      	ldr	r2, [r1, #16]
  30b5bc:	4688      	mov	r8, r1
  30b5be:	2400      	movs	r4, #0
  30b5c0:	50c2      	str	r2, [r0, r3]
  30b5c2:	6803      	ldr	r3, [r0, #0]
  30b5c4:	694a      	ldr	r2, [r1, #20]
  30b5c6:	00bf      	lsls	r7, r7, #2
  30b5c8:	3b0c      	subs	r3, #12
  30b5ca:	681b      	ldr	r3, [r3, #0]
  30b5cc:	50c2      	str	r2, [r0, r3]
  30b5ce:	59f3      	ldr	r3, [r6, r7]
  30b5d0:	25bf      	movs	r5, #191
  30b5d2:	00ad      	lsls	r5, r5, #2
  30b5d4:	591b      	ldr	r3, [r3, r4]
  30b5d6:	3404      	adds	r4, #4
  30b5d8:	681a      	ldr	r2, [r3, #0]
  30b5da:	3a0c      	subs	r2, #12
  30b5dc:	6810      	ldr	r0, [r2, #0]
  30b5de:	1818      	adds	r0, r3, r0
  30b5e0:	f776 fd84 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  30b5e4:	2c20      	cmp	r4, #32
  30b5e6:	d1f2      	bne.n	30b5ce <_ZN18BulletTraceManagerD2Ev+0x26>
  30b5e8:	5970      	ldr	r0, [r6, r5]
  30b5ea:	2800      	cmp	r0, #0
  30b5ec:	d001      	beq.n	30b5f2 <_ZN18BulletTraceManagerD2Ev+0x4a>
  30b5ee:	f775 ff13 	bl	281418 <_ZdaPv>
  30b5f2:	23bf      	movs	r3, #191
  30b5f4:	009b      	lsls	r3, r3, #2
  30b5f6:	2200      	movs	r2, #0
  30b5f8:	50f2      	str	r2, [r6, r3]
  30b5fa:	23be      	movs	r3, #190
  30b5fc:	009b      	lsls	r3, r3, #2
  30b5fe:	58f0      	ldr	r0, [r6, r3]
  30b600:	2800      	cmp	r0, #0
  30b602:	d001      	beq.n	30b608 <_ZN18BulletTraceManagerD2Ev+0x60>
  30b604:	f776 fd72 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  30b608:	23bd      	movs	r3, #189
  30b60a:	009b      	lsls	r3, r3, #2
  30b60c:	58f4      	ldr	r4, [r6, r3]
  30b60e:	2c00      	cmp	r4, #0
  30b610:	d004      	beq.n	30b61c <_ZN18BulletTraceManagerD2Ev+0x74>
  30b612:	6823      	ldr	r3, [r4, #0]
  30b614:	3b01      	subs	r3, #1
  30b616:	6023      	str	r3, [r4, #0]
  30b618:	2b00      	cmp	r3, #0
  30b61a:	d00d      	beq.n	30b638 <_ZN18BulletTraceManagerD2Ev+0x90>
  30b61c:	21bc      	movs	r1, #188
  30b61e:	0089      	lsls	r1, r1, #2
  30b620:	1870      	adds	r0, r6, r1
  30b622:	f778 facf 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  30b626:	4641      	mov	r1, r8
  30b628:	1c30      	adds	r0, r6, #0
  30b62a:	3104      	adds	r1, #4
  30b62c:	f0df fa04 	bl	3eaa38 <_ZN6glitch5scene10ISceneNodeD2Ev>
  30b630:	1c30      	adds	r0, r6, #0
  30b632:	bc04      	pop	{r2}
  30b634:	4690      	mov	r8, r2
  30b636:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30b638:	1c20      	adds	r0, r4, #0
  30b63a:	f11f fa57 	bl	42aaec <_ZN6glitch5video14CVertexStreamsD1Ev>
  30b63e:	1c20      	adds	r0, r4, #0
  30b640:	f775 fef0 	bl	281424 <_ZdlPv>
  30b644:	e7ea      	b.n	30b61c <_ZN18BulletTraceManagerD2Ev+0x74>
