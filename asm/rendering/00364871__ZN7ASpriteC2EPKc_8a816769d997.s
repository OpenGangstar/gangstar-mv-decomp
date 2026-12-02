/* _ZN7ASpriteC2EPKc
 * ASprite::ASprite(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56317
 * Address: 0x00364871  Size: 0x2b8
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56317
 * Status: analysis listing
 */

00364870 <_ZN7ASpriteC2EPKc>:
  364870:	b5f0      	push	{r4, r5, r6, r7, lr}
  364872:	465f      	mov	r7, fp
  364874:	4656      	mov	r6, sl
  364876:	464d      	mov	r5, r9
  364878:	4644      	mov	r4, r8
  36487a:	b4f0      	push	{r4, r5, r6, r7}
  36487c:	4fa2      	ldr	r7, [pc, #648]	(364b08 <_ZN7ASpriteC2EPKc+0x298>)
  36487e:	1c0d      	adds	r5, r1, #0
  364880:	49a2      	ldr	r1, [pc, #648]	(364b0c <_ZN7ASpriteC2EPKc+0x29c>)
  364882:	447f      	add	r7, pc
  364884:	b0df      	sub	sp, #380
  364886:	587b      	ldr	r3, [r7, r1]
  364888:	2400      	movs	r4, #0
  36488a:	2220      	movs	r2, #32
  36488c:	681b      	ldr	r3, [r3, #0]
  36488e:	4689      	mov	r9, r1
  364890:	499f      	ldr	r1, [pc, #636]	(364b10 <_ZN7ASpriteC2EPKc+0x2a0>)
  364892:	935d      	str	r3, [sp, #372]
  364894:	4b9f      	ldr	r3, [pc, #636]	(364b14 <_ZN7ASpriteC2EPKc+0x2a4>)
  364896:	5484      	strb	r4, [r0, r2]
  364898:	2221      	movs	r2, #33
  36489a:	58fb      	ldr	r3, [r7, r3]
  36489c:	1c06      	adds	r6, r0, #0
  36489e:	6044      	str	r4, [r0, #4]
  3648a0:	3308      	adds	r3, #8
  3648a2:	6003      	str	r3, [r0, #0]
  3648a4:	2301      	movs	r3, #1
  3648a6:	7203      	strb	r3, [r0, #8]
  3648a8:	5483      	strb	r3, [r0, r2]
  3648aa:	425b      	negs	r3, r3
  3648ac:	60c4      	str	r4, [r0, #12]
  3648ae:	6244      	str	r4, [r0, #36]
  3648b0:	6284      	str	r4, [r0, #40]
  3648b2:	62c3      	str	r3, [r0, #44]
  3648b4:	6303      	str	r3, [r0, #48]
  3648b6:	1879      	adds	r1, r7, r1
  3648b8:	1c28      	adds	r0, r5, #0
  3648ba:	f71a eba8 	blx	27f00c <_stack+0x1ff00c>
  3648be:	2800      	cmp	r0, #0
  3648c0:	d014      	beq.n	3648ec <_ZN7ASpriteC2EPKc+0x7c>
  3648c2:	1b40      	subs	r0, r0, r5
  3648c4:	4682      	mov	sl, r0
  3648c6:	aa09      	add	r2, sp, #36
  3648c8:	4690      	mov	r8, r2
  3648ca:	1c29      	adds	r1, r5, #0
  3648cc:	1c10      	adds	r0, r2, #0
  3648ce:	4652      	mov	r2, sl
  3648d0:	f719 edcc 	blx	27e46c <_stack+0x1fe46c>
  3648d4:	4643      	mov	r3, r8
  3648d6:	4453      	add	r3, sl
  3648d8:	701c      	strb	r4, [r3, #0]
  3648da:	4640      	mov	r0, r8
  3648dc:	f719 edd8 	blx	27e490 <_stack+0x1fe490>
  3648e0:	498d      	ldr	r1, [pc, #564]	(364b18 <_ZN7ASpriteC2EPKc+0x2a8>)
  3648e2:	4440      	add	r0, r8
  3648e4:	220c      	movs	r2, #12
  3648e6:	1879      	adds	r1, r7, r1
  3648e8:	f71a e9e0 	blx	27ecac <_stack+0x1fecac>
  3648ec:	f71d fd8c 	bl	282408 <_ZN11Application11GetInstanceEv>
  3648f0:	498a      	ldr	r1, [pc, #552]	(364b1c <_ZN7ASpriteC2EPKc+0x2ac>)
  3648f2:	1c02      	adds	r2, r0, #0
  3648f4:	4680      	mov	r8, r0
  3648f6:	468a      	mov	sl, r1
  3648f8:	4452      	add	r2, sl
  3648fa:	6813      	ldr	r3, [r2, #0]
  3648fc:	1c29      	adds	r1, r5, #0
  3648fe:	6b58      	ldr	r0, [r3, #52]
  364900:	6803      	ldr	r3, [r0, #0]
  364902:	68db      	ldr	r3, [r3, #12]
  364904:	4798      	blx	r3
  364906:	6803      	ldr	r3, [r0, #0]
  364908:	1c04      	adds	r4, r0, #0
  36490a:	6a1b      	ldr	r3, [r3, #32]
  36490c:	4798      	blx	r3
  36490e:	2800      	cmp	r0, #0
  364910:	d100      	bne.n	364914 <_ZN7ASpriteC2EPKc+0xa4>
  364912:	e080      	b.n	364a16 <_ZN7ASpriteC2EPKc+0x1a6>
  364914:	2c00      	cmp	r4, #0
  364916:	d06f      	beq.n	3649f8 <_ZN7ASpriteC2EPKc+0x188>
  364918:	6823      	ldr	r3, [r4, #0]
  36491a:	1c20      	adds	r0, r4, #0
  36491c:	6a1b      	ldr	r3, [r3, #32]
  36491e:	4798      	blx	r3
  364920:	497f      	ldr	r1, [pc, #508]	(364b20 <_ZN7ASpriteC2EPKc+0x2b0>)
  364922:	2289      	movs	r2, #137
  364924:	0052      	lsls	r2, r2, #1
  364926:	1879      	adds	r1, r7, r1
  364928:	2302      	movs	r3, #2
  36492a:	f71c fdf9 	bl	281520 <_Z11CustomAllocjPKcii>
  36492e:	6823      	ldr	r3, [r4, #0]
  364930:	4682      	mov	sl, r0
  364932:	1c20      	adds	r0, r4, #0
  364934:	68da      	ldr	r2, [r3, #12]
  364936:	6a1b      	ldr	r3, [r3, #32]
  364938:	4693      	mov	fp, r2
  36493a:	4798      	blx	r3
  36493c:	4651      	mov	r1, sl
  36493e:	1c02      	adds	r2, r0, #0
  364940:	1c20      	adds	r0, r4, #0
  364942:	47d8      	blx	fp
  364944:	1c20      	adds	r0, r4, #0
  364946:	f71d fbd1 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  36494a:	1c30      	adds	r0, r6, #0
  36494c:	4651      	mov	r1, sl
  36494e:	f7ff f883 	bl	363a58 <_ZN7ASprite7_setPtrEPh>
  364952:	68f3      	ldr	r3, [r6, #12]
  364954:	2b00      	cmp	r3, #0
  364956:	d010      	beq.n	36497a <_ZN7ASpriteC2EPKc+0x10a>
  364958:	4b70      	ldr	r3, [pc, #448]	(364b1c <_ZN7ASpriteC2EPKc+0x2ac>)
  36495a:	4641      	mov	r1, r8
  36495c:	58cb      	ldr	r3, [r1, r3]
  36495e:	1c31      	adds	r1, r6, #0
  364960:	310c      	adds	r1, #12
  364962:	691a      	ldr	r2, [r3, #16]
  364964:	23e0      	movs	r3, #224
  364966:	58d0      	ldr	r0, [r2, r3]
  364968:	f756 f9c0 	bl	2bacec <_ZN6glitch5video15CTextureManager13removeTextureERN5boost13intrusive_ptrINS0_8ITextureEEE>
  36496c:	68f0      	ldr	r0, [r6, #12]
  36496e:	2300      	movs	r3, #0
  364970:	60f3      	str	r3, [r6, #12]
  364972:	2800      	cmp	r0, #0
  364974:	d001      	beq.n	36497a <_ZN7ASpriteC2EPKc+0x10a>
  364976:	f71d fbb9 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  36497a:	496a      	ldr	r1, [pc, #424]	(364b24 <_ZN7ASpriteC2EPKc+0x2b4>)
  36497c:	1c68      	adds	r0, r5, #1
  36497e:	ac49      	add	r4, sp, #292
  364980:	1879      	adds	r1, r7, r1
  364982:	f71a e97c 	blx	27ec7c <_stack+0x1fec7c>
  364986:	1c01      	adds	r1, r0, #0
  364988:	3001      	adds	r0, #1
  36498a:	d406      	bmi.n	36499a <_ZN7ASpriteC2EPKc+0x12a>
  36498c:	3102      	adds	r1, #2
  36498e:	2300      	movs	r3, #0
  364990:	5cea      	ldrb	r2, [r5, r3]
  364992:	54e2      	strb	r2, [r4, r3]
  364994:	3301      	adds	r3, #1
  364996:	428b      	cmp	r3, r1
  364998:	d1fa      	bne.n	364990 <_ZN7ASpriteC2EPKc+0x120>
  36499a:	1c45      	adds	r5, r0, #1
  36499c:	2362      	movs	r3, #98
  36499e:	5563      	strb	r3, [r4, r5]
  3649a0:	1c82      	adds	r2, r0, #2
  3649a2:	236d      	movs	r3, #109
  3649a4:	54a3      	strb	r3, [r4, r2]
  3649a6:	1cc3      	adds	r3, r0, #3
  3649a8:	469b      	mov	fp, r3
  3649aa:	4659      	mov	r1, fp
  3649ac:	2370      	movs	r3, #112
  3649ae:	5463      	strb	r3, [r4, r1]
  3649b0:	3004      	adds	r0, #4
  3649b2:	2300      	movs	r3, #0
  3649b4:	5423      	strb	r3, [r4, r0]
  3649b6:	4b59      	ldr	r3, [pc, #356]	(364b1c <_ZN7ASpriteC2EPKc+0x2ac>)
  3649b8:	9001      	str	r0, [sp, #4]
  3649ba:	4692      	mov	sl, r2
  3649bc:	4642      	mov	r2, r8
  3649be:	58d3      	ldr	r3, [r2, r3]
  3649c0:	a808      	add	r0, sp, #32
  3649c2:	691a      	ldr	r2, [r3, #16]
  3649c4:	23e0      	movs	r3, #224
  3649c6:	58d1      	ldr	r1, [r2, r3]
  3649c8:	2300      	movs	r3, #0
  3649ca:	1c22      	adds	r2, r4, #0
  3649cc:	f0e4 f906 	bl	448bdc <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  3649d0:	9b08      	ldr	r3, [sp, #32]
  3649d2:	2b00      	cmp	r3, #0
  3649d4:	d002      	beq.n	3649dc <_ZN7ASpriteC2EPKc+0x16c>
  3649d6:	685a      	ldr	r2, [r3, #4]
  3649d8:	3201      	adds	r2, #1
  3649da:	605a      	str	r2, [r3, #4]
  3649dc:	68f0      	ldr	r0, [r6, #12]
  3649de:	60f3      	str	r3, [r6, #12]
  3649e0:	2800      	cmp	r0, #0
  3649e2:	d001      	beq.n	3649e8 <_ZN7ASpriteC2EPKc+0x178>
  3649e4:	f71d fb82 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  3649e8:	9808      	ldr	r0, [sp, #32]
  3649ea:	2800      	cmp	r0, #0
  3649ec:	d001      	beq.n	3649f2 <_ZN7ASpriteC2EPKc+0x182>
  3649ee:	f71d fb7d 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  3649f2:	68f3      	ldr	r3, [r6, #12]
  3649f4:	2b00      	cmp	r3, #0
  3649f6:	d019      	beq.n	364a2c <_ZN7ASpriteC2EPKc+0x1bc>
  3649f8:	464a      	mov	r2, r9
  3649fa:	58bb      	ldr	r3, [r7, r2]
  3649fc:	9a5d      	ldr	r2, [sp, #372]
  3649fe:	1c30      	adds	r0, r6, #0
  364a00:	681b      	ldr	r3, [r3, #0]
  364a02:	429a      	cmp	r2, r3
  364a04:	d000      	beq.n	364a08 <_ZN7ASpriteC2EPKc+0x198>
  364a06:	e07d      	b.n	364b04 <_ZN7ASpriteC2EPKc+0x294>
  364a08:	b05f      	add	sp, #380
  364a0a:	bc3c      	pop	{r2, r3, r4, r5}
  364a0c:	4690      	mov	r8, r2
  364a0e:	4699      	mov	r9, r3
  364a10:	46a2      	mov	sl, r4
  364a12:	46ab      	mov	fp, r5
  364a14:	bdf0      	pop	{r4, r5, r6, r7, pc}
  364a16:	f71d fcf7 	bl	282408 <_ZN11Application11GetInstanceEv>
  364a1a:	4651      	mov	r1, sl
  364a1c:	5843      	ldr	r3, [r0, r1]
  364a1e:	a909      	add	r1, sp, #36
  364a20:	6b58      	ldr	r0, [r3, #52]
  364a22:	6803      	ldr	r3, [r0, #0]
  364a24:	68db      	ldr	r3, [r3, #12]
  364a26:	4798      	blx	r3
  364a28:	1c04      	adds	r4, r0, #0
  364a2a:	e773      	b.n	364914 <_ZN7ASpriteC2EPKc+0xa4>
  364a2c:	2270      	movs	r2, #112
  364a2e:	5562      	strb	r2, [r4, r5]
  364a30:	4651      	mov	r1, sl
  364a32:	226e      	movs	r2, #110
  364a34:	5462      	strb	r2, [r4, r1]
  364a36:	2267      	movs	r2, #103
  364a38:	4659      	mov	r1, fp
  364a3a:	5462      	strb	r2, [r4, r1]
  364a3c:	9a01      	ldr	r2, [sp, #4]
  364a3e:	4669      	mov	r1, sp
  364a40:	311c      	adds	r1, #28
  364a42:	54a3      	strb	r3, [r4, r2]
  364a44:	1c33      	adds	r3, r6, #0
  364a46:	330c      	adds	r3, #12
  364a48:	9303      	str	r3, [sp, #12]
  364a4a:	4b34      	ldr	r3, [pc, #208]	(364b1c <_ZN7ASpriteC2EPKc+0x2ac>)
  364a4c:	9102      	str	r1, [sp, #8]
  364a4e:	4642      	mov	r2, r8
  364a50:	58d3      	ldr	r3, [r2, r3]
  364a52:	9802      	ldr	r0, [sp, #8]
  364a54:	691a      	ldr	r2, [r3, #16]
  364a56:	23e0      	movs	r3, #224
  364a58:	58d1      	ldr	r1, [r2, r3]
  364a5a:	1c22      	adds	r2, r4, #0
  364a5c:	2300      	movs	r3, #0
  364a5e:	f0e4 f8bd 	bl	448bdc <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  364a62:	9803      	ldr	r0, [sp, #12]
  364a64:	9902      	ldr	r1, [sp, #8]
  364a66:	f7ff f9dd 	bl	363e24 <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEaSERKS4_>
  364a6a:	9807      	ldr	r0, [sp, #28]
  364a6c:	2800      	cmp	r0, #0
  364a6e:	d001      	beq.n	364a74 <_ZN7ASpriteC2EPKc+0x204>
  364a70:	f71d fb3c 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  364a74:	68f3      	ldr	r3, [r6, #12]
  364a76:	2b00      	cmp	r3, #0
  364a78:	d1be      	bne.n	3649f8 <_ZN7ASpriteC2EPKc+0x188>
  364a7a:	2274      	movs	r2, #116
  364a7c:	5562      	strb	r2, [r4, r5]
  364a7e:	4651      	mov	r1, sl
  364a80:	2267      	movs	r2, #103
  364a82:	5462      	strb	r2, [r4, r1]
  364a84:	2261      	movs	r2, #97
  364a86:	4659      	mov	r1, fp
  364a88:	5462      	strb	r2, [r4, r1]
  364a8a:	9a01      	ldr	r2, [sp, #4]
  364a8c:	4641      	mov	r1, r8
  364a8e:	54a3      	strb	r3, [r4, r2]
  364a90:	466b      	mov	r3, sp
  364a92:	3318      	adds	r3, #24
  364a94:	9302      	str	r3, [sp, #8]
  364a96:	4b21      	ldr	r3, [pc, #132]	(364b1c <_ZN7ASpriteC2EPKc+0x2ac>)
  364a98:	9802      	ldr	r0, [sp, #8]
  364a9a:	58cb      	ldr	r3, [r1, r3]
  364a9c:	691a      	ldr	r2, [r3, #16]
  364a9e:	23e0      	movs	r3, #224
  364aa0:	58d1      	ldr	r1, [r2, r3]
  364aa2:	1c22      	adds	r2, r4, #0
  364aa4:	2300      	movs	r3, #0
  364aa6:	f0e4 f899 	bl	448bdc <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  364aaa:	9803      	ldr	r0, [sp, #12]
  364aac:	9902      	ldr	r1, [sp, #8]
  364aae:	f7ff f9b9 	bl	363e24 <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEaSERKS4_>
  364ab2:	9806      	ldr	r0, [sp, #24]
  364ab4:	2800      	cmp	r0, #0
  364ab6:	d001      	beq.n	364abc <_ZN7ASpriteC2EPKc+0x24c>
  364ab8:	f71d fb18 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  364abc:	68f3      	ldr	r3, [r6, #12]
  364abe:	2b00      	cmp	r3, #0
  364ac0:	d19a      	bne.n	3649f8 <_ZN7ASpriteC2EPKc+0x188>
  364ac2:	2270      	movs	r2, #112
  364ac4:	5562      	strb	r2, [r4, r5]
  364ac6:	4651      	mov	r1, sl
  364ac8:	2273      	movs	r2, #115
  364aca:	5462      	strb	r2, [r4, r1]
  364acc:	2264      	movs	r2, #100
  364ace:	4659      	mov	r1, fp
  364ad0:	5462      	strb	r2, [r4, r1]
  364ad2:	9a01      	ldr	r2, [sp, #4]
  364ad4:	4641      	mov	r1, r8
  364ad6:	ad05      	add	r5, sp, #20
  364ad8:	54a3      	strb	r3, [r4, r2]
  364ada:	4b10      	ldr	r3, [pc, #64]	(364b1c <_ZN7ASpriteC2EPKc+0x2ac>)
  364adc:	1c28      	adds	r0, r5, #0
  364ade:	58cb      	ldr	r3, [r1, r3]
  364ae0:	691a      	ldr	r2, [r3, #16]
  364ae2:	23e0      	movs	r3, #224
  364ae4:	58d1      	ldr	r1, [r2, r3]
  364ae6:	1c22      	adds	r2, r4, #0
  364ae8:	2300      	movs	r3, #0
  364aea:	f0e4 f877 	bl	448bdc <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  364aee:	9803      	ldr	r0, [sp, #12]
  364af0:	1c29      	adds	r1, r5, #0
  364af2:	f7ff f997 	bl	363e24 <_ZN5boost13intrusive_ptrIN6glitch5video8ITextureEEaSERKS4_>
  364af6:	9805      	ldr	r0, [sp, #20]
  364af8:	2800      	cmp	r0, #0
  364afa:	d100      	bne.n	364afe <_ZN7ASpriteC2EPKc+0x28e>
  364afc:	e77c      	b.n	3649f8 <_ZN7ASpriteC2EPKc+0x188>
  364afe:	f71d faf5 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  364b02:	e779      	b.n	3649f8 <_ZN7ASpriteC2EPKc+0x188>
  364b04:	f719 eea4 	blx	27e850 <_stack+0x1fe850>
  364b08:	0030f302 	.word	0x0030f302
  364b0c:	00002ec8 	.word	0x00002ec8
  364b10:	fff48f10 	.word	0xfff48f10
  364b14:	00000b08 	.word	0x00000b08
  364b18:	fff51104 	.word	0xfff51104
  364b1c:	000179bc 	.word	0x000179bc
  364b20:	fff510c8 	.word	0xfff510c8
  364b24:	fff5453c 	.word	0xfff5453c
