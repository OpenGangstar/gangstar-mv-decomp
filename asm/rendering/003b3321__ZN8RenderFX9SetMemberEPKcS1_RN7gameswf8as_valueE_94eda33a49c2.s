/* _ZN8RenderFX9SetMemberEPKcS1_RN7gameswf8as_valueE
 * RenderFX::SetMember(char const*, char const*, gameswf::as_value&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52017
 * Address: 0x003b3321  Size: 0xa8
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52017
 * Status: analysis listing
 */

003b3320 <_ZN8RenderFX9SetMemberEPKcS1_RN7gameswf8as_valueE>:
  3b3320:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b3322:	4657      	mov	r7, sl
  3b3324:	464e      	mov	r6, r9
  3b3326:	4645      	mov	r5, r8
  3b3328:	b4e0      	push	{r5, r6, r7}
  3b332a:	4c25      	ldr	r4, [pc, #148]	(3b33c0 <_ZN8RenderFX9SetMemberEPKcS1_RN7gameswf8as_valueE+0xa0>)
  3b332c:	468a      	mov	sl, r1
  3b332e:	4925      	ldr	r1, [pc, #148]	(3b33c4 <_ZN8RenderFX9SetMemberEPKcS1_RN7gameswf8as_valueE+0xa4>)
  3b3330:	447c      	add	r4, pc
  3b3332:	4699      	mov	r9, r3
  3b3334:	5863      	ldr	r3, [r4, r1]
  3b3336:	b08c      	sub	sp, #48
  3b3338:	ad06      	add	r5, sp, #24
  3b333a:	681b      	ldr	r3, [r3, #0]
  3b333c:	1c07      	adds	r7, r0, #0
  3b333e:	4688      	mov	r8, r1
  3b3340:	1c28      	adds	r0, r5, #0
  3b3342:	1c11      	adds	r1, r2, #0
  3b3344:	930b      	str	r3, [sp, #44]
  3b3346:	f7a1 fcad 	bl	354ca4 <_ZN7gameswf9tu_stringC1EPKc>
  3b334a:	1c38      	adds	r0, r7, #0
  3b334c:	4651      	mov	r1, sl
  3b334e:	f7fe fa8f 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  3b3352:	1e06      	subs	r6, r0, #0
  3b3354:	d029      	beq.n	3b33aa <_ZN8RenderFX9SetMemberEPKcS1_RN7gameswf8as_valueE+0x8a>
  3b3356:	6833      	ldr	r3, [r6, #0]
  3b3358:	af01      	add	r7, sp, #4
  3b335a:	1c29      	adds	r1, r5, #0
  3b335c:	69db      	ldr	r3, [r3, #28]
  3b335e:	1c38      	adds	r0, r7, #0
  3b3360:	469a      	mov	sl, r3
  3b3362:	f7c4 fd21 	bl	377da8 <_ZN7gameswf9tu_stringC1ERKS0_>
  3b3366:	1c30      	adds	r0, r6, #0
  3b3368:	1c39      	adds	r1, r7, #0
  3b336a:	464a      	mov	r2, r9
  3b336c:	47d0      	blx	sl
  3b336e:	2300      	movs	r3, #0
  3b3370:	56fb      	ldrsb	r3, [r7, r3]
  3b3372:	3301      	adds	r3, #1
  3b3374:	d014      	beq.n	3b33a0 <_ZN8RenderFX9SetMemberEPKcS1_RN7gameswf8as_valueE+0x80>
  3b3376:	2300      	movs	r3, #0
  3b3378:	56eb      	ldrsb	r3, [r5, r3]
  3b337a:	3301      	adds	r3, #1
  3b337c:	d00b      	beq.n	3b3396 <_ZN8RenderFX9SetMemberEPKcS1_RN7gameswf8as_valueE+0x76>
  3b337e:	4642      	mov	r2, r8
  3b3380:	58a3      	ldr	r3, [r4, r2]
  3b3382:	9a0b      	ldr	r2, [sp, #44]
  3b3384:	681b      	ldr	r3, [r3, #0]
  3b3386:	429a      	cmp	r2, r3
  3b3388:	d118      	bne.n	3b33bc <_ZN8RenderFX9SetMemberEPKcS1_RN7gameswf8as_valueE+0x9c>
  3b338a:	b00c      	add	sp, #48
  3b338c:	bc1c      	pop	{r2, r3, r4}
  3b338e:	4690      	mov	r8, r2
  3b3390:	4699      	mov	r9, r3
  3b3392:	46a2      	mov	sl, r4
  3b3394:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b3396:	68e8      	ldr	r0, [r5, #12]
  3b3398:	68a9      	ldr	r1, [r5, #8]
  3b339a:	f7c4 fa63 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  3b339e:	e7ee      	b.n	3b337e <_ZN8RenderFX9SetMemberEPKcS1_RN7gameswf8as_valueE+0x5e>
  3b33a0:	68f8      	ldr	r0, [r7, #12]
  3b33a2:	68b9      	ldr	r1, [r7, #8]
  3b33a4:	f7c4 fa5e 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  3b33a8:	e7e5      	b.n	3b3376 <_ZN8RenderFX9SetMemberEPKcS1_RN7gameswf8as_valueE+0x56>
  3b33aa:	6bf8      	ldr	r0, [r7, #60]
  3b33ac:	f7d9 fc94 	bl	38ccd8 <_ZN7gameswf4root14get_root_movieEv>
  3b33b0:	4651      	mov	r1, sl
  3b33b2:	f7d3 fa17 	bl	3867e4 <_ZN7gameswf9as_object11find_targetEPKc>
  3b33b6:	1e06      	subs	r6, r0, #0
  3b33b8:	d0dd      	beq.n	3b3376 <_ZN8RenderFX9SetMemberEPKcS1_RN7gameswf8as_valueE+0x56>
  3b33ba:	e7cc      	b.n	3b3356 <_ZN8RenderFX9SetMemberEPKcS1_RN7gameswf8as_valueE+0x36>
  3b33bc:	f6cb ea48 	blx	27e850 <_stack+0x1fe850>
  3b33c0:	002c0854 	.word	0x002c0854
  3b33c4:	00002ec8 	.word	0x00002ec8
