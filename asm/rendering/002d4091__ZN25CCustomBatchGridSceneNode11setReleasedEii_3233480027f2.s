/* _ZN25CCustomBatchGridSceneNode11setReleasedEii
 * CCustomBatchGridSceneNode::setReleased(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48914
 * Address: 0x002d4091  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomBatchGridSceneNode
 * Source file candidate: CCustomBatchGridSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48914
 * Status: analysis listing
 */

002d4090 <_ZN25CCustomBatchGridSceneNode11setReleasedEii>:
  2d4090:	b570      	push	{r4, r5, r6, lr}
  2d4092:	b086      	sub	sp, #24
  2d4094:	1c16      	adds	r6, r2, #0
  2d4096:	2382      	movs	r3, #130
  2d4098:	aa02      	add	r2, sp, #8
  2d409a:	6056      	str	r6, [r2, #4]
  2d409c:	9102      	str	r1, [sp, #8]
  2d409e:	009b      	lsls	r3, r3, #2
  2d40a0:	1c04      	adds	r4, r0, #0
  2d40a2:	1c0d      	adds	r5, r1, #0
  2d40a4:	58c1      	ldr	r1, [r0, r3]
  2d40a6:	2083      	movs	r0, #131
  2d40a8:	0080      	lsls	r0, r0, #2
  2d40aa:	5820      	ldr	r0, [r4, r0]
  2d40ac:	4281      	cmp	r1, r0
  2d40ae:	d017      	beq.n	2d40e0 <_ZN25CCustomBatchGridSceneNode11setReleasedEii+0x50>
  2d40b0:	600d      	str	r5, [r1, #0]
  2d40b2:	604e      	str	r6, [r1, #4]
  2d40b4:	58e2      	ldr	r2, [r4, r3]
  2d40b6:	3208      	adds	r2, #8
  2d40b8:	50e2      	str	r2, [r4, r3]
  2d40ba:	22ae      	movs	r2, #174
  2d40bc:	0052      	lsls	r2, r2, #1
  2d40be:	58a2      	ldr	r2, [r4, r2]
  2d40c0:	23ec      	movs	r3, #236
  2d40c2:	005b      	lsls	r3, r3, #1
  2d40c4:	4356      	muls	r6, r2
  2d40c6:	a904      	add	r1, sp, #16
  2d40c8:	1975      	adds	r5, r6, r5
  2d40ca:	0068      	lsls	r0, r5, #1
  2d40cc:	1945      	adds	r5, r0, r5
  2d40ce:	58e0      	ldr	r0, [r4, r3]
  2d40d0:	00ad      	lsls	r5, r5, #2
  2d40d2:	2300      	movs	r3, #0
  2d40d4:	1940      	adds	r0, r0, r5
  2d40d6:	9304      	str	r3, [sp, #16]
  2d40d8:	f7fc ff36 	bl	2d0f48 <_ZNSt6vectorIPN6glitch5scene10CBatchMesh8SSegmentE13GameAllocatorIS4_EE6resizeEjRKS4_.clone.13>
  2d40dc:	b006      	add	sp, #24
  2d40de:	bd70      	pop	{r4, r5, r6, pc}
  2d40e0:	2381      	movs	r3, #129
  2d40e2:	009b      	lsls	r3, r3, #2
  2d40e4:	18e0      	adds	r0, r4, r3
  2d40e6:	2301      	movs	r3, #1
  2d40e8:	9300      	str	r3, [sp, #0]
  2d40ea:	9301      	str	r3, [sp, #4]
  2d40ec:	ab05      	add	r3, sp, #20
  2d40ee:	f7ff feef 	bl	2d3ed0 <_ZNSt6vectorIN6glitch4core10position2dIiEESaIS3_EE22_M_insert_overflow_auxEPS3_RKS3_RKSt12__false_typejb>
  2d40f2:	e7e2      	b.n	2d40ba <_ZN25CCustomBatchGridSceneNode11setReleasedEii+0x2a>
