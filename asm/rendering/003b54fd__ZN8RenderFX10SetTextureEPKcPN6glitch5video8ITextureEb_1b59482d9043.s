/* _ZN8RenderFX10SetTextureEPKcPN6glitch5video8ITextureEb
 * RenderFX::SetTexture(char const*, glitch::video::ITexture*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58728
 * Address: 0x003b54fd  Size: 0xda
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58728
 * Status: analysis listing
 */

003b54fc <_ZN8RenderFX10SetTextureEPKcPN6glitch5video8ITextureEb>:
  3b54fc:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b54fe:	4647      	mov	r7, r8
  3b5500:	b480      	push	{r7}
  3b5502:	b08a      	sub	sp, #40
  3b5504:	1c16      	adds	r6, r2, #0
  3b5506:	1c1d      	adds	r5, r3, #0
  3b5508:	f7fc f9b2 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  3b550c:	1e04      	subs	r4, r0, #0
  3b550e:	d01c      	beq.n	3b554a <_ZN8RenderFX10SetTextureEPKcPN6glitch5video8ITextureEb+0x4e>
  3b5510:	1c30      	adds	r0, r6, #0
  3b5512:	f7d7 f9a1 	bl	38c858 <_ZN7gameswf6render26create_bitmap_info_textureEPN6glitch5video8ITextureE>
  3b5516:	1c07      	adds	r7, r0, #0
  3b5518:	2d00      	cmp	r5, #0
  3b551a:	d11a      	bne.n	3b5552 <_ZN8RenderFX10SetTextureEPKcPN6glitch5video8ITextureEb+0x56>
  3b551c:	6b26      	ldr	r6, [r4, #48]
  3b551e:	2e00      	cmp	r6, #0
  3b5520:	d003      	beq.n	3b552a <_ZN8RenderFX10SetTextureEPKcPN6glitch5video8ITextureEb+0x2e>
  3b5522:	6ae0      	ldr	r0, [r4, #44]
  3b5524:	7903      	ldrb	r3, [r0, #4]
  3b5526:	2b00      	cmp	r3, #0
  3b5528:	d048      	beq.n	3b55bc <_ZN8RenderFX10SetTextureEPKcPN6glitch5video8ITextureEb+0xc0>
  3b552a:	2100      	movs	r1, #0
  3b552c:	2034      	movs	r0, #52
  3b552e:	f7c2 f9cf 	bl	3778d0 <_ZnwjN3swf7MemHintE>
  3b5532:	1c31      	adds	r1, r6, #0
  3b5534:	1c3a      	adds	r2, r7, #0
  3b5536:	2300      	movs	r3, #0
  3b5538:	1c05      	adds	r5, r0, #0
  3b553a:	f7ff fe35 	bl	3b51a8 <_ZN7gameswf16bitmap_characterC1EPNS_6playerEPNS_11bitmap_infoEPNS_4rectE>
  3b553e:	6822      	ldr	r2, [r4, #0]
  3b5540:	23ac      	movs	r3, #172
  3b5542:	1c20      	adds	r0, r4, #0
  3b5544:	58d3      	ldr	r3, [r2, r3]
  3b5546:	1c29      	adds	r1, r5, #0
  3b5548:	4798      	blx	r3
  3b554a:	b00a      	add	sp, #40
  3b554c:	bc04      	pop	{r2}
  3b554e:	4690      	mov	r8, r2
  3b5550:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b5552:	6822      	ldr	r2, [r4, #0]
  3b5554:	2396      	movs	r3, #150
  3b5556:	ae06      	add	r6, sp, #24
  3b5558:	005b      	lsls	r3, r3, #1
  3b555a:	58d3      	ldr	r3, [r2, r3]
  3b555c:	1c20      	adds	r0, r4, #0
  3b555e:	1c31      	adds	r1, r6, #0
  3b5560:	4798      	blx	r3
  3b5562:	2300      	movs	r3, #0
  3b5564:	9301      	str	r3, [sp, #4]
  3b5566:	9302      	str	r3, [sp, #8]
  3b5568:	9303      	str	r3, [sp, #12]
  3b556a:	9305      	str	r3, [sp, #20]
  3b556c:	23fe      	movs	r3, #254
  3b556e:	059b      	lsls	r3, r3, #22
  3b5570:	466d      	mov	r5, sp
  3b5572:	9300      	str	r3, [sp, #0]
  3b5574:	612b      	str	r3, [r5, #16]
  3b5576:	6de1      	ldr	r1, [r4, #92]
  3b5578:	4668      	mov	r0, sp
  3b557a:	f7ef f8e9 	bl	3a4750 <_ZN7gameswf6matrix11set_inverseERKS0_>
  3b557e:	4668      	mov	r0, sp
  3b5580:	1c31      	adds	r1, r6, #0
  3b5582:	f7ee fb63 	bl	3a3c4c <_ZNK7gameswf6matrix9transformEPNS_4rectE>
  3b5586:	6b23      	ldr	r3, [r4, #48]
  3b5588:	4698      	mov	r8, r3
  3b558a:	2b00      	cmp	r3, #0
  3b558c:	d00b      	beq.n	3b55a6 <_ZN8RenderFX10SetTextureEPKcPN6glitch5video8ITextureEb+0xaa>
  3b558e:	6ae3      	ldr	r3, [r4, #44]
  3b5590:	791d      	ldrb	r5, [r3, #4]
  3b5592:	2d00      	cmp	r5, #0
  3b5594:	d107      	bne.n	3b55a6 <_ZN8RenderFX10SetTextureEPKcPN6glitch5video8ITextureEb+0xaa>
  3b5596:	1c20      	adds	r0, r4, #0
  3b5598:	302c      	adds	r0, #44
  3b559a:	2100      	movs	r1, #0
  3b559c:	f7c2 faa2 	bl	377ae4 <_ZN7gameswf15smart_ptr_proxyaSEPNS_10weak_proxyE>
  3b55a0:	2300      	movs	r3, #0
  3b55a2:	6325      	str	r5, [r4, #48]
  3b55a4:	4698      	mov	r8, r3
  3b55a6:	2100      	movs	r1, #0
  3b55a8:	2034      	movs	r0, #52
  3b55aa:	f7c2 f991 	bl	3778d0 <_ZnwjN3swf7MemHintE>
  3b55ae:	4641      	mov	r1, r8
  3b55b0:	1c3a      	adds	r2, r7, #0
  3b55b2:	1c33      	adds	r3, r6, #0
  3b55b4:	1c05      	adds	r5, r0, #0
  3b55b6:	f7ff fdf7 	bl	3b51a8 <_ZN7gameswf16bitmap_characterC1EPNS_6playerEPNS_11bitmap_infoEPNS_4rectE>
  3b55ba:	e7c0      	b.n	3b553e <_ZN8RenderFX10SetTextureEPKcPN6glitch5video8ITextureEb+0x42>
  3b55bc:	6803      	ldr	r3, [r0, #0]
  3b55be:	3b01      	subs	r3, #1
  3b55c0:	6003      	str	r3, [r0, #0]
  3b55c2:	2b00      	cmp	r3, #0
  3b55c4:	d102      	bne.n	3b55cc <_ZN8RenderFX10SetTextureEPKcPN6glitch5video8ITextureEb+0xd0>
  3b55c6:	2100      	movs	r1, #0
  3b55c8:	f7c2 f94c 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  3b55cc:	2300      	movs	r3, #0
  3b55ce:	62e3      	str	r3, [r4, #44]
  3b55d0:	6323      	str	r3, [r4, #48]
  3b55d2:	2600      	movs	r6, #0
  3b55d4:	e7a9      	b.n	3b552a <_ZN8RenderFX10SetTextureEPKcPN6glitch5video8ITextureEb+0x2e>
