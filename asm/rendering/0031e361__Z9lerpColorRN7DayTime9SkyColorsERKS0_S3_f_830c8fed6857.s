/* _Z9lerpColorRN7DayTime9SkyColorsERKS0_S3_f
 * lerpColor(DayTime::SkyColors&, DayTime::SkyColors const&, DayTime::SkyColors const&, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61216
 * Address: 0x0031e361  Size: 0xaa
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:lerpColor; source-marker subsystem differs:world
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61216
 * Status: analysis listing
 */

0031e360 <_Z9lerpColorRN7DayTime9SkyColorsERKS0_S3_f>:
  31e360:	b5f0      	push	{r4, r5, r6, r7, lr}
  31e362:	4647      	mov	r7, r8
  31e364:	b480      	push	{r7}
  31e366:	4680      	mov	r8, r0
  31e368:	1c0e      	adds	r6, r1, #0
  31e36a:	1c15      	adds	r5, r2, #0
  31e36c:	1c1f      	adds	r7, r3, #0
  31e36e:	2400      	movs	r4, #0
  31e370:	00a2      	lsls	r2, r4, #2
  31e372:	4643      	mov	r3, r8
  31e374:	1898      	adds	r0, r3, r2
  31e376:	18b1      	adds	r1, r6, r2
  31e378:	1c3b      	adds	r3, r7, #0
  31e37a:	18aa      	adds	r2, r5, r2
  31e37c:	3401      	adds	r4, #1
  31e37e:	f7ff fee5 	bl	31e14c <_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f>
  31e382:	2c05      	cmp	r4, #5
  31e384:	d1f4      	bne.n	31e370 <_Z9lerpColorRN7DayTime9SkyColorsERKS0_S3_f+0x10>
  31e386:	4640      	mov	r0, r8
  31e388:	1c31      	adds	r1, r6, #0
  31e38a:	1c2a      	adds	r2, r5, #0
  31e38c:	1c3b      	adds	r3, r7, #0
  31e38e:	3014      	adds	r0, #20
  31e390:	3114      	adds	r1, #20
  31e392:	3214      	adds	r2, #20
  31e394:	f7ff feda 	bl	31e14c <_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f>
  31e398:	4640      	mov	r0, r8
  31e39a:	1c31      	adds	r1, r6, #0
  31e39c:	1c2a      	adds	r2, r5, #0
  31e39e:	3218      	adds	r2, #24
  31e3a0:	1c3b      	adds	r3, r7, #0
  31e3a2:	3018      	adds	r0, #24
  31e3a4:	3118      	adds	r1, #24
  31e3a6:	f7ff fed1 	bl	31e14c <_Z9lerpColorRN6glitch5video6SColorERKS1_S4_f>
  31e3aa:	69f4      	ldr	r4, [r6, #28]
  31e3ac:	69e8      	ldr	r0, [r5, #28]
  31e3ae:	1c21      	adds	r1, r4, #0
  31e3b0:	f760 ea78 	blx	27e8a4 <_stack+0x1fe8a4>
  31e3b4:	1c01      	adds	r1, r0, #0
  31e3b6:	1c38      	adds	r0, r7, #0
  31e3b8:	f760 eee8 	blx	27f18c <_stack+0x1ff18c>
  31e3bc:	1c01      	adds	r1, r0, #0
  31e3be:	1c20      	adds	r0, r4, #0
  31e3c0:	f760 ee0c 	blx	27efdc <_stack+0x1fefdc>
  31e3c4:	6a34      	ldr	r4, [r6, #32]
  31e3c6:	4643      	mov	r3, r8
  31e3c8:	61d8      	str	r0, [r3, #28]
  31e3ca:	1c21      	adds	r1, r4, #0
  31e3cc:	6a28      	ldr	r0, [r5, #32]
  31e3ce:	f760 ea6a 	blx	27e8a4 <_stack+0x1fe8a4>
  31e3d2:	1c01      	adds	r1, r0, #0
  31e3d4:	1c38      	adds	r0, r7, #0
  31e3d6:	f760 eeda 	blx	27f18c <_stack+0x1ff18c>
  31e3da:	1c01      	adds	r1, r0, #0
  31e3dc:	1c20      	adds	r0, r4, #0
  31e3de:	f760 edfe 	blx	27efdc <_stack+0x1fefdc>
  31e3e2:	6a74      	ldr	r4, [r6, #36]
  31e3e4:	4643      	mov	r3, r8
  31e3e6:	6218      	str	r0, [r3, #32]
  31e3e8:	1c21      	adds	r1, r4, #0
  31e3ea:	6a68      	ldr	r0, [r5, #36]
  31e3ec:	f760 ea5a 	blx	27e8a4 <_stack+0x1fe8a4>
  31e3f0:	1c01      	adds	r1, r0, #0
  31e3f2:	1c38      	adds	r0, r7, #0
  31e3f4:	f760 eeca 	blx	27f18c <_stack+0x1ff18c>
  31e3f8:	1c01      	adds	r1, r0, #0
  31e3fa:	1c20      	adds	r0, r4, #0
  31e3fc:	f760 edee 	blx	27efdc <_stack+0x1fefdc>
  31e400:	4643      	mov	r3, r8
  31e402:	6258      	str	r0, [r3, #36]
  31e404:	bc04      	pop	{r2}
  31e406:	4690      	mov	r8, r2
  31e408:	bdf0      	pop	{r4, r5, r6, r7, pc}
