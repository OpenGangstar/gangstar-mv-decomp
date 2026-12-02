/* _ZN16CCarMorphingMesh14setFrontWeightEf
 * CCarMorphingMesh::setFrontWeight(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50562
 * Address: 0x002da2bd  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:CCarMorphingMesh; source-marker subsystem differs:rendering
 * Source file candidate: CGameFactory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50562
 * Status: analysis listing
 */

002da2bc <_ZN16CCarMorphingMesh14setFrontWeightEf>:
  2da2bc:	b570      	push	{r4, r5, r6, lr}
  2da2be:	1c05      	adds	r5, r0, #0
  2da2c0:	1c0c      	adds	r4, r1, #0
  2da2c2:	1c08      	adds	r0, r1, #0
  2da2c4:	21fe      	movs	r1, #254
  2da2c6:	0589      	lsls	r1, r1, #22
  2da2c8:	f7a4 eab6 	blx	27e838 <_stack+0x1fe838>
  2da2cc:	2800      	cmp	r0, #0
  2da2ce:	d001      	beq.n	2da2d4 <_ZN16CCarMorphingMesh14setFrontWeightEf+0x18>
  2da2d0:	24fe      	movs	r4, #254
  2da2d2:	05a4      	lsls	r4, r4, #22
  2da2d4:	6a6e      	ldr	r6, [r5, #36]
  2da2d6:	1c20      	adds	r0, r4, #0
  2da2d8:	3608      	adds	r6, #8
  2da2da:	6871      	ldr	r1, [r6, #4]
  2da2dc:	f7a4 e950 	blx	27e580 <_stack+0x1fe580>
  2da2e0:	2800      	cmp	r0, #0
  2da2e2:	d106      	bne.n	2da2f2 <_ZN16CCarMorphingMesh14setFrontWeightEf+0x36>
  2da2e4:	2301      	movs	r3, #1
  2da2e6:	425b      	negs	r3, r3
  2da2e8:	6074      	str	r4, [r6, #4]
  2da2ea:	2201      	movs	r2, #1
  2da2ec:	63eb      	str	r3, [r5, #60]
  2da2ee:	2340      	movs	r3, #64
  2da2f0:	54ea      	strb	r2, [r5, r3]
  2da2f2:	bd70      	pop	{r4, r5, r6, pc}
