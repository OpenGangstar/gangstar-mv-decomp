/* _ZN9Character25onMeleeFlinchAnimationEndEPS_N16AnimationManager4ClipE
 * Character::onMeleeFlinchAnimationEnd(Character*, AnimationManager::Clip)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61677
 * Address: 0x0030e251  Size: 0xfc
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61677
 * Status: analysis listing
 */

0030e250 <_ZN9Character25onMeleeFlinchAnimationEndEPS_N16AnimationManager4ClipE>:
  30e250:	b084      	sub	sp, #16
  30e252:	b5f0      	push	{r4, r5, r6, r7, lr}
  30e254:	b085      	sub	sp, #20
  30e256:	1c04      	adds	r4, r0, #0
  30e258:	a80b      	add	r0, sp, #44
  30e25a:	6083      	str	r3, [r0, #8]
  30e25c:	4b37      	ldr	r3, [pc, #220]	(30e33c <_ZN9Character25onMeleeFlinchAnimationEndEPS_N16AnimationManager4ClipE+0xec>)
  30e25e:	6042      	str	r2, [r0, #4]
  30e260:	4d37      	ldr	r5, [pc, #220]	(30e340 <_ZN9Character25onMeleeFlinchAnimationEndEPS_N16AnimationManager4ClipE+0xf0>)
  30e262:	58e3      	ldr	r3, [r4, r3]
  30e264:	910b      	str	r1, [sp, #44]
  30e266:	447d      	add	r5, pc
  30e268:	2b00      	cmp	r3, #0
  30e26a:	db03      	blt.n	30e274 <_ZN9Character25onMeleeFlinchAnimationEndEPS_N16AnimationManager4ClipE+0x24>
  30e26c:	4b35      	ldr	r3, [pc, #212]	(30e344 <_ZN9Character25onMeleeFlinchAnimationEndEPS_N16AnimationManager4ClipE+0xf4>)
  30e26e:	58e3      	ldr	r3, [r4, r3]
  30e270:	2b00      	cmp	r3, #0
  30e272:	d053      	beq.n	30e31c <_ZN9Character25onMeleeFlinchAnimationEndEPS_N16AnimationManager4ClipE+0xcc>
  30e274:	23b5      	movs	r3, #181
  30e276:	00db      	lsls	r3, r3, #3
  30e278:	5ce3      	ldrb	r3, [r4, r3]
  30e27a:	2b00      	cmp	r3, #0
  30e27c:	d159      	bne.n	30e332 <_ZN9Character25onMeleeFlinchAnimationEndEPS_N16AnimationManager4ClipE+0xe2>
  30e27e:	4e2f      	ldr	r6, [pc, #188]	(30e33c <_ZN9Character25onMeleeFlinchAnimationEndEPS_N16AnimationManager4ClipE+0xec>)
  30e280:	59a3      	ldr	r3, [r4, r6]
  30e282:	2b00      	cmp	r3, #0
  30e284:	db36      	blt.n	30e2f4 <_ZN9Character25onMeleeFlinchAnimationEndEPS_N16AnimationManager4ClipE+0xa4>
  30e286:	f790 ffe1 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  30e28a:	59a3      	ldr	r3, [r4, r6]
  30e28c:	1c27      	adds	r7, r4, #0
  30e28e:	372c      	adds	r7, #44
  30e290:	336b      	adds	r3, #107
  30e292:	1c39      	adds	r1, r7, #0
  30e294:	2267      	movs	r2, #103
  30e296:	9300      	str	r3, [sp, #0]
  30e298:	1c3b      	adds	r3, r7, #0
  30e29a:	f021 fdcd 	bl	32fe38 <_ZNK16AnimationManager15switchAnimationERN4Data12AnimationSetEiRKS1_i>
  30e29e:	f790 ffd5 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  30e2a2:	1c39      	adds	r1, r7, #0
  30e2a4:	2267      	movs	r2, #103
  30e2a6:	f021 fdab 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  30e2aa:	1c03      	adds	r3, r0, #0
  30e2ac:	2000      	movs	r0, #0
  30e2ae:	2b00      	cmp	r3, #0
  30e2b0:	dd10      	ble.n	30e2d4 <_ZN9Character25onMeleeFlinchAnimationEndEPS_N16AnimationManager4ClipE+0x84>
  30e2b2:	2101      	movs	r1, #1
  30e2b4:	9100      	str	r1, [sp, #0]
  30e2b6:	217d      	movs	r1, #125
  30e2b8:	9101      	str	r1, [sp, #4]
  30e2ba:	4923      	ldr	r1, [pc, #140]	(30e348 <_ZN9Character25onMeleeFlinchAnimationEndEPS_N16AnimationManager4ClipE+0xf8>)
  30e2bc:	6822      	ldr	r2, [r4, #0]
  30e2be:	23c4      	movs	r3, #196
  30e2c0:	5869      	ldr	r1, [r5, r1]
  30e2c2:	005b      	lsls	r3, r3, #1
  30e2c4:	1c20      	adds	r0, r4, #0
  30e2c6:	9102      	str	r1, [sp, #8]
  30e2c8:	58d5      	ldr	r5, [r2, r3]
  30e2ca:	22fe      	movs	r2, #254
  30e2cc:	2167      	movs	r1, #103
  30e2ce:	0592      	lsls	r2, r2, #22
  30e2d0:	2300      	movs	r3, #0
  30e2d2:	47a8      	blx	r5
  30e2d4:	4a19      	ldr	r2, [pc, #100]	(30e33c <_ZN9Character25onMeleeFlinchAnimationEndEPS_N16AnimationManager4ClipE+0xec>)
  30e2d6:	2301      	movs	r3, #1
  30e2d8:	425b      	negs	r3, r3
  30e2da:	50a3      	str	r3, [r4, r2]
  30e2dc:	4b19      	ldr	r3, [pc, #100]	(30e344 <_ZN9Character25onMeleeFlinchAnimationEndEPS_N16AnimationManager4ClipE+0xf4>)
  30e2de:	58e3      	ldr	r3, [r4, r3]
  30e2e0:	2b00      	cmp	r3, #0
  30e2e2:	d102      	bne.n	30e2ea <_ZN9Character25onMeleeFlinchAnimationEndEPS_N16AnimationManager4ClipE+0x9a>
  30e2e4:	326b      	adds	r2, #107
  30e2e6:	32ff      	adds	r2, #255
  30e2e8:	54a3      	strb	r3, [r4, r2]
  30e2ea:	b005      	add	sp, #20
  30e2ec:	bcf0      	pop	{r4, r5, r6, r7}
  30e2ee:	bc08      	pop	{r3}
  30e2f0:	b004      	add	sp, #16
  30e2f2:	4718      	bx	r3
  30e2f4:	4b13      	ldr	r3, [pc, #76]	(30e344 <_ZN9Character25onMeleeFlinchAnimationEndEPS_N16AnimationManager4ClipE+0xf4>)
  30e2f6:	2000      	movs	r0, #0
  30e2f8:	58e3      	ldr	r3, [r4, r3]
  30e2fa:	2b00      	cmp	r3, #0
  30e2fc:	d1f5      	bne.n	30e2ea <_ZN9Character25onMeleeFlinchAnimationEndEPS_N16AnimationManager4ClipE+0x9a>
  30e2fe:	6821      	ldr	r1, [r4, #0]
  30e300:	2006      	movs	r0, #6
  30e302:	9000      	str	r0, [sp, #0]
  30e304:	22c4      	movs	r2, #196
  30e306:	207d      	movs	r0, #125
  30e308:	9001      	str	r0, [sp, #4]
  30e30a:	0052      	lsls	r2, r2, #1
  30e30c:	9302      	str	r3, [sp, #8]
  30e30e:	588d      	ldr	r5, [r1, r2]
  30e310:	22fe      	movs	r2, #254
  30e312:	1c20      	adds	r0, r4, #0
  30e314:	2101      	movs	r1, #1
  30e316:	0592      	lsls	r2, r2, #22
  30e318:	47a8      	blx	r5
  30e31a:	e7e6      	b.n	30e2ea <_ZN9Character25onMeleeFlinchAnimationEndEPS_N16AnimationManager4ClipE+0x9a>
  30e31c:	6822      	ldr	r2, [r4, #0]
  30e31e:	23cc      	movs	r3, #204
  30e320:	1c20      	adds	r0, r4, #0
  30e322:	58d3      	ldr	r3, [r2, r3]
  30e324:	210d      	movs	r1, #13
  30e326:	4798      	blx	r3
  30e328:	23b5      	movs	r3, #181
  30e32a:	00db      	lsls	r3, r3, #3
  30e32c:	5ce3      	ldrb	r3, [r4, r3]
  30e32e:	2b00      	cmp	r3, #0
  30e330:	d0a5      	beq.n	30e27e <_ZN9Character25onMeleeFlinchAnimationEndEPS_N16AnimationManager4ClipE+0x2e>
  30e332:	1c20      	adds	r0, r4, #0
  30e334:	f7ff f9a6 	bl	30d684 <_ZN9Character8fallDownEv>
  30e338:	2000      	movs	r0, #0
  30e33a:	e7d6      	b.n	30e2ea <_ZN9Character25onMeleeFlinchAnimationEndEPS_N16AnimationManager4ClipE+0x9a>
  30e33c:	0000043c 	.word	0x0000043c
  30e340:	0036591e 	.word	0x0036591e
  30e344:	000005ac 	.word	0x000005ac
  30e348:	00000f64 	.word	0x00000f64
