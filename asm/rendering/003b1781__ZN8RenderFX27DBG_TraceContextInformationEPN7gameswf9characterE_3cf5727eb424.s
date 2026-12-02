/* _ZN8RenderFX27DBG_TraceContextInformationEPN7gameswf9characterE
 * RenderFX::DBG_TraceContextInformation(gameswf::character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46349
 * Address: 0x003b1781  Size: 0x84
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46349
 * Status: analysis listing
 */

003b1780 <_ZN8RenderFX27DBG_TraceContextInformationEPN7gameswf9characterE>:
  3b1780:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  3b1782:	4657      	mov	r7, sl
  3b1784:	4646      	mov	r6, r8
  3b1786:	b4c0      	push	{r6, r7}
  3b1788:	2300      	movs	r3, #0
  3b178a:	2200      	movs	r2, #0
  3b178c:	f7ff fe82 	bl	3b1494 <_ZN8RenderFX14FindCharactersEPN7gameswf9characterEPKci>
  3b1790:	4e19      	ldr	r6, [pc, #100]	(3b17f8 <_ZN8RenderFX27DBG_TraceContextInformationEPN7gameswf9characterE+0x78>)
  3b1792:	6843      	ldr	r3, [r0, #4]
  3b1794:	1c05      	adds	r5, r0, #0
  3b1796:	447e      	add	r6, pc
  3b1798:	2b00      	cmp	r3, #0
  3b179a:	dd26      	ble.n	3b17ea <_ZN8RenderFX27DBG_TraceContextInformationEPN7gameswf9characterE+0x6a>
  3b179c:	4b17      	ldr	r3, [pc, #92]	(3b17fc <_ZN8RenderFX27DBG_TraceContextInformationEPN7gameswf9characterE+0x7c>)
  3b179e:	2400      	movs	r4, #0
  3b17a0:	2744      	movs	r7, #68
  3b17a2:	199b      	adds	r3, r3, r6
  3b17a4:	4698      	mov	r8, r3
  3b17a6:	4b16      	ldr	r3, [pc, #88]	(3b1800 <_ZN8RenderFX27DBG_TraceContextInformationEPN7gameswf9characterE+0x80>)
  3b17a8:	18f6      	adds	r6, r6, r3
  3b17aa:	46b2      	mov	sl, r6
  3b17ac:	e003      	b.n	3b17b6 <_ZN8RenderFX27DBG_TraceContextInformationEPN7gameswf9characterE+0x36>
  3b17ae:	686b      	ldr	r3, [r5, #4]
  3b17b0:	3401      	adds	r4, #1
  3b17b2:	429c      	cmp	r4, r3
  3b17b4:	da19      	bge.n	3b17ea <_ZN8RenderFX27DBG_TraceContextInformationEPN7gameswf9characterE+0x6a>
  3b17b6:	682b      	ldr	r3, [r5, #0]
  3b17b8:	00a6      	lsls	r6, r4, #2
  3b17ba:	599b      	ldr	r3, [r3, r6]
  3b17bc:	57da      	ldrsb	r2, [r3, r7]
  3b17be:	1c19      	adds	r1, r3, #0
  3b17c0:	3145      	adds	r1, #69
  3b17c2:	3201      	adds	r2, #1
  3b17c4:	d015      	beq.n	3b17f2 <_ZN8RenderFX27DBG_TraceContextInformationEPN7gameswf9characterE+0x72>
  3b17c6:	4640      	mov	r0, r8
  3b17c8:	f6cc ee7a 	blx	27e4c0 <_stack+0x1fe4c0>
  3b17cc:	682b      	ldr	r3, [r5, #0]
  3b17ce:	2102      	movs	r1, #2
  3b17d0:	5998      	ldr	r0, [r3, r6]
  3b17d2:	6803      	ldr	r3, [r0, #0]
  3b17d4:	689b      	ldr	r3, [r3, #8]
  3b17d6:	4798      	blx	r3
  3b17d8:	2800      	cmp	r0, #0
  3b17da:	d0e8      	beq.n	3b17ae <_ZN8RenderFX27DBG_TraceContextInformationEPN7gameswf9characterE+0x2e>
  3b17dc:	4650      	mov	r0, sl
  3b17de:	f6cc ef42 	blx	27e664 <_stack+0x1fe664>
  3b17e2:	686b      	ldr	r3, [r5, #4]
  3b17e4:	3401      	adds	r4, #1
  3b17e6:	429c      	cmp	r4, r3
  3b17e8:	dbe5      	blt.n	3b17b6 <_ZN8RenderFX27DBG_TraceContextInformationEPN7gameswf9characterE+0x36>
  3b17ea:	bc0c      	pop	{r2, r3}
  3b17ec:	4690      	mov	r8, r2
  3b17ee:	469a      	mov	sl, r3
  3b17f0:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  3b17f2:	6d19      	ldr	r1, [r3, #80]
  3b17f4:	e7e7      	b.n	3b17c6 <_ZN8RenderFX27DBG_TraceContextInformationEPN7gameswf9characterE+0x46>
  3b17f6:	46c0      	nop			(mov r8, r8)
  3b17f8:	002c23ee 	.word	0x002c23ee
  3b17fc:	fff54510 	.word	0xfff54510
  3b1800:	fff54528 	.word	0xfff54528
