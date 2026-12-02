/* _ZN11ASpriteData4SwapEv
 * ASpriteData::Swap()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49536
 * Address: 0x003659a9  Size: 0x42a
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASpriteData
 * Source file candidate: ASpriteData.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49536
 * Status: analysis listing
 */

003659a8 <_ZN11ASpriteData4SwapEv>:
  3659a8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3659aa:	4647      	mov	r7, r8
  3659ac:	b480      	push	{r7}
  3659ae:	6802      	ldr	r2, [r0, #0]
  3659b0:	4b04      	ldr	r3, [pc, #16]	(3659c4 <_ZN11ASpriteData4SwapEv+0x1c>)
  3659b2:	b082      	sub	sp, #8
  3659b4:	1c04      	adds	r4, r0, #0
  3659b6:	429a      	cmp	r2, r3
  3659b8:	dc06      	bgt.n	3659c8 <_ZN11ASpriteData4SwapEv+0x20>
  3659ba:	b002      	add	sp, #8
  3659bc:	bc04      	pop	{r2}
  3659be:	4690      	mov	r8, r2
  3659c0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3659c2:	46c0      	nop			(mov r8, r8)
  3659c4:	0000fffe 	.word	0x0000fffe
  3659c8:	2301      	movs	r3, #1
  3659ca:	9301      	str	r3, [sp, #4]
  3659cc:	ad01      	add	r5, sp, #4
  3659ce:	782b      	ldrb	r3, [r5, #0]
  3659d0:	2b00      	cmp	r3, #0
  3659d2:	d10f      	bne.n	3659f4 <_ZN11ASpriteData4SwapEv+0x4c>
  3659d4:	1c03      	adds	r3, r0, #0
  3659d6:	1cc2      	adds	r2, r0, #3
  3659d8:	7810      	ldrb	r0, [r2, #0]
  3659da:	7819      	ldrb	r1, [r3, #0]
  3659dc:	4041      	eors	r1, r0
  3659de:	7019      	strb	r1, [r3, #0]
  3659e0:	7810      	ldrb	r0, [r2, #0]
  3659e2:	4041      	eors	r1, r0
  3659e4:	7011      	strb	r1, [r2, #0]
  3659e6:	7818      	ldrb	r0, [r3, #0]
  3659e8:	3a01      	subs	r2, #1
  3659ea:	4041      	eors	r1, r0
  3659ec:	7019      	strb	r1, [r3, #0]
  3659ee:	3301      	adds	r3, #1
  3659f0:	4293      	cmp	r3, r2
  3659f2:	d3f1      	bcc.n	3659d8 <_ZN11ASpriteData4SwapEv+0x30>
  3659f4:	2301      	movs	r3, #1
  3659f6:	9301      	str	r3, [sp, #4]
  3659f8:	782b      	ldrb	r3, [r5, #0]
  3659fa:	2b00      	cmp	r3, #0
  3659fc:	d10f      	bne.n	365a1e <_ZN11ASpriteData4SwapEv+0x76>
  3659fe:	1d23      	adds	r3, r4, #4
  365a00:	1de2      	adds	r2, r4, #7
  365a02:	7810      	ldrb	r0, [r2, #0]
  365a04:	7819      	ldrb	r1, [r3, #0]
  365a06:	4041      	eors	r1, r0
  365a08:	7019      	strb	r1, [r3, #0]
  365a0a:	7810      	ldrb	r0, [r2, #0]
  365a0c:	4041      	eors	r1, r0
  365a0e:	7011      	strb	r1, [r2, #0]
  365a10:	7818      	ldrb	r0, [r3, #0]
  365a12:	3a01      	subs	r2, #1
  365a14:	4041      	eors	r1, r0
  365a16:	7019      	strb	r1, [r3, #0]
  365a18:	3301      	adds	r3, #1
  365a1a:	4293      	cmp	r3, r2
  365a1c:	d3f1      	bcc.n	365a02 <_ZN11ASpriteData4SwapEv+0x5a>
  365a1e:	2301      	movs	r3, #1
  365a20:	9301      	str	r3, [sp, #4]
  365a22:	782b      	ldrb	r3, [r5, #0]
  365a24:	2b00      	cmp	r3, #0
  365a26:	d111      	bne.n	365a4c <_ZN11ASpriteData4SwapEv+0xa4>
  365a28:	1c23      	adds	r3, r4, #0
  365a2a:	1c22      	adds	r2, r4, #0
  365a2c:	3308      	adds	r3, #8
  365a2e:	320b      	adds	r2, #11
  365a30:	7810      	ldrb	r0, [r2, #0]
  365a32:	7819      	ldrb	r1, [r3, #0]
  365a34:	4041      	eors	r1, r0
  365a36:	7019      	strb	r1, [r3, #0]
  365a38:	7810      	ldrb	r0, [r2, #0]
  365a3a:	4041      	eors	r1, r0
  365a3c:	7011      	strb	r1, [r2, #0]
  365a3e:	7818      	ldrb	r0, [r3, #0]
  365a40:	3a01      	subs	r2, #1
  365a42:	4041      	eors	r1, r0
  365a44:	7019      	strb	r1, [r3, #0]
  365a46:	3301      	adds	r3, #1
  365a48:	4293      	cmp	r3, r2
  365a4a:	d3f1      	bcc.n	365a30 <_ZN11ASpriteData4SwapEv+0x88>
  365a4c:	2301      	movs	r3, #1
  365a4e:	9301      	str	r3, [sp, #4]
  365a50:	782b      	ldrb	r3, [r5, #0]
  365a52:	2b00      	cmp	r3, #0
  365a54:	d111      	bne.n	365a7a <_ZN11ASpriteData4SwapEv+0xd2>
  365a56:	1c23      	adds	r3, r4, #0
  365a58:	1c22      	adds	r2, r4, #0
  365a5a:	330c      	adds	r3, #12
  365a5c:	320f      	adds	r2, #15
  365a5e:	7810      	ldrb	r0, [r2, #0]
  365a60:	7819      	ldrb	r1, [r3, #0]
  365a62:	4041      	eors	r1, r0
  365a64:	7019      	strb	r1, [r3, #0]
  365a66:	7810      	ldrb	r0, [r2, #0]
  365a68:	4041      	eors	r1, r0
  365a6a:	7011      	strb	r1, [r2, #0]
  365a6c:	7818      	ldrb	r0, [r3, #0]
  365a6e:	3a01      	subs	r2, #1
  365a70:	4041      	eors	r1, r0
  365a72:	7019      	strb	r1, [r3, #0]
  365a74:	3301      	adds	r3, #1
  365a76:	4293      	cmp	r3, r2
  365a78:	d3f1      	bcc.n	365a5e <_ZN11ASpriteData4SwapEv+0xb6>
  365a7a:	2301      	movs	r3, #1
  365a7c:	9301      	str	r3, [sp, #4]
  365a7e:	782b      	ldrb	r3, [r5, #0]
  365a80:	2b00      	cmp	r3, #0
  365a82:	d111      	bne.n	365aa8 <_ZN11ASpriteData4SwapEv+0x100>
  365a84:	1c23      	adds	r3, r4, #0
  365a86:	1c22      	adds	r2, r4, #0
  365a88:	3310      	adds	r3, #16
  365a8a:	3213      	adds	r2, #19
  365a8c:	7810      	ldrb	r0, [r2, #0]
  365a8e:	7819      	ldrb	r1, [r3, #0]
  365a90:	4041      	eors	r1, r0
  365a92:	7019      	strb	r1, [r3, #0]
  365a94:	7810      	ldrb	r0, [r2, #0]
  365a96:	4041      	eors	r1, r0
  365a98:	7011      	strb	r1, [r2, #0]
  365a9a:	7818      	ldrb	r0, [r3, #0]
  365a9c:	3a01      	subs	r2, #1
  365a9e:	4041      	eors	r1, r0
  365aa0:	7019      	strb	r1, [r3, #0]
  365aa2:	3301      	adds	r3, #1
  365aa4:	4293      	cmp	r3, r2
  365aa6:	d3f1      	bcc.n	365a8c <_ZN11ASpriteData4SwapEv+0xe4>
  365aa8:	2301      	movs	r3, #1
  365aaa:	9301      	str	r3, [sp, #4]
  365aac:	782b      	ldrb	r3, [r5, #0]
  365aae:	2b00      	cmp	r3, #0
  365ab0:	d111      	bne.n	365ad6 <_ZN11ASpriteData4SwapEv+0x12e>
  365ab2:	1c23      	adds	r3, r4, #0
  365ab4:	1c22      	adds	r2, r4, #0
  365ab6:	3314      	adds	r3, #20
  365ab8:	3217      	adds	r2, #23
  365aba:	7810      	ldrb	r0, [r2, #0]
  365abc:	7819      	ldrb	r1, [r3, #0]
  365abe:	4041      	eors	r1, r0
  365ac0:	7019      	strb	r1, [r3, #0]
  365ac2:	7810      	ldrb	r0, [r2, #0]
  365ac4:	4041      	eors	r1, r0
  365ac6:	7011      	strb	r1, [r2, #0]
  365ac8:	7818      	ldrb	r0, [r3, #0]
  365aca:	3a01      	subs	r2, #1
  365acc:	4041      	eors	r1, r0
  365ace:	7019      	strb	r1, [r3, #0]
  365ad0:	3301      	adds	r3, #1
  365ad2:	4293      	cmp	r3, r2
  365ad4:	d3f1      	bcc.n	365aba <_ZN11ASpriteData4SwapEv+0x112>
  365ad6:	2301      	movs	r3, #1
  365ad8:	9301      	str	r3, [sp, #4]
  365ada:	782b      	ldrb	r3, [r5, #0]
  365adc:	2b00      	cmp	r3, #0
  365ade:	d111      	bne.n	365b04 <_ZN11ASpriteData4SwapEv+0x15c>
  365ae0:	1c23      	adds	r3, r4, #0
  365ae2:	1c22      	adds	r2, r4, #0
  365ae4:	3318      	adds	r3, #24
  365ae6:	321b      	adds	r2, #27
  365ae8:	7810      	ldrb	r0, [r2, #0]
  365aea:	7819      	ldrb	r1, [r3, #0]
  365aec:	4041      	eors	r1, r0
  365aee:	7019      	strb	r1, [r3, #0]
  365af0:	7810      	ldrb	r0, [r2, #0]
  365af2:	4041      	eors	r1, r0
  365af4:	7011      	strb	r1, [r2, #0]
  365af6:	7818      	ldrb	r0, [r3, #0]
  365af8:	3a01      	subs	r2, #1
  365afa:	4041      	eors	r1, r0
  365afc:	7019      	strb	r1, [r3, #0]
  365afe:	3301      	adds	r3, #1
  365b00:	4293      	cmp	r3, r2
  365b02:	d3f1      	bcc.n	365ae8 <_ZN11ASpriteData4SwapEv+0x140>
  365b04:	2301      	movs	r3, #1
  365b06:	9301      	str	r3, [sp, #4]
  365b08:	782b      	ldrb	r3, [r5, #0]
  365b0a:	2b00      	cmp	r3, #0
  365b0c:	d111      	bne.n	365b32 <_ZN11ASpriteData4SwapEv+0x18a>
  365b0e:	1c23      	adds	r3, r4, #0
  365b10:	1c22      	adds	r2, r4, #0
  365b12:	331c      	adds	r3, #28
  365b14:	321f      	adds	r2, #31
  365b16:	7810      	ldrb	r0, [r2, #0]
  365b18:	7819      	ldrb	r1, [r3, #0]
  365b1a:	4041      	eors	r1, r0
  365b1c:	7019      	strb	r1, [r3, #0]
  365b1e:	7810      	ldrb	r0, [r2, #0]
  365b20:	4041      	eors	r1, r0
  365b22:	7011      	strb	r1, [r2, #0]
  365b24:	7818      	ldrb	r0, [r3, #0]
  365b26:	3a01      	subs	r2, #1
  365b28:	4041      	eors	r1, r0
  365b2a:	7019      	strb	r1, [r3, #0]
  365b2c:	3301      	adds	r3, #1
  365b2e:	4293      	cmp	r3, r2
  365b30:	d3f1      	bcc.n	365b16 <_ZN11ASpriteData4SwapEv+0x16e>
  365b32:	2301      	movs	r3, #1
  365b34:	9301      	str	r3, [sp, #4]
  365b36:	782b      	ldrb	r3, [r5, #0]
  365b38:	2b00      	cmp	r3, #0
  365b3a:	d111      	bne.n	365b60 <_ZN11ASpriteData4SwapEv+0x1b8>
  365b3c:	1c23      	adds	r3, r4, #0
  365b3e:	1c22      	adds	r2, r4, #0
  365b40:	3320      	adds	r3, #32
  365b42:	3223      	adds	r2, #35
  365b44:	7810      	ldrb	r0, [r2, #0]
  365b46:	7819      	ldrb	r1, [r3, #0]
  365b48:	4041      	eors	r1, r0
  365b4a:	7019      	strb	r1, [r3, #0]
  365b4c:	7810      	ldrb	r0, [r2, #0]
  365b4e:	4041      	eors	r1, r0
  365b50:	7011      	strb	r1, [r2, #0]
  365b52:	7818      	ldrb	r0, [r3, #0]
  365b54:	3a01      	subs	r2, #1
  365b56:	4041      	eors	r1, r0
  365b58:	7019      	strb	r1, [r3, #0]
  365b5a:	3301      	adds	r3, #1
  365b5c:	4293      	cmp	r3, r2
  365b5e:	d3f1      	bcc.n	365b44 <_ZN11ASpriteData4SwapEv+0x19c>
  365b60:	2301      	movs	r3, #1
  365b62:	9301      	str	r3, [sp, #4]
  365b64:	782b      	ldrb	r3, [r5, #0]
  365b66:	2b00      	cmp	r3, #0
  365b68:	d111      	bne.n	365b8e <_ZN11ASpriteData4SwapEv+0x1e6>
  365b6a:	1c23      	adds	r3, r4, #0
  365b6c:	1c22      	adds	r2, r4, #0
  365b6e:	3324      	adds	r3, #36
  365b70:	3227      	adds	r2, #39
  365b72:	7810      	ldrb	r0, [r2, #0]
  365b74:	7819      	ldrb	r1, [r3, #0]
  365b76:	4041      	eors	r1, r0
  365b78:	7019      	strb	r1, [r3, #0]
  365b7a:	7810      	ldrb	r0, [r2, #0]
  365b7c:	4041      	eors	r1, r0
  365b7e:	7011      	strb	r1, [r2, #0]
  365b80:	7818      	ldrb	r0, [r3, #0]
  365b82:	3a01      	subs	r2, #1
  365b84:	4041      	eors	r1, r0
  365b86:	7019      	strb	r1, [r3, #0]
  365b88:	3301      	adds	r3, #1
  365b8a:	4293      	cmp	r3, r2
  365b8c:	d3f1      	bcc.n	365b72 <_ZN11ASpriteData4SwapEv+0x1ca>
  365b8e:	2301      	movs	r3, #1
  365b90:	9301      	str	r3, [sp, #4]
  365b92:	782b      	ldrb	r3, [r5, #0]
  365b94:	2b00      	cmp	r3, #0
  365b96:	d111      	bne.n	365bbc <_ZN11ASpriteData4SwapEv+0x214>
  365b98:	1c23      	adds	r3, r4, #0
  365b9a:	1c22      	adds	r2, r4, #0
  365b9c:	3328      	adds	r3, #40
  365b9e:	322b      	adds	r2, #43
  365ba0:	7810      	ldrb	r0, [r2, #0]
  365ba2:	7819      	ldrb	r1, [r3, #0]
  365ba4:	4041      	eors	r1, r0
  365ba6:	7019      	strb	r1, [r3, #0]
  365ba8:	7810      	ldrb	r0, [r2, #0]
  365baa:	4041      	eors	r1, r0
  365bac:	7011      	strb	r1, [r2, #0]
  365bae:	7818      	ldrb	r0, [r3, #0]
  365bb0:	3a01      	subs	r2, #1
  365bb2:	4041      	eors	r1, r0
  365bb4:	7019      	strb	r1, [r3, #0]
  365bb6:	3301      	adds	r3, #1
  365bb8:	4293      	cmp	r3, r2
  365bba:	d3f1      	bcc.n	365ba0 <_ZN11ASpriteData4SwapEv+0x1f8>
  365bbc:	2301      	movs	r3, #1
  365bbe:	9301      	str	r3, [sp, #4]
  365bc0:	782b      	ldrb	r3, [r5, #0]
  365bc2:	2b00      	cmp	r3, #0
  365bc4:	d111      	bne.n	365bea <_ZN11ASpriteData4SwapEv+0x242>
  365bc6:	1c23      	adds	r3, r4, #0
  365bc8:	1c22      	adds	r2, r4, #0
  365bca:	332c      	adds	r3, #44
  365bcc:	322f      	adds	r2, #47
  365bce:	7810      	ldrb	r0, [r2, #0]
  365bd0:	7819      	ldrb	r1, [r3, #0]
  365bd2:	4041      	eors	r1, r0
  365bd4:	7019      	strb	r1, [r3, #0]
  365bd6:	7810      	ldrb	r0, [r2, #0]
  365bd8:	4041      	eors	r1, r0
  365bda:	7011      	strb	r1, [r2, #0]
  365bdc:	7818      	ldrb	r0, [r3, #0]
  365bde:	3a01      	subs	r2, #1
  365be0:	4041      	eors	r1, r0
  365be2:	7019      	strb	r1, [r3, #0]
  365be4:	3301      	adds	r3, #1
  365be6:	4293      	cmp	r3, r2
  365be8:	d3f1      	bcc.n	365bce <_ZN11ASpriteData4SwapEv+0x226>
  365bea:	2301      	movs	r3, #1
  365bec:	9301      	str	r3, [sp, #4]
  365bee:	782b      	ldrb	r3, [r5, #0]
  365bf0:	2b00      	cmp	r3, #0
  365bf2:	d111      	bne.n	365c18 <_ZN11ASpriteData4SwapEv+0x270>
  365bf4:	1c23      	adds	r3, r4, #0
  365bf6:	1c22      	adds	r2, r4, #0
  365bf8:	3330      	adds	r3, #48
  365bfa:	3233      	adds	r2, #51
  365bfc:	7810      	ldrb	r0, [r2, #0]
  365bfe:	7819      	ldrb	r1, [r3, #0]
  365c00:	4041      	eors	r1, r0
  365c02:	7019      	strb	r1, [r3, #0]
  365c04:	7810      	ldrb	r0, [r2, #0]
  365c06:	4041      	eors	r1, r0
  365c08:	7011      	strb	r1, [r2, #0]
  365c0a:	7818      	ldrb	r0, [r3, #0]
  365c0c:	3a01      	subs	r2, #1
  365c0e:	4041      	eors	r1, r0
  365c10:	7019      	strb	r1, [r3, #0]
  365c12:	3301      	adds	r3, #1
  365c14:	4293      	cmp	r3, r2
  365c16:	d3f1      	bcc.n	365bfc <_ZN11ASpriteData4SwapEv+0x254>
  365c18:	2301      	movs	r3, #1
  365c1a:	9301      	str	r3, [sp, #4]
  365c1c:	782b      	ldrb	r3, [r5, #0]
  365c1e:	2b00      	cmp	r3, #0
  365c20:	d111      	bne.n	365c46 <_ZN11ASpriteData4SwapEv+0x29e>
  365c22:	1c23      	adds	r3, r4, #0
  365c24:	1c22      	adds	r2, r4, #0
  365c26:	3334      	adds	r3, #52
  365c28:	3237      	adds	r2, #55
  365c2a:	7810      	ldrb	r0, [r2, #0]
  365c2c:	7819      	ldrb	r1, [r3, #0]
  365c2e:	4041      	eors	r1, r0
  365c30:	7019      	strb	r1, [r3, #0]
  365c32:	7810      	ldrb	r0, [r2, #0]
  365c34:	4041      	eors	r1, r0
  365c36:	7011      	strb	r1, [r2, #0]
  365c38:	7818      	ldrb	r0, [r3, #0]
  365c3a:	3a01      	subs	r2, #1
  365c3c:	4041      	eors	r1, r0
  365c3e:	7019      	strb	r1, [r3, #0]
  365c40:	3301      	adds	r3, #1
  365c42:	4293      	cmp	r3, r2
  365c44:	d3f1      	bcc.n	365c2a <_ZN11ASpriteData4SwapEv+0x282>
  365c46:	6823      	ldr	r3, [r4, #0]
  365c48:	2b00      	cmp	r3, #0
  365c4a:	dd0b      	ble.n	365c64 <_ZN11ASpriteData4SwapEv+0x2bc>
  365c4c:	2600      	movs	r6, #0
  365c4e:	2700      	movs	r7, #0
  365c50:	69e0      	ldr	r0, [r4, #28]
  365c52:	3701      	adds	r7, #1
  365c54:	1820      	adds	r0, r4, r0
  365c56:	1980      	adds	r0, r0, r6
  365c58:	f7ff fd22 	bl	3656a0 <_ZN11ASpriteData5Image4SwapEv>
  365c5c:	6823      	ldr	r3, [r4, #0]
  365c5e:	3614      	adds	r6, #20
  365c60:	42bb      	cmp	r3, r7
  365c62:	dcf5      	bgt.n	365c50 <_ZN11ASpriteData4SwapEv+0x2a8>
  365c64:	6863      	ldr	r3, [r4, #4]
  365c66:	2b00      	cmp	r3, #0
  365c68:	dd0b      	ble.n	365c82 <_ZN11ASpriteData4SwapEv+0x2da>
  365c6a:	2600      	movs	r6, #0
  365c6c:	2700      	movs	r7, #0
  365c6e:	6a20      	ldr	r0, [r4, #32]
  365c70:	3701      	adds	r7, #1
  365c72:	1820      	adds	r0, r4, r0
  365c74:	1980      	adds	r0, r0, r6
  365c76:	f7ff fc8f 	bl	365598 <_ZN11ASpriteData6Module4SwapEv>
  365c7a:	6863      	ldr	r3, [r4, #4]
  365c7c:	360a      	adds	r6, #10
  365c7e:	42bb      	cmp	r3, r7
  365c80:	dcf5      	bgt.n	365c6e <_ZN11ASpriteData4SwapEv+0x2c6>
  365c82:	68a3      	ldr	r3, [r4, #8]
  365c84:	2b00      	cmp	r3, #0
  365c86:	dd67      	ble.n	365d58 <_ZN11ASpriteData4SwapEv+0x3b0>
  365c88:	2001      	movs	r0, #1
  365c8a:	2600      	movs	r6, #0
  365c8c:	4680      	mov	r8, r0
  365c8e:	6a62      	ldr	r2, [r4, #36]
  365c90:	0133      	lsls	r3, r6, #4
  365c92:	18a2      	adds	r2, r4, r2
  365c94:	18d2      	adds	r2, r2, r3
  365c96:	4643      	mov	r3, r8
  365c98:	9301      	str	r3, [sp, #4]
  365c9a:	782b      	ldrb	r3, [r5, #0]
  365c9c:	2b00      	cmp	r3, #0
  365c9e:	d111      	bne.n	365cc4 <_ZN11ASpriteData4SwapEv+0x31c>
  365ca0:	1c13      	adds	r3, r2, #0
  365ca2:	1cd1      	adds	r1, r2, #3
  365ca4:	780f      	ldrb	r7, [r1, #0]
  365ca6:	46bc      	mov	ip, r7
  365ca8:	781f      	ldrb	r7, [r3, #0]
  365caa:	4660      	mov	r0, ip
  365cac:	4047      	eors	r7, r0
  365cae:	701f      	strb	r7, [r3, #0]
  365cb0:	7808      	ldrb	r0, [r1, #0]
  365cb2:	4047      	eors	r7, r0
  365cb4:	700f      	strb	r7, [r1, #0]
  365cb6:	7818      	ldrb	r0, [r3, #0]
  365cb8:	3901      	subs	r1, #1
  365cba:	4047      	eors	r7, r0
  365cbc:	701f      	strb	r7, [r3, #0]
  365cbe:	3301      	adds	r3, #1
  365cc0:	428b      	cmp	r3, r1
  365cc2:	d3ef      	bcc.n	365ca4 <_ZN11ASpriteData4SwapEv+0x2fc>
  365cc4:	4643      	mov	r3, r8
  365cc6:	9301      	str	r3, [sp, #4]
  365cc8:	782b      	ldrb	r3, [r5, #0]
  365cca:	2b00      	cmp	r3, #0
  365ccc:	d111      	bne.n	365cf2 <_ZN11ASpriteData4SwapEv+0x34a>
  365cce:	1d13      	adds	r3, r2, #4
  365cd0:	1dd1      	adds	r1, r2, #7
  365cd2:	780f      	ldrb	r7, [r1, #0]
  365cd4:	46bc      	mov	ip, r7
  365cd6:	781f      	ldrb	r7, [r3, #0]
  365cd8:	4660      	mov	r0, ip
  365cda:	4047      	eors	r7, r0
  365cdc:	701f      	strb	r7, [r3, #0]
  365cde:	7808      	ldrb	r0, [r1, #0]
  365ce0:	4047      	eors	r7, r0
  365ce2:	700f      	strb	r7, [r1, #0]
  365ce4:	7818      	ldrb	r0, [r3, #0]
  365ce6:	3901      	subs	r1, #1
  365ce8:	4047      	eors	r7, r0
  365cea:	701f      	strb	r7, [r3, #0]
  365cec:	3301      	adds	r3, #1
  365cee:	428b      	cmp	r3, r1
  365cf0:	d3ef      	bcc.n	365cd2 <_ZN11ASpriteData4SwapEv+0x32a>
  365cf2:	4643      	mov	r3, r8
  365cf4:	9301      	str	r3, [sp, #4]
  365cf6:	782b      	ldrb	r3, [r5, #0]
  365cf8:	2b00      	cmp	r3, #0
  365cfa:	d113      	bne.n	365d24 <_ZN11ASpriteData4SwapEv+0x37c>
  365cfc:	1c13      	adds	r3, r2, #0
  365cfe:	1c11      	adds	r1, r2, #0
  365d00:	3308      	adds	r3, #8
  365d02:	310b      	adds	r1, #11
  365d04:	780f      	ldrb	r7, [r1, #0]
  365d06:	46bc      	mov	ip, r7
  365d08:	781f      	ldrb	r7, [r3, #0]
  365d0a:	4660      	mov	r0, ip
  365d0c:	4047      	eors	r7, r0
  365d0e:	701f      	strb	r7, [r3, #0]
  365d10:	7808      	ldrb	r0, [r1, #0]
  365d12:	4047      	eors	r7, r0
  365d14:	700f      	strb	r7, [r1, #0]
  365d16:	7818      	ldrb	r0, [r3, #0]
  365d18:	3901      	subs	r1, #1
  365d1a:	4047      	eors	r7, r0
  365d1c:	701f      	strb	r7, [r3, #0]
  365d1e:	3301      	adds	r3, #1
  365d20:	428b      	cmp	r3, r1
  365d22:	d3ef      	bcc.n	365d04 <_ZN11ASpriteData4SwapEv+0x35c>
  365d24:	4643      	mov	r3, r8
  365d26:	9301      	str	r3, [sp, #4]
  365d28:	782b      	ldrb	r3, [r5, #0]
  365d2a:	2b00      	cmp	r3, #0
  365d2c:	d110      	bne.n	365d50 <_ZN11ASpriteData4SwapEv+0x3a8>
  365d2e:	1c13      	adds	r3, r2, #0
  365d30:	330c      	adds	r3, #12
  365d32:	320f      	adds	r2, #15
  365d34:	7817      	ldrb	r7, [r2, #0]
  365d36:	7819      	ldrb	r1, [r3, #0]
  365d38:	4079      	eors	r1, r7
  365d3a:	7019      	strb	r1, [r3, #0]
  365d3c:	7817      	ldrb	r7, [r2, #0]
  365d3e:	4079      	eors	r1, r7
  365d40:	7011      	strb	r1, [r2, #0]
  365d42:	781f      	ldrb	r7, [r3, #0]
  365d44:	3a01      	subs	r2, #1
  365d46:	4079      	eors	r1, r7
  365d48:	7019      	strb	r1, [r3, #0]
  365d4a:	3301      	adds	r3, #1
  365d4c:	4293      	cmp	r3, r2
  365d4e:	d3f1      	bcc.n	365d34 <_ZN11ASpriteData4SwapEv+0x38c>
  365d50:	68a3      	ldr	r3, [r4, #8]
  365d52:	3601      	adds	r6, #1
  365d54:	42b3      	cmp	r3, r6
  365d56:	dc9a      	bgt.n	365c8e <_ZN11ASpriteData4SwapEv+0x2e6>
  365d58:	68e3      	ldr	r3, [r4, #12]
  365d5a:	2b00      	cmp	r3, #0
  365d5c:	dd0b      	ble.n	365d76 <_ZN11ASpriteData4SwapEv+0x3ce>
  365d5e:	2600      	movs	r6, #0
  365d60:	2500      	movs	r5, #0
  365d62:	6aa0      	ldr	r0, [r4, #40]
  365d64:	3501      	adds	r5, #1
  365d66:	1820      	adds	r0, r4, r0
  365d68:	1980      	adds	r0, r0, r6
  365d6a:	f7ff fd4f 	bl	36580c <_ZN11ASpriteData5Frame4SwapEv>
  365d6e:	68e3      	ldr	r3, [r4, #12]
  365d70:	361c      	adds	r6, #28
  365d72:	42ab      	cmp	r3, r5
  365d74:	dcf5      	bgt.n	365d62 <_ZN11ASpriteData4SwapEv+0x3ba>
  365d76:	6923      	ldr	r3, [r4, #16]
  365d78:	2b00      	cmp	r3, #0
  365d7a:	dd0a      	ble.n	365d92 <_ZN11ASpriteData4SwapEv+0x3ea>
  365d7c:	2500      	movs	r5, #0
  365d7e:	6ae0      	ldr	r0, [r4, #44]
  365d80:	00eb      	lsls	r3, r5, #3
  365d82:	3501      	adds	r5, #1
  365d84:	1820      	adds	r0, r4, r0
  365d86:	18c0      	adds	r0, r0, r3
  365d88:	f7ff fb68 	bl	36545c <_ZN11ASpriteData7FModule4SwapEv>
  365d8c:	6923      	ldr	r3, [r4, #16]
  365d8e:	42ab      	cmp	r3, r5
  365d90:	dcf5      	bgt.n	365d7e <_ZN11ASpriteData4SwapEv+0x3d6>
  365d92:	6963      	ldr	r3, [r4, #20]
  365d94:	2b00      	cmp	r3, #0
  365d96:	dd0b      	ble.n	365db0 <_ZN11ASpriteData4SwapEv+0x408>
  365d98:	2600      	movs	r6, #0
  365d9a:	2500      	movs	r5, #0
  365d9c:	6b20      	ldr	r0, [r4, #48]
  365d9e:	3501      	adds	r5, #1
  365da0:	1820      	adds	r0, r4, r0
  365da2:	1980      	adds	r0, r0, r6
  365da4:	f7ff fcd8 	bl	365758 <_ZN11ASpriteData4Anim4SwapEv>
  365da8:	6963      	ldr	r3, [r4, #20]
  365daa:	360c      	adds	r6, #12
  365dac:	42ab      	cmp	r3, r5
  365dae:	dcf5      	bgt.n	365d9c <_ZN11ASpriteData4SwapEv+0x3f4>
  365db0:	69a3      	ldr	r3, [r4, #24]
  365db2:	2b00      	cmp	r3, #0
  365db4:	dc00      	bgt.n	365db8 <_ZN11ASpriteData4SwapEv+0x410>
  365db6:	e600      	b.n	3659ba <_ZN11ASpriteData4SwapEv+0x12>
  365db8:	2600      	movs	r6, #0
  365dba:	2500      	movs	r5, #0
  365dbc:	6b60      	ldr	r0, [r4, #52]
  365dbe:	3501      	adds	r5, #1
  365dc0:	1820      	adds	r0, r4, r0
  365dc2:	1980      	adds	r0, r0, r6
  365dc4:	f7ff fb8e 	bl	3654e4 <_ZN11ASpriteData6AFrame4SwapEv>
  365dc8:	69a3      	ldr	r3, [r4, #24]
  365dca:	3609      	adds	r6, #9
  365dcc:	42ab      	cmp	r3, r5
  365dce:	dcf5      	bgt.n	365dbc <_ZN11ASpriteData4SwapEv+0x414>
  365dd0:	e5f3      	b.n	3659ba <_ZN11ASpriteData4SwapEv+0x12>
