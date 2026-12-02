/* _ZN7ASprite14CreateRendererEN5boost13intrusive_ptrIN6glitch5video8ITextureEEE
 * ASprite::CreateRenderer(boost::intrusive_ptr<glitch::video::ITexture>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65217
 * Address: 0x003651a1  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65217
 * Status: analysis listing
 */

003651a0 <_ZN7ASprite14CreateRendererEN5boost13intrusive_ptrIN6glitch5video8ITextureEEE>:
  3651a0:	b530      	push	{r4, r5, lr}
  3651a2:	4c0f      	ldr	r4, [pc, #60]	(3651e0 <_ZN7ASprite14CreateRendererEN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x40>)
  3651a4:	6803      	ldr	r3, [r0, #0]
  3651a6:	b083      	sub	sp, #12
  3651a8:	447c      	add	r4, pc
  3651aa:	9301      	str	r3, [sp, #4]
  3651ac:	2b00      	cmp	r3, #0
  3651ae:	d002      	beq.n	3651b6 <_ZN7ASprite14CreateRendererEN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x16>
  3651b0:	685a      	ldr	r2, [r3, #4]
  3651b2:	3201      	adds	r2, #1
  3651b4:	605a      	str	r2, [r3, #4]
  3651b6:	490b      	ldr	r1, [pc, #44]	(3651e4 <_ZN7ASprite14CreateRendererEN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x44>)
  3651b8:	2301      	movs	r3, #1
  3651ba:	221b      	movs	r2, #27
  3651bc:	1861      	adds	r1, r4, r1
  3651be:	201c      	movs	r0, #28
  3651c0:	f71c f9ae 	bl	281520 <_Z11CustomAllocjPKcii>
  3651c4:	a901      	add	r1, sp, #4
  3651c6:	1c05      	adds	r5, r0, #0
  3651c8:	f7ff fec8 	bl	364f5c <_ZN7ASprite8RendererC1EN5boost13intrusive_ptrIN6glitch5video8ITextureEEE>
  3651cc:	4b06      	ldr	r3, [pc, #24]	(3651e8 <_ZN7ASprite14CreateRendererEN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x48>)
  3651ce:	9801      	ldr	r0, [sp, #4]
  3651d0:	58e3      	ldr	r3, [r4, r3]
  3651d2:	601d      	str	r5, [r3, #0]
  3651d4:	2800      	cmp	r0, #0
  3651d6:	d001      	beq.n	3651dc <_ZN7ASprite14CreateRendererEN5boost13intrusive_ptrIN6glitch5video8ITextureEEE+0x3c>
  3651d8:	f71c ff88 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  3651dc:	b003      	add	sp, #12
  3651de:	bd30      	pop	{r4, r5, pc}
  3651e0:	0030e9dc 	.word	0x0030e9dc
  3651e4:	fff510c8 	.word	0xfff510c8
  3651e8:	0000267c 	.word	0x0000267c
