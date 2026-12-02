/* _ZN30CustomSceneNodeAnimatorBlender22computeAnimationValuesEj
 * CustomSceneNodeAnimatorBlender::computeAnimationValues(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65801
 * Address: 0x002dc081  Size: 0x182
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSceneNodeAnimatorBlender
 * Source file candidate: CustomSceneNodeAnimator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65801
 * Status: analysis listing
 */

002dc080 <_ZN30CustomSceneNodeAnimatorBlender22computeAnimationValuesEj>:
  2dc080:	b5f0      	push	{r4, r5, r6, r7, lr}
  2dc082:	465f      	mov	r7, fp
  2dc084:	4656      	mov	r6, sl
  2dc086:	464d      	mov	r5, r9
  2dc088:	4644      	mov	r4, r8
  2dc08a:	b4f0      	push	{r4, r5, r6, r7}
  2dc08c:	6f83      	ldr	r3, [r0, #120]
  2dc08e:	b083      	sub	sp, #12
  2dc090:	1c04      	adds	r4, r0, #0
  2dc092:	468a      	mov	sl, r1
  2dc094:	2b00      	cmp	r3, #0
  2dc096:	dc00      	bgt.n	2dc09a <_ZN30CustomSceneNodeAnimatorBlender22computeAnimationValuesEj+0x1a>
  2dc098:	e0a0      	b.n	2dc1dc <_ZN30CustomSceneNodeAnimatorBlender22computeAnimationValuesEj+0x15c>
  2dc09a:	6ae2      	ldr	r2, [r4, #44]
  2dc09c:	6aa7      	ldr	r7, [r4, #40]
  2dc09e:	4690      	mov	r8, r2
  2dc0a0:	1bd3      	subs	r3, r2, r7
  2dc0a2:	109b      	asrs	r3, r3, #2
  2dc0a4:	2b00      	cmp	r3, #0
  2dc0a6:	d020      	beq.n	2dc0ea <_ZN30CustomSceneNodeAnimatorBlender22computeAnimationValuesEj+0x6a>
  2dc0a8:	2600      	movs	r6, #0
  2dc0aa:	2500      	movs	r5, #0
  2dc0ac:	e006      	b.n	2dc0bc <_ZN30CustomSceneNodeAnimatorBlender22computeAnimationValuesEj+0x3c>
  2dc0ae:	4642      	mov	r2, r8
  2dc0b0:	1bd3      	subs	r3, r2, r7
  2dc0b2:	3501      	adds	r5, #1
  2dc0b4:	109b      	asrs	r3, r3, #2
  2dc0b6:	1c2e      	adds	r6, r5, #0
  2dc0b8:	42ab      	cmp	r3, r5
  2dc0ba:	d916      	bls.n	2dc0ea <_ZN30CustomSceneNodeAnimatorBlender22computeAnimationValuesEj+0x6a>
  2dc0bc:	6b63      	ldr	r3, [r4, #52]
  2dc0be:	00b6      	lsls	r6, r6, #2
  2dc0c0:	2100      	movs	r1, #0
  2dc0c2:	5998      	ldr	r0, [r3, r6]
  2dc0c4:	f7a2 ea5c 	blx	27e580 <_stack+0x1fe580>
  2dc0c8:	2800      	cmp	r0, #0
  2dc0ca:	d1f0      	bne.n	2dc0ae <_ZN30CustomSceneNodeAnimatorBlender22computeAnimationValuesEj+0x2e>
  2dc0cc:	59b8      	ldr	r0, [r7, r6]
  2dc0ce:	4651      	mov	r1, sl
  2dc0d0:	3501      	adds	r5, #1
  2dc0d2:	6803      	ldr	r3, [r0, #0]
  2dc0d4:	1c2e      	adds	r6, r5, #0
  2dc0d6:	6cdb      	ldr	r3, [r3, #76]
  2dc0d8:	4798      	blx	r3
  2dc0da:	6ae3      	ldr	r3, [r4, #44]
  2dc0dc:	6aa7      	ldr	r7, [r4, #40]
  2dc0de:	4698      	mov	r8, r3
  2dc0e0:	4642      	mov	r2, r8
  2dc0e2:	1bd3      	subs	r3, r2, r7
  2dc0e4:	109b      	asrs	r3, r3, #2
  2dc0e6:	42ab      	cmp	r3, r5
  2dc0e8:	d8e8      	bhi.n	2dc0bc <_ZN30CustomSceneNodeAnimatorBlender22computeAnimationValuesEj+0x3c>
  2dc0ea:	1c20      	adds	r0, r4, #0
  2dc0ec:	f7ff ff20 	bl	2dbf30 <_ZN6glitch7collada25CSceneNodeAnimatorBlender16normalizeWeightsEv>
  2dc0f0:	6b62      	ldr	r2, [r4, #52]
  2dc0f2:	6de1      	ldr	r1, [r4, #92]
  2dc0f4:	6813      	ldr	r3, [r2, #0]
  2dc0f6:	4699      	mov	r9, r3
  2dc0f8:	6853      	ldr	r3, [r2, #4]
  2dc0fa:	469b      	mov	fp, r3
  2dc0fc:	6da3      	ldr	r3, [r4, #88]
  2dc0fe:	1ac9      	subs	r1, r1, r3
  2dc100:	1089      	asrs	r1, r1, #2
  2dc102:	2900      	cmp	r1, #0
  2dc104:	d04e      	beq.n	2dc1a4 <_ZN30CustomSceneNodeAnimatorBlender22computeAnimationValuesEj+0x124>
  2dc106:	2270      	movs	r2, #112
  2dc108:	1912      	adds	r2, r2, r4
  2dc10a:	4690      	mov	r8, r2
  2dc10c:	2280      	movs	r2, #128
  2dc10e:	2600      	movs	r6, #0
  2dc110:	2500      	movs	r5, #0
  2dc112:	4692      	mov	sl, r2
  2dc114:	6fa2      	ldr	r2, [r4, #120]
  2dc116:	2a00      	cmp	r2, #0
  2dc118:	dd06      	ble.n	2dc128 <_ZN30CustomSceneNodeAnimatorBlender22computeAnimationValuesEj+0xa8>
  2dc11a:	4640      	mov	r0, r8
  2dc11c:	1c29      	adds	r1, r5, #0
  2dc11e:	f7ff ff49 	bl	2dbfb4 <_ZNK29CustomSceneNodeAnimatorFilter10isFilteredEi>
  2dc122:	2800      	cmp	r0, #0
  2dc124:	d135      	bne.n	2dc192 <_ZN30CustomSceneNodeAnimatorBlender22computeAnimationValuesEj+0x112>
  2dc126:	6da3      	ldr	r3, [r4, #88]
  2dc128:	00b6      	lsls	r6, r6, #2
  2dc12a:	599a      	ldr	r2, [r3, r6]
  2dc12c:	2a00      	cmp	r2, #0
  2dc12e:	d031      	beq.n	2dc194 <_ZN30CustomSceneNodeAnimatorBlender22computeAnimationValuesEj+0x114>
  2dc130:	6aa3      	ldr	r3, [r4, #40]
  2dc132:	1c29      	adds	r1, r5, #0
  2dc134:	6818      	ldr	r0, [r3, #0]
  2dc136:	6803      	ldr	r3, [r0, #0]
  2dc138:	6d9b      	ldr	r3, [r3, #88]
  2dc13a:	4798      	blx	r3
  2dc13c:	4652      	mov	r2, sl
  2dc13e:	58a3      	ldr	r3, [r4, r2]
  2dc140:	1c07      	adds	r7, r0, #0
  2dc142:	6818      	ldr	r0, [r3, #0]
  2dc144:	6882      	ldr	r2, [r0, #8]
  2dc146:	2a00      	cmp	r2, #0
  2dc148:	dd06      	ble.n	2dc158 <_ZN30CustomSceneNodeAnimatorBlender22computeAnimationValuesEj+0xd8>
  2dc14a:	1c29      	adds	r1, r5, #0
  2dc14c:	f7ff ff32 	bl	2dbfb4 <_ZNK29CustomSceneNodeAnimatorFilter10isFilteredEi>
  2dc150:	2800      	cmp	r0, #0
  2dc152:	d133      	bne.n	2dc1bc <_ZN30CustomSceneNodeAnimatorBlender22computeAnimationValuesEj+0x13c>
  2dc154:	4652      	mov	r2, sl
  2dc156:	58a3      	ldr	r3, [r4, r2]
  2dc158:	6858      	ldr	r0, [r3, #4]
  2dc15a:	6883      	ldr	r3, [r0, #8]
  2dc15c:	2b00      	cmp	r3, #0
  2dc15e:	dd04      	ble.n	2dc16a <_ZN30CustomSceneNodeAnimatorBlender22computeAnimationValuesEj+0xea>
  2dc160:	1c29      	adds	r1, r5, #0
  2dc162:	f7ff ff27 	bl	2dbfb4 <_ZNK29CustomSceneNodeAnimatorFilter10isFilteredEi>
  2dc166:	2800      	cmp	r0, #0
  2dc168:	d130      	bne.n	2dc1cc <_ZN30CustomSceneNodeAnimatorBlender22computeAnimationValuesEj+0x14c>
  2dc16a:	6b63      	ldr	r3, [r4, #52]
  2dc16c:	464a      	mov	r2, r9
  2dc16e:	601a      	str	r2, [r3, #0]
  2dc170:	6b63      	ldr	r3, [r4, #52]
  2dc172:	465a      	mov	r2, fp
  2dc174:	605a      	str	r2, [r3, #4]
  2dc176:	6ce3      	ldr	r3, [r4, #76]
  2dc178:	6b62      	ldr	r2, [r4, #52]
  2dc17a:	6838      	ldr	r0, [r7, #0]
  2dc17c:	5999      	ldr	r1, [r3, r6]
  2dc17e:	6ba3      	ldr	r3, [r4, #56]
  2dc180:	1a9b      	subs	r3, r3, r2
  2dc182:	6da2      	ldr	r2, [r4, #88]
  2dc184:	109b      	asrs	r3, r3, #2
  2dc186:	5996      	ldr	r6, [r2, r6]
  2dc188:	6b62      	ldr	r2, [r4, #52]
  2dc18a:	9600      	str	r6, [sp, #0]
  2dc18c:	6906      	ldr	r6, [r0, #16]
  2dc18e:	1c38      	adds	r0, r7, #0
  2dc190:	47b0      	blx	r6
  2dc192:	6da3      	ldr	r3, [r4, #88]
  2dc194:	6de2      	ldr	r2, [r4, #92]
  2dc196:	3501      	adds	r5, #1
  2dc198:	1c2e      	adds	r6, r5, #0
  2dc19a:	1ad2      	subs	r2, r2, r3
  2dc19c:	1092      	asrs	r2, r2, #2
  2dc19e:	4295      	cmp	r5, r2
  2dc1a0:	d3b8      	bcc.n	2dc114 <_ZN30CustomSceneNodeAnimatorBlender22computeAnimationValuesEj+0x94>
  2dc1a2:	6b62      	ldr	r2, [r4, #52]
  2dc1a4:	464b      	mov	r3, r9
  2dc1a6:	6013      	str	r3, [r2, #0]
  2dc1a8:	6b63      	ldr	r3, [r4, #52]
  2dc1aa:	465a      	mov	r2, fp
  2dc1ac:	605a      	str	r2, [r3, #4]
  2dc1ae:	b003      	add	sp, #12
  2dc1b0:	bc3c      	pop	{r2, r3, r4, r5}
  2dc1b2:	4690      	mov	r8, r2
  2dc1b4:	4699      	mov	r9, r3
  2dc1b6:	46a2      	mov	sl, r4
  2dc1b8:	46ab      	mov	fp, r5
  2dc1ba:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2dc1bc:	6b63      	ldr	r3, [r4, #52]
  2dc1be:	2200      	movs	r2, #0
  2dc1c0:	601a      	str	r2, [r3, #0]
  2dc1c2:	6b63      	ldr	r3, [r4, #52]
  2dc1c4:	22fe      	movs	r2, #254
  2dc1c6:	0592      	lsls	r2, r2, #22
  2dc1c8:	605a      	str	r2, [r3, #4]
  2dc1ca:	e7d4      	b.n	2dc176 <_ZN30CustomSceneNodeAnimatorBlender22computeAnimationValuesEj+0xf6>
  2dc1cc:	6b63      	ldr	r3, [r4, #52]
  2dc1ce:	22fe      	movs	r2, #254
  2dc1d0:	0592      	lsls	r2, r2, #22
  2dc1d2:	601a      	str	r2, [r3, #0]
  2dc1d4:	6b63      	ldr	r3, [r4, #52]
  2dc1d6:	2200      	movs	r2, #0
  2dc1d8:	605a      	str	r2, [r3, #4]
  2dc1da:	e7cc      	b.n	2dc176 <_ZN30CustomSceneNodeAnimatorBlender22computeAnimationValuesEj+0xf6>
  2dc1dc:	2380      	movs	r3, #128
  2dc1de:	2284      	movs	r2, #132
  2dc1e0:	58c3      	ldr	r3, [r0, r3]
  2dc1e2:	5882      	ldr	r2, [r0, r2]
  2dc1e4:	1ad2      	subs	r2, r2, r3
  2dc1e6:	1092      	asrs	r2, r2, #2
  2dc1e8:	2a00      	cmp	r2, #0
  2dc1ea:	d104      	bne.n	2dc1f6 <_ZN30CustomSceneNodeAnimatorBlender22computeAnimationValuesEj+0x176>
  2dc1ec:	1c20      	adds	r0, r4, #0
  2dc1ee:	4651      	mov	r1, sl
  2dc1f0:	f1bc f800 	bl	4981f4 <_ZN6glitch7collada25CSceneNodeAnimatorBlender22computeAnimationValuesEj>
  2dc1f4:	e7db      	b.n	2dc1ae <_ZN30CustomSceneNodeAnimatorBlender22computeAnimationValuesEj+0x12e>
  2dc1f6:	681b      	ldr	r3, [r3, #0]
  2dc1f8:	689b      	ldr	r3, [r3, #8]
  2dc1fa:	2b00      	cmp	r3, #0
  2dc1fc:	dd00      	ble.n	2dc200 <_ZN30CustomSceneNodeAnimatorBlender22computeAnimationValuesEj+0x180>
  2dc1fe:	e74c      	b.n	2dc09a <_ZN30CustomSceneNodeAnimatorBlender22computeAnimationValuesEj+0x1a>
  2dc200:	e7f4      	b.n	2dc1ec <_ZN30CustomSceneNodeAnimatorBlender22computeAnimationValuesEj+0x16c>
