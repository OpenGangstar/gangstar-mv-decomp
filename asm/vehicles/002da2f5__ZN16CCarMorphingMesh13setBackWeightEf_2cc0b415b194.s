/* _ZN16CCarMorphingMesh13setBackWeightEf
 * CCarMorphingMesh::setBackWeight(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51312
 * Address: 0x002da2f5  Size: 0x42
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:CCarMorphingMesh; source-marker subsystem differs:rendering
 * Source file candidate: CGameFactory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51312
 * Status: analysis listing
 */

002da2f4 <_ZN16CCarMorphingMesh13setBackWeightEf>:
  2da2f4:	b570      	push	{r4, r5, r6, lr}
  2da2f6:	6a46      	ldr	r6, [r0, #36]
  2da2f8:	6a83      	ldr	r3, [r0, #40]
  2da2fa:	1c04      	adds	r4, r0, #0
  2da2fc:	1c0d      	adds	r5, r1, #0
  2da2fe:	1b9b      	subs	r3, r3, r6
  2da300:	10db      	asrs	r3, r3, #3
  2da302:	2b02      	cmp	r3, #2
  2da304:	d916      	bls.n	2da334 <_ZN16CCarMorphingMesh13setBackWeightEf+0x40>
  2da306:	1c08      	adds	r0, r1, #0
  2da308:	21fe      	movs	r1, #254
  2da30a:	0589      	lsls	r1, r1, #22
  2da30c:	f7a4 ea94 	blx	27e838 <_stack+0x1fe838>
  2da310:	2800      	cmp	r0, #0
  2da312:	d001      	beq.n	2da318 <_ZN16CCarMorphingMesh13setBackWeightEf+0x24>
  2da314:	25fe      	movs	r5, #254
  2da316:	05ad      	lsls	r5, r5, #22
  2da318:	3610      	adds	r6, #16
  2da31a:	1c28      	adds	r0, r5, #0
  2da31c:	6871      	ldr	r1, [r6, #4]
  2da31e:	f7a4 e930 	blx	27e580 <_stack+0x1fe580>
  2da322:	2800      	cmp	r0, #0
  2da324:	d106      	bne.n	2da334 <_ZN16CCarMorphingMesh13setBackWeightEf+0x40>
  2da326:	2301      	movs	r3, #1
  2da328:	425b      	negs	r3, r3
  2da32a:	6075      	str	r5, [r6, #4]
  2da32c:	2201      	movs	r2, #1
  2da32e:	63e3      	str	r3, [r4, #60]
  2da330:	2340      	movs	r3, #64
  2da332:	54e2      	strb	r2, [r4, r3]
  2da334:	bd70      	pop	{r4, r5, r6, pc}
