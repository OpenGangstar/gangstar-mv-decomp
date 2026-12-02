/* _ZN11MenuManager13preloadGlyphsEb
 * MenuManager::preloadGlyphs(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61834
 * Address: 0x0035615d  Size: 0x1c0
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61834
 * Status: analysis listing
 */

0035615c <_ZN11MenuManager13preloadGlyphsEb>:
  35615c:	b5f0      	push	{r4, r5, r6, r7, lr}
  35615e:	465f      	mov	r7, fp
  356160:	4656      	mov	r6, sl
  356162:	464d      	mov	r5, r9
  356164:	4644      	mov	r4, r8
  356166:	b4f0      	push	{r4, r5, r6, r7}
  356168:	4c60      	ldr	r4, [pc, #384]	(3562ec <_ZN11MenuManager13preloadGlyphsEb+0x190>)
  35616a:	4a61      	ldr	r2, [pc, #388]	(3562f0 <_ZN11MenuManager13preloadGlyphsEb+0x194>)
  35616c:	4b61      	ldr	r3, [pc, #388]	(3562f4 <_ZN11MenuManager13preloadGlyphsEb+0x198>)
  35616e:	44a5      	add	sp, r4
  356170:	447a      	add	r2, pc
  356172:	9307      	str	r3, [sp, #28]
  356174:	58d3      	ldr	r3, [r2, r3]
  356176:	1c0c      	adds	r4, r1, #0
  356178:	495f      	ldr	r1, [pc, #380]	(3562f8 <_ZN11MenuManager13preloadGlyphsEb+0x19c>)
  35617a:	681b      	ldr	r3, [r3, #0]
  35617c:	9203      	str	r2, [sp, #12]
  35617e:	4469      	add	r1, sp
  356180:	600b      	str	r3, [r1, #0]
  356182:	1c06      	adds	r6, r0, #0
  356184:	f72c f940 	bl	282408 <_ZN11Application11GetInstanceEv>
  356188:	9a03      	ldr	r2, [sp, #12]
  35618a:	4b5c      	ldr	r3, [pc, #368]	(3562fc <_ZN11MenuManager13preloadGlyphsEb+0x1a0>)
  35618c:	58d3      	ldr	r3, [r2, r3]
  35618e:	4a5c      	ldr	r2, [pc, #368]	(356300 <_ZN11MenuManager13preloadGlyphsEb+0x1a4>)
  356190:	5882      	ldr	r2, [r0, r2]
  356192:	6852      	ldr	r2, [r2, #4]
  356194:	0092      	lsls	r2, r2, #2
  356196:	58d2      	ldr	r2, [r2, r3]
  356198:	9204      	str	r2, [sp, #16]
  35619a:	2c00      	cmp	r4, #0
  35619c:	d000      	beq.n	3561a0 <_ZN11MenuManager13preloadGlyphsEb+0x44>
  35619e:	e09f      	b.n	3562e0 <_ZN11MenuManager13preloadGlyphsEb+0x184>
  3561a0:	23ec      	movs	r3, #236
  3561a2:	005b      	lsls	r3, r3, #1
  3561a4:	5cf3      	ldrb	r3, [r6, r3]
  3561a6:	2b00      	cmp	r3, #0
  3561a8:	d011      	beq.n	3561ce <_ZN11MenuManager13preloadGlyphsEb+0x72>
  3561aa:	9903      	ldr	r1, [sp, #12]
  3561ac:	9a07      	ldr	r2, [sp, #28]
  3561ae:	588b      	ldr	r3, [r1, r2]
  3561b0:	4951      	ldr	r1, [pc, #324]	(3562f8 <_ZN11MenuManager13preloadGlyphsEb+0x19c>)
  3561b2:	4469      	add	r1, sp
  3561b4:	680a      	ldr	r2, [r1, #0]
  3561b6:	681b      	ldr	r3, [r3, #0]
  3561b8:	429a      	cmp	r2, r3
  3561ba:	d000      	beq.n	3561be <_ZN11MenuManager13preloadGlyphsEb+0x62>
  3561bc:	e094      	b.n	3562e8 <_ZN11MenuManager13preloadGlyphsEb+0x18c>
  3561be:	4b51      	ldr	r3, [pc, #324]	(356304 <_ZN11MenuManager13preloadGlyphsEb+0x1a8>)
  3561c0:	449d      	add	sp, r3
  3561c2:	bc3c      	pop	{r2, r3, r4, r5}
  3561c4:	4690      	mov	r8, r2
  3561c6:	4699      	mov	r9, r3
  3561c8:	46a2      	mov	sl, r4
  3561ca:	46ab      	mov	fp, r5
  3561cc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3561ce:	23b4      	movs	r3, #180
  3561d0:	58f4      	ldr	r4, [r6, r3]
  3561d2:	f7ff fe83 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  3561d6:	f7fe fbcb 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  3561da:	f05a fbed 	bl	3b09b8 <_ZNK8RenderFX7GetRootEv>
  3561de:	2300      	movs	r3, #0
  3561e0:	6901      	ldr	r1, [r0, #16]
  3561e2:	2200      	movs	r2, #0
  3561e4:	1c20      	adds	r0, r4, #0
  3561e6:	f05b f955 	bl	3b1494 <_ZN8RenderFX14FindCharactersEPN7gameswf9characterEPKci>
  3561ea:	6843      	ldr	r3, [r0, #4]
  3561ec:	1c05      	adds	r5, r0, #0
  3561ee:	2b00      	cmp	r3, #0
  3561f0:	dd22      	ble.n	356238 <_ZN11MenuManager13preloadGlyphsEb+0xdc>
  3561f2:	4b45      	ldr	r3, [pc, #276]	(356308 <_ZN11MenuManager13preloadGlyphsEb+0x1ac>)
  3561f4:	9903      	ldr	r1, [sp, #12]
  3561f6:	2400      	movs	r4, #0
  3561f8:	46a2      	mov	sl, r4
  3561fa:	18c9      	adds	r1, r1, r3
  3561fc:	4688      	mov	r8, r1
  3561fe:	1c37      	adds	r7, r6, #0
  356200:	e003      	b.n	35620a <_ZN11MenuManager13preloadGlyphsEb+0xae>
  356202:	686b      	ldr	r3, [r5, #4]
  356204:	3401      	adds	r4, #1
  356206:	429c      	cmp	r4, r3
  356208:	da15      	bge.n	356236 <_ZN11MenuManager13preloadGlyphsEb+0xda>
  35620a:	682b      	ldr	r3, [r5, #0]
  35620c:	00a6      	lsls	r6, r4, #2
  35620e:	2120      	movs	r1, #32
  356210:	5998      	ldr	r0, [r3, r6]
  356212:	6803      	ldr	r3, [r0, #0]
  356214:	689b      	ldr	r3, [r3, #8]
  356216:	4798      	blx	r3
  356218:	2800      	cmp	r0, #0
  35621a:	d0f2      	beq.n	356202 <_ZN11MenuManager13preloadGlyphsEb+0xa6>
  35621c:	682b      	ldr	r3, [r5, #0]
  35621e:	4652      	mov	r2, sl
  356220:	1c38      	adds	r0, r7, #0
  356222:	5999      	ldr	r1, [r3, r6]
  356224:	9200      	str	r2, [sp, #0]
  356226:	2300      	movs	r3, #0
  356228:	4642      	mov	r2, r8
  35622a:	f7fe fcf9 	bl	354c20 <_ZN11MenuManager13setMenuFXTextEPN7gameswf9characterEPKcbb>
  35622e:	686b      	ldr	r3, [r5, #4]
  356230:	3401      	adds	r4, #1
  356232:	429c      	cmp	r4, r3
  356234:	dbe9      	blt.n	35620a <_ZN11MenuManager13preloadGlyphsEb+0xae>
  356236:	1c3e      	adds	r6, r7, #0
  356238:	4b34      	ldr	r3, [pc, #208]	(35630c <_ZN11MenuManager13preloadGlyphsEb+0x1b0>)
  35623a:	9903      	ldr	r1, [sp, #12]
  35623c:	af0a      	add	r7, sp, #40
  35623e:	58cc      	ldr	r4, [r1, r3]
  356240:	4b33      	ldr	r3, [pc, #204]	(356310 <_ZN11MenuManager13preloadGlyphsEb+0x1b4>)
  356242:	2127      	movs	r1, #39
  356244:	1c22      	adds	r2, r4, #0
  356246:	32a8      	adds	r2, #168
  356248:	446b      	add	r3, sp
  35624a:	469a      	mov	sl, r3
  35624c:	9205      	str	r2, [sp, #20]
  35624e:	4b31      	ldr	r3, [pc, #196]	(356314 <_ZN11MenuManager13preloadGlyphsEb+0x1b8>)
  356250:	9a03      	ldr	r2, [sp, #12]
  356252:	4469      	add	r1, sp
  356254:	4689      	mov	r9, r1
  356256:	18d3      	adds	r3, r2, r3
  356258:	9306      	str	r3, [sp, #24]
  35625a:	2300      	movs	r3, #0
  35625c:	469b      	mov	fp, r3
  35625e:	4653      	mov	r3, sl
  356260:	46b2      	mov	sl, r6
  356262:	1c1e      	adds	r6, r3, #0
  356264:	6863      	ldr	r3, [r4, #4]
  356266:	6822      	ldr	r2, [r4, #0]
  356268:	9906      	ldr	r1, [sp, #24]
  35626a:	9300      	str	r3, [sp, #0]
  35626c:	1c30      	adds	r0, r6, #0
  35626e:	9b04      	ldr	r3, [sp, #16]
  356270:	f728 ee36 	blx	27eee0 <_stack+0x1feee0>
  356274:	2201      	movs	r2, #1
  356276:	4649      	mov	r1, r9
  356278:	700a      	strb	r2, [r1, #0]
  35627a:	1c30      	adds	r0, r6, #0
  35627c:	4926      	ldr	r1, [pc, #152]	(356318 <_ZN11MenuManager13preloadGlyphsEb+0x1bc>)
  35627e:	464a      	mov	r2, r9
  356280:	f0aa f91c 	bl	4004bc <_ZN6glitch2io14CGlfFileSystem4openEPKcN3glf3ios8openflagEPb>
  356284:	1e05      	subs	r5, r0, #0
  356286:	d015      	beq.n	3562b4 <_ZN11MenuManager13preloadGlyphsEb+0x158>
  356288:	682b      	ldr	r3, [r5, #0]
  35628a:	1c28      	adds	r0, r5, #0
  35628c:	6b1b      	ldr	r3, [r3, #48]
  35628e:	4798      	blx	r3
  356290:	682b      	ldr	r3, [r5, #0]
  356292:	4680      	mov	r8, r0
  356294:	1c39      	adds	r1, r7, #0
  356296:	68db      	ldr	r3, [r3, #12]
  356298:	4642      	mov	r2, r8
  35629a:	1c28      	adds	r0, r5, #0
  35629c:	4798      	blx	r3
  35629e:	4659      	mov	r1, fp
  3562a0:	4643      	mov	r3, r8
  3562a2:	465a      	mov	r2, fp
  3562a4:	54f9      	strb	r1, [r7, r3]
  3562a6:	4650      	mov	r0, sl
  3562a8:	9200      	str	r2, [sp, #0]
  3562aa:	68a1      	ldr	r1, [r4, #8]
  3562ac:	1c3a      	adds	r2, r7, #0
  3562ae:	2300      	movs	r3, #0
  3562b0:	f7fe fce4 	bl	354c7c <_ZN11MenuManager13setMenuFXTextEPKcS1_bb>
  3562b4:	9b05      	ldr	r3, [sp, #20]
  3562b6:	340c      	adds	r4, #12
  3562b8:	429c      	cmp	r4, r3
  3562ba:	d1d3      	bne.n	356264 <_ZN11MenuManager13preloadGlyphsEb+0x108>
  3562bc:	23b4      	movs	r3, #180
  3562be:	4656      	mov	r6, sl
  3562c0:	58f0      	ldr	r0, [r6, r3]
  3562c2:	2100      	movs	r1, #0
  3562c4:	f05c fe48 	bl	3b2f58 <_ZN8RenderFX13PreloadGlyphsEPN7gameswf9characterE>
  3562c8:	2400      	movs	r4, #0
  3562ca:	2201      	movs	r2, #1
  3562cc:	1c21      	adds	r1, r4, #0
  3562ce:	1c30      	adds	r0, r6, #0
  3562d0:	4252      	negs	r2, r2
  3562d2:	2300      	movs	r3, #0
  3562d4:	3401      	adds	r4, #1
  3562d6:	f7fe ffcd 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  3562da:	2c17      	cmp	r4, #23
  3562dc:	d1f5      	bne.n	3562ca <_ZN11MenuManager13preloadGlyphsEb+0x16e>
  3562de:	e764      	b.n	3561aa <_ZN11MenuManager13preloadGlyphsEb+0x4e>
  3562e0:	2000      	movs	r0, #0
  3562e2:	f05c fa6d 	bl	3b27c0 <_ZN8RenderFX10ClearFontsEPN7gameswf14player_contextE>
  3562e6:	e75b      	b.n	3561a0 <_ZN11MenuManager13preloadGlyphsEb+0x44>
  3562e8:	f728 eab2 	blx	27e850 <_stack+0x1fe850>
  3562ec:	fffffacc 	.word	0xfffffacc
  3562f0:	0031da14 	.word	0x0031da14
  3562f4:	00002ec8 	.word	0x00002ec8
  3562f8:	0000052c 	.word	0x0000052c
  3562fc:	00000da8 	.word	0x00000da8
  356300:	000179e0 	.word	0x000179e0
  356304:	00000534 	.word	0x00000534
  356308:	fff87614 	.word	0xfff87614
  35630c:	0000121c 	.word	0x0000121c
  356310:	0000042c 	.word	0x0000042c
  356314:	fff4f75c 	.word	0xfff4f75c
  356318:	00000801 	.word	0x00000801
