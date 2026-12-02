/* _ZN8RenderFX10ClearFontsEPN7gameswf14player_contextE
 * RenderFX::ClearFonts(gameswf::player_context*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53106
 * Address: 0x003b27c1  Size: 0x128
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53106
 * Status: analysis listing
 */

003b27c0 <_ZN8RenderFX10ClearFontsEPN7gameswf14player_contextE>:
  3b27c0:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b27c2:	465f      	mov	r7, fp
  3b27c4:	4656      	mov	r6, sl
  3b27c6:	464d      	mov	r5, r9
  3b27c8:	4644      	mov	r4, r8
  3b27ca:	b4f0      	push	{r4, r5, r6, r7}
  3b27cc:	4942      	ldr	r1, [pc, #264]	(3b28d8 <_ZN8RenderFX10ClearFontsEPN7gameswf14player_contextE+0x118>)
  3b27ce:	4a43      	ldr	r2, [pc, #268]	(3b28dc <_ZN8RenderFX10ClearFontsEPN7gameswf14player_contextE+0x11c>)
  3b27d0:	b089      	sub	sp, #36
  3b27d2:	4479      	add	r1, pc
  3b27d4:	588b      	ldr	r3, [r1, r2]
  3b27d6:	9100      	str	r1, [sp, #0]
  3b27d8:	4680      	mov	r8, r0
  3b27da:	681b      	ldr	r3, [r3, #0]
  3b27dc:	9201      	str	r2, [sp, #4]
  3b27de:	9307      	str	r3, [sp, #28]
  3b27e0:	2800      	cmp	r0, #0
  3b27e2:	d100      	bne.n	3b27e6 <_ZN8RenderFX10ClearFontsEPN7gameswf14player_contextE+0x26>
  3b27e4:	e070      	b.n	3b28c8 <_ZN8RenderFX10ClearFontsEPN7gameswf14player_contextE+0x108>
  3b27e6:	4643      	mov	r3, r8
  3b27e8:	68dc      	ldr	r4, [r3, #12]
  3b27ea:	2c00      	cmp	r4, #0
  3b27ec:	d008      	beq.n	3b2800 <_ZN8RenderFX10ClearFontsEPN7gameswf14player_contextE+0x40>
  3b27ee:	1c20      	adds	r0, r4, #0
  3b27f0:	3010      	adds	r0, #16
  3b27f2:	f7ff ff65 	bl	3b26c0 <_ZN7gameswf4hashINS_9tu_stringENS_9smart_ptrINS_11face_entityEEENS_19string_hash_functorIS1_EEE5clearEv>
  3b27f6:	6960      	ldr	r0, [r4, #20]
  3b27f8:	2800      	cmp	r0, #0
  3b27fa:	d001      	beq.n	3b2800 <_ZN8RenderFX10ClearFontsEPN7gameswf14player_contextE+0x40>
  3b27fc:	f7f0 fea8 	bl	3a3550 <_ZN7gameswf13texture_cache5resetEv>
  3b2800:	4641      	mov	r1, r8
  3b2802:	690c      	ldr	r4, [r1, #16]
  3b2804:	2c00      	cmp	r4, #0
  3b2806:	d007      	beq.n	3b2818 <_ZN8RenderFX10ClearFontsEPN7gameswf14player_contextE+0x58>
  3b2808:	1d20      	adds	r0, r4, #4
  3b280a:	f7ff ff99 	bl	3b2740 <_ZN7gameswf4hashINS_10tu_stringiENS_9smart_ptrINS_18bitmap_font_entityEEENS_20stringi_hash_functorIS1_EEE5clearEv>
  3b280e:	68e0      	ldr	r0, [r4, #12]
  3b2810:	2800      	cmp	r0, #0
  3b2812:	d001      	beq.n	3b2818 <_ZN8RenderFX10ClearFontsEPN7gameswf14player_contextE+0x58>
  3b2814:	f7f0 fe9c 	bl	3a3550 <_ZN7gameswf13texture_cache5resetEv>
  3b2818:	4642      	mov	r2, r8
  3b281a:	6993      	ldr	r3, [r2, #24]
  3b281c:	2b00      	cmp	r3, #0
  3b281e:	dd45      	ble.n	3b28ac <_ZN8RenderFX10ClearFontsEPN7gameswf14player_contextE+0xec>
  3b2820:	2300      	movs	r3, #0
  3b2822:	469a      	mov	sl, r3
  3b2824:	9a00      	ldr	r2, [sp, #0]
  3b2826:	4b2e      	ldr	r3, [pc, #184]	(3b28e0 <_ZN8RenderFX10ClearFontsEPN7gameswf14player_contextE+0x120>)
  3b2828:	2194      	movs	r1, #148
  3b282a:	468b      	mov	fp, r1
  3b282c:	18d2      	adds	r2, r2, r3
  3b282e:	af02      	add	r7, sp, #8
  3b2830:	4691      	mov	r9, r2
  3b2832:	4641      	mov	r1, r8
  3b2834:	694b      	ldr	r3, [r1, #20]
  3b2836:	4651      	mov	r1, sl
  3b2838:	008a      	lsls	r2, r1, #2
  3b283a:	58d3      	ldr	r3, [r2, r3]
  3b283c:	465a      	mov	r2, fp
  3b283e:	5898      	ldr	r0, [r3, r2]
  3b2840:	2200      	movs	r2, #0
  3b2842:	6bc3      	ldr	r3, [r0, #60]
  3b2844:	6919      	ldr	r1, [r3, #16]
  3b2846:	2300      	movs	r3, #0
  3b2848:	f7fe fe24 	bl	3b1494 <_ZN8RenderFX14FindCharactersEPN7gameswf9characterEPKci>
  3b284c:	6843      	ldr	r3, [r0, #4]
  3b284e:	1c05      	adds	r5, r0, #0
  3b2850:	2b00      	cmp	r3, #0
  3b2852:	dd25      	ble.n	3b28a0 <_ZN8RenderFX10ClearFontsEPN7gameswf14player_contextE+0xe0>
  3b2854:	2400      	movs	r4, #0
  3b2856:	e003      	b.n	3b2860 <_ZN8RenderFX10ClearFontsEPN7gameswf14player_contextE+0xa0>
  3b2858:	686b      	ldr	r3, [r5, #4]
  3b285a:	3401      	adds	r4, #1
  3b285c:	429c      	cmp	r4, r3
  3b285e:	da1f      	bge.n	3b28a0 <_ZN8RenderFX10ClearFontsEPN7gameswf14player_contextE+0xe0>
  3b2860:	682b      	ldr	r3, [r5, #0]
  3b2862:	00a6      	lsls	r6, r4, #2
  3b2864:	2120      	movs	r1, #32
  3b2866:	5998      	ldr	r0, [r3, r6]
  3b2868:	6803      	ldr	r3, [r0, #0]
  3b286a:	689b      	ldr	r3, [r3, #8]
  3b286c:	4798      	blx	r3
  3b286e:	2800      	cmp	r0, #0
  3b2870:	d0f2      	beq.n	3b2858 <_ZN8RenderFX10ClearFontsEPN7gameswf14player_contextE+0x98>
  3b2872:	682b      	ldr	r3, [r5, #0]
  3b2874:	4649      	mov	r1, r9
  3b2876:	1c38      	adds	r0, r7, #0
  3b2878:	599e      	ldr	r6, [r3, r6]
  3b287a:	f7a2 fa13 	bl	354ca4 <_ZN7gameswf9tu_stringC1EPKc>
  3b287e:	1c30      	adds	r0, r6, #0
  3b2880:	1c39      	adds	r1, r7, #0
  3b2882:	2200      	movs	r2, #0
  3b2884:	f7ee fc2c 	bl	3a10e0 <_ZN7gameswf19edit_text_character14set_text_valueERKNS_9tu_stringEb>
  3b2888:	2300      	movs	r3, #0
  3b288a:	56fb      	ldrsb	r3, [r7, r3]
  3b288c:	3301      	adds	r3, #1
  3b288e:	d1e3      	bne.n	3b2858 <_ZN8RenderFX10ClearFontsEPN7gameswf14player_contextE+0x98>
  3b2890:	68f8      	ldr	r0, [r7, #12]
  3b2892:	68b9      	ldr	r1, [r7, #8]
  3b2894:	f7c4 ffe6 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  3b2898:	686b      	ldr	r3, [r5, #4]
  3b289a:	3401      	adds	r4, #1
  3b289c:	429c      	cmp	r4, r3
  3b289e:	dbdf      	blt.n	3b2860 <_ZN8RenderFX10ClearFontsEPN7gameswf14player_contextE+0xa0>
  3b28a0:	2301      	movs	r3, #1
  3b28a2:	4641      	mov	r1, r8
  3b28a4:	449a      	add	sl, r3
  3b28a6:	698b      	ldr	r3, [r1, #24]
  3b28a8:	459a      	cmp	sl, r3
  3b28aa:	dbc2      	blt.n	3b2832 <_ZN8RenderFX10ClearFontsEPN7gameswf14player_contextE+0x72>
  3b28ac:	9a00      	ldr	r2, [sp, #0]
  3b28ae:	9901      	ldr	r1, [sp, #4]
  3b28b0:	5853      	ldr	r3, [r2, r1]
  3b28b2:	9a07      	ldr	r2, [sp, #28]
  3b28b4:	681b      	ldr	r3, [r3, #0]
  3b28b6:	429a      	cmp	r2, r3
  3b28b8:	d10b      	bne.n	3b28d2 <_ZN8RenderFX10ClearFontsEPN7gameswf14player_contextE+0x112>
  3b28ba:	b009      	add	sp, #36
  3b28bc:	bc3c      	pop	{r2, r3, r4, r5}
  3b28be:	4690      	mov	r8, r2
  3b28c0:	4699      	mov	r9, r3
  3b28c2:	46a2      	mov	sl, r4
  3b28c4:	46ab      	mov	fp, r5
  3b28c6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b28c8:	4b06      	ldr	r3, [pc, #24]	(3b28e4 <_ZN8RenderFX10ClearFontsEPN7gameswf14player_contextE+0x124>)
  3b28ca:	58cb      	ldr	r3, [r1, r3]
  3b28cc:	681b      	ldr	r3, [r3, #0]
  3b28ce:	4698      	mov	r8, r3
  3b28d0:	e789      	b.n	3b27e6 <_ZN8RenderFX10ClearFontsEPN7gameswf14player_contextE+0x26>
  3b28d2:	f6cb efbe 	blx	27e850 <_stack+0x1fe850>
  3b28d6:	46c0      	nop			(mov r8, r8)
  3b28d8:	002c13b2 	.word	0x002c13b2
  3b28dc:	00002ec8 	.word	0x00002ec8
  3b28e0:	fff87614 	.word	0xfff87614
  3b28e4:	000034b0 	.word	0x000034b0
