/* _ZN9Character8knockOutEv
 * Character::knockOut()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63840
 * Address: 0x0030e34d  Size: 0xb8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63840
 * Status: analysis listing
 */

0030e34c <_ZN9Character8knockOutEv>:
  30e34c:	b570      	push	{r4, r5, r6, lr}
  30e34e:	4b28      	ldr	r3, [pc, #160]	(30e3f0 <_ZN9Character8knockOutEv+0xa4>)
  30e350:	2100      	movs	r1, #0
  30e352:	2201      	movs	r2, #1
  30e354:	50c1      	str	r1, [r0, r3]
  30e356:	2387      	movs	r3, #135
  30e358:	00db      	lsls	r3, r3, #3
  30e35a:	4252      	negs	r2, r2
  30e35c:	50c2      	str	r2, [r0, r3]
  30e35e:	2386      	movs	r3, #134
  30e360:	00db      	lsls	r3, r3, #3
  30e362:	54c1      	strb	r1, [r0, r3]
  30e364:	23b5      	movs	r3, #181
  30e366:	00db      	lsls	r3, r3, #3
  30e368:	4d22      	ldr	r5, [pc, #136]	(30e3f4 <_ZN9Character8knockOutEv+0xa8>)
  30e36a:	2201      	movs	r2, #1
  30e36c:	54c2      	strb	r2, [r0, r3]
  30e36e:	4b22      	ldr	r3, [pc, #136]	(30e3f8 <_ZN9Character8knockOutEv+0xac>)
  30e370:	447d      	add	r5, pc
  30e372:	1c04      	adds	r4, r0, #0
  30e374:	58eb      	ldr	r3, [r5, r3]
  30e376:	b084      	sub	sp, #16
  30e378:	6818      	ldr	r0, [r3, #0]
  30e37a:	23ca      	movs	r3, #202
  30e37c:	00db      	lsls	r3, r3, #3
  30e37e:	58c3      	ldr	r3, [r0, r3]
  30e380:	42a3      	cmp	r3, r4
  30e382:	d032      	beq.n	30e3ea <_ZN9Character8knockOutEv+0x9e>
  30e384:	23af      	movs	r3, #175
  30e386:	00db      	lsls	r3, r3, #3
  30e388:	58e2      	ldr	r2, [r4, r3]
  30e38a:	3214      	adds	r2, #20
  30e38c:	50e2      	str	r2, [r4, r3]
  30e38e:	4b1b      	ldr	r3, [pc, #108]	(30e3fc <_ZN9Character8knockOutEv+0xb0>)
  30e390:	58e3      	ldr	r3, [r4, r3]
  30e392:	2b00      	cmp	r3, #0
  30e394:	d001      	beq.n	30e39a <_ZN9Character8knockOutEv+0x4e>
  30e396:	b004      	add	sp, #16
  30e398:	bd70      	pop	{r4, r5, r6, pc}
  30e39a:	1c26      	adds	r6, r4, #0
  30e39c:	f790 ff56 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  30e3a0:	362c      	adds	r6, #44
  30e3a2:	236a      	movs	r3, #106
  30e3a4:	1c31      	adds	r1, r6, #0
  30e3a6:	2267      	movs	r2, #103
  30e3a8:	9300      	str	r3, [sp, #0]
  30e3aa:	1c33      	adds	r3, r6, #0
  30e3ac:	f021 fd44 	bl	32fe38 <_ZNK16AnimationManager15switchAnimationERN4Data12AnimationSetEiRKS1_i>
  30e3b0:	f790 ff4c 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  30e3b4:	1c31      	adds	r1, r6, #0
  30e3b6:	2267      	movs	r2, #103
  30e3b8:	f021 fd22 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  30e3bc:	2800      	cmp	r0, #0
  30e3be:	ddea      	ble.n	30e396 <_ZN9Character8knockOutEv+0x4a>
  30e3c0:	2101      	movs	r1, #1
  30e3c2:	9100      	str	r1, [sp, #0]
  30e3c4:	217d      	movs	r1, #125
  30e3c6:	9101      	str	r1, [sp, #4]
  30e3c8:	490d      	ldr	r1, [pc, #52]	(30e400 <_ZN9Character8knockOutEv+0xb4>)
  30e3ca:	6822      	ldr	r2, [r4, #0]
  30e3cc:	23c4      	movs	r3, #196
  30e3ce:	5869      	ldr	r1, [r5, r1]
  30e3d0:	005b      	lsls	r3, r3, #1
  30e3d2:	1c20      	adds	r0, r4, #0
  30e3d4:	9102      	str	r1, [sp, #8]
  30e3d6:	58d5      	ldr	r5, [r2, r3]
  30e3d8:	22fe      	movs	r2, #254
  30e3da:	2167      	movs	r1, #103
  30e3dc:	0592      	lsls	r2, r2, #22
  30e3de:	2300      	movs	r3, #0
  30e3e0:	47a8      	blx	r5
  30e3e2:	1c20      	adds	r0, r4, #0
  30e3e4:	f7ff f94e 	bl	30d684 <_ZN9Character8fallDownEv>
  30e3e8:	e7d5      	b.n	30e396 <_ZN9Character8knockOutEv+0x4a>
  30e3ea:	f01c fa4f 	bl	32a88c <_ZN6Player12delockTargetEv>
  30e3ee:	e7c9      	b.n	30e384 <_ZN9Character8knockOutEv+0x38>
  30e3f0:	00000434 	.word	0x00000434
  30e3f4:	00365814 	.word	0x00365814
  30e3f8:	00002844 	.word	0x00002844
  30e3fc:	000005ac 	.word	0x000005ac
  30e400:	000022e0 	.word	0x000022e0
