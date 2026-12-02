/* _ZNK16SceneNodeManager9getPoolIDEi
 * SceneNodeManager::getPoolID(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63699
 * Address: 0x002b33d9  Size: 0x42
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SceneNodeManager
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63699
 * Status: analysis listing
 */

002b33d8 <_ZNK16SceneNodeManager9getPoolIDEi>:
  2b33d8:	b510      	push	{r4, lr}
  2b33da:	6843      	ldr	r3, [r0, #4]
  2b33dc:	2b00      	cmp	r3, #0
  2b33de:	d016      	beq.n	2b340e <_ZNK16SceneNodeManager9getPoolIDEi+0x36>
  2b33e0:	1c04      	adds	r4, r0, #0
  2b33e2:	e004      	b.n	2b33ee <_ZNK16SceneNodeManager9getPoolIDEi+0x16>
  2b33e4:	689a      	ldr	r2, [r3, #8]
  2b33e6:	2a00      	cmp	r2, #0
  2b33e8:	d008      	beq.n	2b33fc <_ZNK16SceneNodeManager9getPoolIDEi+0x24>
  2b33ea:	1c1c      	adds	r4, r3, #0
  2b33ec:	1c13      	adds	r3, r2, #0
  2b33ee:	691a      	ldr	r2, [r3, #16]
  2b33f0:	4291      	cmp	r1, r2
  2b33f2:	ddf7      	ble.n	2b33e4 <_ZNK16SceneNodeManager9getPoolIDEi+0xc>
  2b33f4:	68da      	ldr	r2, [r3, #12]
  2b33f6:	1c23      	adds	r3, r4, #0
  2b33f8:	2a00      	cmp	r2, #0
  2b33fa:	d1f6      	bne.n	2b33ea <_ZNK16SceneNodeManager9getPoolIDEi+0x12>
  2b33fc:	4298      	cmp	r0, r3
  2b33fe:	d002      	beq.n	2b3406 <_ZNK16SceneNodeManager9getPoolIDEi+0x2e>
  2b3400:	691a      	ldr	r2, [r3, #16]
  2b3402:	4291      	cmp	r1, r2
  2b3404:	db03      	blt.n	2b340e <_ZNK16SceneNodeManager9getPoolIDEi+0x36>
  2b3406:	4298      	cmp	r0, r3
  2b3408:	d004      	beq.n	2b3414 <_ZNK16SceneNodeManager9getPoolIDEi+0x3c>
  2b340a:	6958      	ldr	r0, [r3, #20]
  2b340c:	bd10      	pop	{r4, pc}
  2b340e:	1c03      	adds	r3, r0, #0
  2b3410:	4298      	cmp	r0, r3
  2b3412:	d1fa      	bne.n	2b340a <_ZNK16SceneNodeManager9getPoolIDEi+0x32>
  2b3414:	2001      	movs	r0, #1
  2b3416:	4240      	negs	r0, r0
  2b3418:	e7f8      	b.n	2b340c <_ZNK16SceneNodeManager9getPoolIDEi+0x34>
