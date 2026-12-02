/* _Z9IntersectRKN6glitch4core8vector3dIfEEfRKNS0_8aabbox3dIfEE
 * Intersect(glitch::core::vector3d<float> const&, float, glitch::core::aabbox3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61518
 * Address: 0x0032c2f5  Size: 0xf0
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Intersect
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61518
 * Status: analysis listing
 */

0032c2f4 <_Z9IntersectRKN6glitch4core8vector3dIfEEfRKNS0_8aabbox3dIfEE>:
  32c2f4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  32c2f6:	465f      	mov	r7, fp
  32c2f8:	4656      	mov	r6, sl
  32c2fa:	464d      	mov	r5, r9
  32c2fc:	4644      	mov	r4, r8
  32c2fe:	b4f0      	push	{r4, r5, r6, r7}
  32c300:	68d7      	ldr	r7, [r2, #12]
  32c302:	6814      	ldr	r4, [r2, #0]
  32c304:	4680      	mov	r8, r0
  32c306:	468b      	mov	fp, r1
  32c308:	1c20      	adds	r0, r4, #0
  32c30a:	1c39      	adds	r1, r7, #0
  32c30c:	1c15      	adds	r5, r2, #0
  32c30e:	f752 ea94 	blx	27e838 <_stack+0x1fe838>
  32c312:	46b9      	mov	r9, r7
  32c314:	2800      	cmp	r0, #0
  32c316:	d100      	bne.n	32c31a <_Z9IntersectRKN6glitch4core8vector3dIfEEfRKNS0_8aabbox3dIfEE+0x26>
  32c318:	46a1      	mov	r9, r4
  32c31a:	1c20      	adds	r0, r4, #0
  32c31c:	1c39      	adds	r1, r7, #0
  32c31e:	f752 ec60 	blx	27ebe0 <_stack+0x1febe0>
  32c322:	2800      	cmp	r0, #0
  32c324:	d100      	bne.n	32c328 <_Z9IntersectRKN6glitch4core8vector3dIfEEfRKNS0_8aabbox3dIfEE+0x34>
  32c326:	1c27      	adds	r7, r4, #0
  32c328:	692e      	ldr	r6, [r5, #16]
  32c32a:	686c      	ldr	r4, [r5, #4]
  32c32c:	1c31      	adds	r1, r6, #0
  32c32e:	1c20      	adds	r0, r4, #0
  32c330:	f752 ea82 	blx	27e838 <_stack+0x1fe838>
  32c334:	46b2      	mov	sl, r6
  32c336:	2800      	cmp	r0, #0
  32c338:	d100      	bne.n	32c33c <_Z9IntersectRKN6glitch4core8vector3dIfEEfRKNS0_8aabbox3dIfEE+0x48>
  32c33a:	46a2      	mov	sl, r4
  32c33c:	1c20      	adds	r0, r4, #0
  32c33e:	1c31      	adds	r1, r6, #0
  32c340:	f752 ec4e 	blx	27ebe0 <_stack+0x1febe0>
  32c344:	2800      	cmp	r0, #0
  32c346:	d100      	bne.n	32c34a <_Z9IntersectRKN6glitch4core8vector3dIfEEfRKNS0_8aabbox3dIfEE+0x56>
  32c348:	1c26      	adds	r6, r4, #0
  32c34a:	4643      	mov	r3, r8
  32c34c:	681d      	ldr	r5, [r3, #0]
  32c34e:	1c39      	adds	r1, r7, #0
  32c350:	1c28      	adds	r0, r5, #0
  32c352:	f752 ea72 	blx	27e838 <_stack+0x1fe838>
  32c356:	2800      	cmp	r0, #0
  32c358:	d106      	bne.n	32c368 <_Z9IntersectRKN6glitch4core8vector3dIfEEfRKNS0_8aabbox3dIfEE+0x74>
  32c35a:	1c28      	adds	r0, r5, #0
  32c35c:	4649      	mov	r1, r9
  32c35e:	f752 ec40 	blx	27ebe0 <_stack+0x1febe0>
  32c362:	464f      	mov	r7, r9
  32c364:	2800      	cmp	r0, #0
  32c366:	d03b      	beq.n	32c3e0 <_Z9IntersectRKN6glitch4core8vector3dIfEEfRKNS0_8aabbox3dIfEE+0xec>
  32c368:	4643      	mov	r3, r8
  32c36a:	685c      	ldr	r4, [r3, #4]
  32c36c:	1c31      	adds	r1, r6, #0
  32c36e:	1c20      	adds	r0, r4, #0
  32c370:	f752 ea62 	blx	27e838 <_stack+0x1fe838>
  32c374:	2800      	cmp	r0, #0
  32c376:	d107      	bne.n	32c388 <_Z9IntersectRKN6glitch4core8vector3dIfEEfRKNS0_8aabbox3dIfEE+0x94>
  32c378:	1c20      	adds	r0, r4, #0
  32c37a:	4651      	mov	r1, sl
  32c37c:	f752 ec30 	blx	27ebe0 <_stack+0x1febe0>
  32c380:	4656      	mov	r6, sl
  32c382:	2800      	cmp	r0, #0
  32c384:	d100      	bne.n	32c388 <_Z9IntersectRKN6glitch4core8vector3dIfEEfRKNS0_8aabbox3dIfEE+0x94>
  32c386:	1c26      	adds	r6, r4, #0
  32c388:	1c39      	adds	r1, r7, #0
  32c38a:	1c28      	adds	r0, r5, #0
  32c38c:	f752 ea8a 	blx	27e8a4 <_stack+0x1fe8a4>
  32c390:	1c31      	adds	r1, r6, #0
  32c392:	1c05      	adds	r5, r0, #0
  32c394:	1c20      	adds	r0, r4, #0
  32c396:	f752 ea86 	blx	27e8a4 <_stack+0x1fe8a4>
  32c39a:	4659      	mov	r1, fp
  32c39c:	1c04      	adds	r4, r0, #0
  32c39e:	4658      	mov	r0, fp
  32c3a0:	f752 eef4 	blx	27f18c <_stack+0x1ff18c>
  32c3a4:	1c29      	adds	r1, r5, #0
  32c3a6:	1c07      	adds	r7, r0, #0
  32c3a8:	1c28      	adds	r0, r5, #0
  32c3aa:	f752 eef0 	blx	27f18c <_stack+0x1ff18c>
  32c3ae:	1c21      	adds	r1, r4, #0
  32c3b0:	1c05      	adds	r5, r0, #0
  32c3b2:	1c20      	adds	r0, r4, #0
  32c3b4:	f752 eeea 	blx	27f18c <_stack+0x1ff18c>
  32c3b8:	1c01      	adds	r1, r0, #0
  32c3ba:	1c28      	adds	r0, r5, #0
  32c3bc:	f752 ee0e 	blx	27efdc <_stack+0x1fefdc>
  32c3c0:	1c01      	adds	r1, r0, #0
  32c3c2:	1c38      	adds	r0, r7, #0
  32c3c4:	2600      	movs	r6, #0
  32c3c6:	f752 ea38 	blx	27e838 <_stack+0x1fe838>
  32c3ca:	2800      	cmp	r0, #0
  32c3cc:	d000      	beq.n	32c3d0 <_Z9IntersectRKN6glitch4core8vector3dIfEEfRKNS0_8aabbox3dIfEE+0xdc>
  32c3ce:	2601      	movs	r6, #1
  32c3d0:	0636      	lsls	r6, r6, #24
  32c3d2:	0e30      	lsrs	r0, r6, #24
  32c3d4:	bc3c      	pop	{r2, r3, r4, r5}
  32c3d6:	4690      	mov	r8, r2
  32c3d8:	4699      	mov	r9, r3
  32c3da:	46a2      	mov	sl, r4
  32c3dc:	46ab      	mov	fp, r5
  32c3de:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  32c3e0:	1c2f      	adds	r7, r5, #0
  32c3e2:	e7c1      	b.n	32c368 <_Z9IntersectRKN6glitch4core8vector3dIfEEfRKNS0_8aabbox3dIfEE+0x74>
