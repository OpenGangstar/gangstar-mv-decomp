/* _ZNK7Vehicle19_accelerateVelocityEffff
 * Vehicle::_accelerateVelocity(float, float, float, float) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58969
 * Address: 0x003469a1  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58969
 * Status: analysis listing
 */

003469a0 <_ZNK7Vehicle19_accelerateVelocityEffff>:
  3469a0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  3469a2:	1c0c      	adds	r4, r1, #0
  3469a4:	1c08      	adds	r0, r1, #0
  3469a6:	1c11      	adds	r1, r2, #0
  3469a8:	1c15      	adds	r5, r2, #0
  3469aa:	1c1f      	adds	r7, r3, #0
  3469ac:	f737 ef44 	blx	27e838 <_stack+0x1fe838>
  3469b0:	2800      	cmp	r0, #0
  3469b2:	d010      	beq.n	3469d6 <_ZNK7Vehicle19_accelerateVelocityEffff+0x36>
  3469b4:	9906      	ldr	r1, [sp, #24]
  3469b6:	1c38      	adds	r0, r7, #0
  3469b8:	f738 ebe8 	blx	27f18c <_stack+0x1ff18c>
  3469bc:	1c01      	adds	r1, r0, #0
  3469be:	1c20      	adds	r0, r4, #0
  3469c0:	f737 ef70 	blx	27e8a4 <_stack+0x1fe8a4>
  3469c4:	1c29      	adds	r1, r5, #0
  3469c6:	1c06      	adds	r6, r0, #0
  3469c8:	f738 e90a 	blx	27ebe0 <_stack+0x1febe0>
  3469cc:	2800      	cmp	r0, #0
  3469ce:	d000      	beq.n	3469d2 <_ZNK7Vehicle19_accelerateVelocityEffff+0x32>
  3469d0:	1c2e      	adds	r6, r5, #0
  3469d2:	1c30      	adds	r0, r6, #0
  3469d4:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  3469d6:	1c20      	adds	r0, r4, #0
  3469d8:	1c29      	adds	r1, r5, #0
  3469da:	f738 e902 	blx	27ebe0 <_stack+0x1febe0>
  3469de:	1c26      	adds	r6, r4, #0
  3469e0:	2800      	cmp	r0, #0
  3469e2:	d0f6      	beq.n	3469d2 <_ZNK7Vehicle19_accelerateVelocityEffff+0x32>
  3469e4:	9906      	ldr	r1, [sp, #24]
  3469e6:	1c38      	adds	r0, r7, #0
  3469e8:	f738 ebd0 	blx	27f18c <_stack+0x1ff18c>
  3469ec:	1c01      	adds	r1, r0, #0
  3469ee:	1c20      	adds	r0, r4, #0
  3469f0:	f738 eaf4 	blx	27efdc <_stack+0x1fefdc>
  3469f4:	1c29      	adds	r1, r5, #0
  3469f6:	1c06      	adds	r6, r0, #0
  3469f8:	f737 ef1e 	blx	27e838 <_stack+0x1fe838>
  3469fc:	2800      	cmp	r0, #0
  3469fe:	d0e8      	beq.n	3469d2 <_ZNK7Vehicle19_accelerateVelocityEffff+0x32>
  346a00:	1c2e      	adds	r6, r5, #0
  346a02:	e7e6      	b.n	3469d2 <_ZNK7Vehicle19_accelerateVelocityEffff+0x32>
