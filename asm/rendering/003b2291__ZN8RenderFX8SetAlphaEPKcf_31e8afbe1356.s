/* _ZN8RenderFX8SetAlphaEPKcf
 * RenderFX::SetAlpha(char const*, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61397
 * Address: 0x003b2291  Size: 0x60
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61397
 * Status: analysis listing
 */

003b2290 <_ZN8RenderFX8SetAlphaEPKcf>:
  3b2290:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b2292:	4d13      	ldr	r5, [pc, #76]	(3b22e0 <_ZN8RenderFX8SetAlphaEPKcf+0x50>)
  3b2294:	b089      	sub	sp, #36
  3b2296:	1c16      	adds	r6, r2, #0
  3b2298:	447d      	add	r5, pc
  3b229a:	f7ff fae9 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  3b229e:	1e07      	subs	r7, r0, #0
  3b22a0:	d015      	beq.n	3b22ce <_ZN8RenderFX8SetAlphaEPKcf+0x3e>
  3b22a2:	4b10      	ldr	r3, [pc, #64]	(3b22e4 <_ZN8RenderFX8SetAlphaEPKcf+0x54>)
  3b22a4:	466c      	mov	r4, sp
  3b22a6:	58ea      	ldr	r2, [r5, r3]
  3b22a8:	466b      	mov	r3, sp
  3b22aa:	ca23      	ldmia	r2!, {r0, r1, r5}
  3b22ac:	c323      	stmia	r3!, {r0, r1, r5}
  3b22ae:	ca23      	ldmia	r2!, {r0, r1, r5}
  3b22b0:	c323      	stmia	r3!, {r0, r1, r5}
  3b22b2:	ca03      	ldmia	r2!, {r0, r1}
  3b22b4:	c303      	stmia	r3!, {r0, r1}
  3b22b6:	1c30      	adds	r0, r6, #0
  3b22b8:	490b      	ldr	r1, [pc, #44]	(3b22e8 <_ZN8RenderFX8SetAlphaEPKcf+0x58>)
  3b22ba:	f6cc eb60 	blx	27e97c <_stack+0x1fe97c>
  3b22be:	2800      	cmp	r0, #0
  3b22c0:	d107      	bne.n	3b22d2 <_ZN8RenderFX8SetAlphaEPKcf+0x42>
  3b22c2:	2600      	movs	r6, #0
  3b22c4:	1c38      	adds	r0, r7, #0
  3b22c6:	4669      	mov	r1, sp
  3b22c8:	61a6      	str	r6, [r4, #24]
  3b22ca:	f7c5 fe8d 	bl	377fe8 <_ZN7gameswf9character10set_cxformERKNS_6cxformE>
  3b22ce:	b009      	add	sp, #36
  3b22d0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b22d2:	1c30      	adds	r0, r6, #0
  3b22d4:	4905      	ldr	r1, [pc, #20]	(3b22ec <_ZN8RenderFX8SetAlphaEPKcf+0x5c>)
  3b22d6:	f6cc ed7a 	blx	27edcc <_stack+0x1fedcc>
  3b22da:	2800      	cmp	r0, #0
  3b22dc:	d1f2      	bne.n	3b22c4 <_ZN8RenderFX8SetAlphaEPKcf+0x34>
  3b22de:	e7f0      	b.n	3b22c2 <_ZN8RenderFX8SetAlphaEPKcf+0x32>
  3b22e0:	002c18ec 	.word	0x002c18ec
  3b22e4:	00002648 	.word	0x00002648
  3b22e8:	ff7fffff 	.word	0xff7fffff
  3b22ec:	7f7fffff 	.word	0x7f7fffff
