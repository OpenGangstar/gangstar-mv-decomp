/* _ZN8RenderFX11SearchIndex4FindEPKc
 * RenderFX::SearchIndex::Find(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59450
 * Address: 0x003b314d  Size: 0x130
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59450
 * Status: analysis listing
 */

003b314c <_ZN8RenderFX11SearchIndex4FindEPKc>:
  3b314c:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b314e:	465f      	mov	r7, fp
  3b3150:	4656      	mov	r6, sl
  3b3152:	464d      	mov	r5, r9
  3b3154:	4644      	mov	r4, r8
  3b3156:	b4f0      	push	{r4, r5, r6, r7}
  3b3158:	4c46      	ldr	r4, [pc, #280]	(3b3274 <_ZN8RenderFX11SearchIndex4FindEPKc+0x128>)
  3b315a:	4a47      	ldr	r2, [pc, #284]	(3b3278 <_ZN8RenderFX11SearchIndex4FindEPKc+0x12c>)
  3b315c:	b0ad      	sub	sp, #180
  3b315e:	447c      	add	r4, pc
  3b3160:	58a3      	ldr	r3, [r4, r2]
  3b3162:	1c07      	adds	r7, r0, #0
  3b3164:	1c08      	adds	r0, r1, #0
  3b3166:	681b      	ldr	r3, [r3, #0]
  3b3168:	1c0e      	adds	r6, r1, #0
  3b316a:	4693      	mov	fp, r2
  3b316c:	932b      	str	r3, [sp, #172]
  3b316e:	f6cb e990 	blx	27e490 <_stack+0x1fe490>
  3b3172:	1830      	adds	r0, r6, r0
  3b3174:	9001      	str	r0, [sp, #4]
  3b3176:	212e      	movs	r1, #46
  3b3178:	1c30      	adds	r0, r6, #0
  3b317a:	f6cb ebc4 	blx	27e904 <_stack+0x1fe904>
  3b317e:	1c41      	adds	r1, r0, #1
  3b3180:	2800      	cmp	r0, #0
  3b3182:	d100      	bne.n	3b3186 <_ZN8RenderFX11SearchIndex4FindEPKc+0x3a>
  3b3184:	e06c      	b.n	3b3260 <_ZN8RenderFX11SearchIndex4FindEPKc+0x114>
  3b3186:	9b01      	ldr	r3, [sp, #4]
  3b3188:	ad26      	add	r5, sp, #152
  3b318a:	1c28      	adds	r0, r5, #0
  3b318c:	1a5a      	subs	r2, r3, r1
  3b318e:	f7c3 ff2f 	bl	376ff0 <_ZN7gameswf9tu_stringC1EPKci>
  3b3192:	1c38      	adds	r0, r7, #0
  3b3194:	1c29      	adds	r1, r5, #0
  3b3196:	f7fd fe35 	bl	3b0e04 <_ZNK7gameswf4hashINS_9tu_stringEPNS_5arrayIN8RenderFX11SearchIndex5EntryEEENS_19string_hash_functorIS1_EEE10find_indexERKS1_>
  3b319a:	2800      	cmp	r0, #0
  3b319c:	db48      	blt.n	3b3230 <_ZN8RenderFX11SearchIndex4FindEPKc+0xe4>
  3b319e:	683b      	ldr	r3, [r7, #0]
  3b31a0:	0140      	lsls	r0, r0, #5
  3b31a2:	1818      	adds	r0, r3, r0
  3b31a4:	6a47      	ldr	r7, [r0, #36]
  3b31a6:	687b      	ldr	r3, [r7, #4]
  3b31a8:	2b00      	cmp	r3, #0
  3b31aa:	dd41      	ble.n	3b3230 <_ZN8RenderFX11SearchIndex4FindEPKc+0xe4>
  3b31ac:	2200      	movs	r2, #0
  3b31ae:	ab06      	add	r3, sp, #24
  3b31b0:	46a8      	mov	r8, r5
  3b31b2:	9202      	str	r2, [sp, #8]
  3b31b4:	9203      	str	r2, [sp, #12]
  3b31b6:	46a2      	mov	sl, r4
  3b31b8:	1c1d      	adds	r5, r3, #0
  3b31ba:	46b1      	mov	r9, r6
  3b31bc:	683b      	ldr	r3, [r7, #0]
  3b31be:	9a02      	ldr	r2, [sp, #8]
  3b31c0:	464c      	mov	r4, r9
  3b31c2:	1c20      	adds	r0, r4, #0
  3b31c4:	189b      	adds	r3, r3, r2
  3b31c6:	1c1e      	adds	r6, r3, #0
  3b31c8:	3604      	adds	r6, #4
  3b31ca:	212e      	movs	r1, #46
  3b31cc:	9705      	str	r7, [sp, #20]
  3b31ce:	9304      	str	r3, [sp, #16]
  3b31d0:	1c37      	adds	r7, r6, #0
  3b31d2:	f6cb ef2e 	blx	27f030 <_stack+0x1ff030>
  3b31d6:	2800      	cmp	r0, #0
  3b31d8:	d01a      	beq.n	3b3210 <_ZN8RenderFX11SearchIndex4FindEPKc+0xc4>
  3b31da:	1b06      	subs	r6, r0, r4
  3b31dc:	1c21      	adds	r1, r4, #0
  3b31de:	1c28      	adds	r0, r5, #0
  3b31e0:	1c32      	adds	r2, r6, #0
  3b31e2:	f6cb ed64 	blx	27ecac <_stack+0x1fecac>
  3b31e6:	2300      	movs	r3, #0
  3b31e8:	55ab      	strb	r3, [r5, r6]
  3b31ea:	1c38      	adds	r0, r7, #0
  3b31ec:	1c29      	adds	r1, r5, #0
  3b31ee:	f6cb ef0e 	blx	27f00c <_stack+0x1ff00c>
  3b31f2:	2800      	cmp	r0, #0
  3b31f4:	d00e      	beq.n	3b3214 <_ZN8RenderFX11SearchIndex4FindEPKc+0xc8>
  3b31f6:	1987      	adds	r7, r0, r6
  3b31f8:	2300      	movs	r3, #0
  3b31fa:	56fb      	ldrsb	r3, [r7, r3]
  3b31fc:	2b00      	cmp	r3, #0
  3b31fe:	d031      	beq.n	3b3264 <_ZN8RenderFX11SearchIndex4FindEPKc+0x118>
  3b3200:	3601      	adds	r6, #1
  3b3202:	19a4      	adds	r4, r4, r6
  3b3204:	1c20      	adds	r0, r4, #0
  3b3206:	212e      	movs	r1, #46
  3b3208:	f6cb ef12 	blx	27f030 <_stack+0x1ff030>
  3b320c:	2800      	cmp	r0, #0
  3b320e:	d1e4      	bne.n	3b31da <_ZN8RenderFX11SearchIndex4FindEPKc+0x8e>
  3b3210:	9801      	ldr	r0, [sp, #4]
  3b3212:	e7e2      	b.n	3b31da <_ZN8RenderFX11SearchIndex4FindEPKc+0x8e>
  3b3214:	9a02      	ldr	r2, [sp, #8]
  3b3216:	9b03      	ldr	r3, [sp, #12]
  3b3218:	9f05      	ldr	r7, [sp, #20]
  3b321a:	3205      	adds	r2, #5
  3b321c:	3301      	adds	r3, #1
  3b321e:	32ff      	adds	r2, #255
  3b3220:	9303      	str	r3, [sp, #12]
  3b3222:	9202      	str	r2, [sp, #8]
  3b3224:	687b      	ldr	r3, [r7, #4]
  3b3226:	9a03      	ldr	r2, [sp, #12]
  3b3228:	429a      	cmp	r2, r3
  3b322a:	dbc7      	blt.n	3b31bc <_ZN8RenderFX11SearchIndex4FindEPKc+0x70>
  3b322c:	4654      	mov	r4, sl
  3b322e:	4645      	mov	r5, r8
  3b3230:	2600      	movs	r6, #0
  3b3232:	2300      	movs	r3, #0
  3b3234:	56eb      	ldrsb	r3, [r5, r3]
  3b3236:	3301      	adds	r3, #1
  3b3238:	d00d      	beq.n	3b3256 <_ZN8RenderFX11SearchIndex4FindEPKc+0x10a>
  3b323a:	465a      	mov	r2, fp
  3b323c:	58a3      	ldr	r3, [r4, r2]
  3b323e:	9a2b      	ldr	r2, [sp, #172]
  3b3240:	1c30      	adds	r0, r6, #0
  3b3242:	681b      	ldr	r3, [r3, #0]
  3b3244:	429a      	cmp	r2, r3
  3b3246:	d112      	bne.n	3b326e <_ZN8RenderFX11SearchIndex4FindEPKc+0x122>
  3b3248:	b02d      	add	sp, #180
  3b324a:	bc3c      	pop	{r2, r3, r4, r5}
  3b324c:	4690      	mov	r8, r2
  3b324e:	4699      	mov	r9, r3
  3b3250:	46a2      	mov	sl, r4
  3b3252:	46ab      	mov	fp, r5
  3b3254:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b3256:	68e8      	ldr	r0, [r5, #12]
  3b3258:	68a9      	ldr	r1, [r5, #8]
  3b325a:	f7c4 fb03 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  3b325e:	e7ec      	b.n	3b323a <_ZN8RenderFX11SearchIndex4FindEPKc+0xee>
  3b3260:	1c31      	adds	r1, r6, #0
  3b3262:	e790      	b.n	3b3186 <_ZN8RenderFX11SearchIndex4FindEPKc+0x3a>
  3b3264:	9a04      	ldr	r2, [sp, #16]
  3b3266:	4654      	mov	r4, sl
  3b3268:	4645      	mov	r5, r8
  3b326a:	6816      	ldr	r6, [r2, #0]
  3b326c:	e7e1      	b.n	3b3232 <_ZN8RenderFX11SearchIndex4FindEPKc+0xe6>
  3b326e:	f6cb eaf0 	blx	27e850 <_stack+0x1fe850>
  3b3272:	46c0      	nop			(mov r8, r8)
  3b3274:	002c0a26 	.word	0x002c0a26
  3b3278:	00002ec8 	.word	0x00002ec8
