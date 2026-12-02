/* _ZNK16CollisionHelpers9Segment2D8classifyERK6b2Vec2
 * CollisionHelpers::Segment2D::classify(b2Vec2 const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57623
 * Address: 0x0029c8c9  Size: 0x52
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionHelpers
 * Source file candidate: CollisionHelpers.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57623
 * Status: analysis listing
 */

0029c8c8 <_ZNK16CollisionHelpers9Segment2D8classifyERK6b2Vec2>:
  29c8c8:	b5f0      	push	{r4, r5, r6, r7, lr}
  29c8ca:	4647      	mov	r7, r8
  29c8cc:	b480      	push	{r7}
  29c8ce:	6847      	ldr	r7, [r0, #4]
  29c8d0:	1c04      	adds	r4, r0, #0
  29c8d2:	1c0e      	adds	r6, r1, #0
  29c8d4:	1c38      	adds	r0, r7, #0
  29c8d6:	6809      	ldr	r1, [r1, #0]
  29c8d8:	f7e1 efe4 	blx	27e8a4 <_stack+0x1fe8a4>
  29c8dc:	68a5      	ldr	r5, [r4, #8]
  29c8de:	4680      	mov	r8, r0
  29c8e0:	6871      	ldr	r1, [r6, #4]
  29c8e2:	1c28      	adds	r0, r5, #0
  29c8e4:	f7e1 efde 	blx	27e8a4 <_stack+0x1fe8a4>
  29c8e8:	1c39      	adds	r1, r7, #0
  29c8ea:	1c06      	adds	r6, r0, #0
  29c8ec:	68e0      	ldr	r0, [r4, #12]
  29c8ee:	f7e1 efda 	blx	27e8a4 <_stack+0x1fe8a4>
  29c8f2:	1c01      	adds	r1, r0, #0
  29c8f4:	1c30      	adds	r0, r6, #0
  29c8f6:	f7e2 ec4a 	blx	27f18c <_stack+0x1ff18c>
  29c8fa:	1c29      	adds	r1, r5, #0
  29c8fc:	1c06      	adds	r6, r0, #0
  29c8fe:	6920      	ldr	r0, [r4, #16]
  29c900:	f7e1 efd0 	blx	27e8a4 <_stack+0x1fe8a4>
  29c904:	1c01      	adds	r1, r0, #0
  29c906:	4640      	mov	r0, r8
  29c908:	f7e2 ec40 	blx	27f18c <_stack+0x1ff18c>
  29c90c:	1c01      	adds	r1, r0, #0
  29c90e:	1c30      	adds	r0, r6, #0
  29c910:	f7e1 efc8 	blx	27e8a4 <_stack+0x1fe8a4>
  29c914:	bc04      	pop	{r2}
  29c916:	4690      	mov	r8, r2
  29c918:	bdf0      	pop	{r4, r5, r6, r7, pc}
