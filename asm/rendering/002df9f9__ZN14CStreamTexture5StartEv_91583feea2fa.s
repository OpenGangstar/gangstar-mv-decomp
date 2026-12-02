/* _ZN14CStreamTexture5StartEv
 * CStreamTexture::Start()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62028
 * Address: 0x002df9f9  Size: 0x154
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTexture
 * Source file candidate: CStreamTexture.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62028
 * Status: analysis listing
 */

002df9f8 <_ZN14CStreamTexture5StartEv>:
  2df9f8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2df9fa:	4657      	mov	r7, sl
  2df9fc:	464e      	mov	r6, r9
  2df9fe:	4645      	mov	r5, r8
  2dfa00:	b4e0      	push	{r5, r6, r7}
  2dfa02:	2360      	movs	r3, #96
  2dfa04:	4d49      	ldr	r5, [pc, #292]	(2dfb2c <_ZN14CStreamTexture5StartEv+0x134>)
  2dfa06:	5cc3      	ldrb	r3, [r0, r3]
  2dfa08:	b082      	sub	sp, #8
  2dfa0a:	447d      	add	r5, pc
  2dfa0c:	1c04      	adds	r4, r0, #0
  2dfa0e:	1d06      	adds	r6, r0, #4
  2dfa10:	2b00      	cmp	r3, #0
  2dfa12:	d000      	beq.n	2dfa16 <_ZN14CStreamTexture5StartEv+0x1e>
  2dfa14:	3618      	adds	r6, #24
  2dfa16:	6972      	ldr	r2, [r6, #20]
  2dfa18:	1c33      	adds	r3, r6, #0
  2dfa1a:	3310      	adds	r3, #16
  2dfa1c:	429a      	cmp	r2, r3
  2dfa1e:	d000      	beq.n	2dfa22 <_ZN14CStreamTexture5StartEv+0x2a>
  2dfa20:	6836      	ldr	r6, [r6, #0]
  2dfa22:	4943      	ldr	r1, [pc, #268]	(2dfb30 <_ZN14CStreamTexture5StartEv+0x138>)
  2dfa24:	2272      	movs	r2, #114
  2dfa26:	2301      	movs	r3, #1
  2dfa28:	4688      	mov	r8, r1
  2dfa2a:	202c      	movs	r0, #44
  2dfa2c:	1869      	adds	r1, r5, r1
  2dfa2e:	f7a1 fd77 	bl	281520 <_Z11CustomAllocjPKcii>
  2dfa32:	1c31      	adds	r1, r6, #0
  2dfa34:	1c07      	adds	r7, r0, #0
  2dfa36:	f121 f96b 	bl	400d10 <_ZN6glitch2io12CGlfReadFileC1EPKc>
  2dfa3a:	6027      	str	r7, [r4, #0]
  2dfa3c:	683b      	ldr	r3, [r7, #0]
  2dfa3e:	1c38      	adds	r0, r7, #0
  2dfa40:	6bdb      	ldr	r3, [r3, #60]
  2dfa42:	4798      	blx	r3
  2dfa44:	2300      	movs	r3, #0
  2dfa46:	2800      	cmp	r0, #0
  2dfa48:	d106      	bne.n	2dfa58 <_ZN14CStreamTexture5StartEv+0x60>
  2dfa4a:	b002      	add	sp, #8
  2dfa4c:	1c18      	adds	r0, r3, #0
  2dfa4e:	bc1c      	pop	{r2, r3, r4}
  2dfa50:	4690      	mov	r8, r2
  2dfa52:	4699      	mov	r9, r3
  2dfa54:	46a2      	mov	sl, r4
  2dfa56:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2dfa58:	6820      	ldr	r0, [r4, #0]
  2dfa5a:	6803      	ldr	r3, [r0, #0]
  2dfa5c:	6a1b      	ldr	r3, [r3, #32]
  2dfa5e:	4798      	blx	r3
  2dfa60:	4a34      	ldr	r2, [pc, #208]	(2dfb34 <_ZN14CStreamTexture5StartEv+0x13c>)
  2dfa62:	4682      	mov	sl, r0
  2dfa64:	58ab      	ldr	r3, [r5, r2]
  2dfa66:	4691      	mov	r9, r2
  2dfa68:	6818      	ldr	r0, [r3, #0]
  2dfa6a:	2800      	cmp	r0, #0
  2dfa6c:	d05c      	beq.n	2dfb28 <_ZN14CStreamTexture5StartEv+0x130>
  2dfa6e:	4f32      	ldr	r7, [pc, #200]	(2dfb38 <_ZN14CStreamTexture5StartEv+0x140>)
  2dfa70:	59eb      	ldr	r3, [r5, r7]
  2dfa72:	681b      	ldr	r3, [r3, #0]
  2dfa74:	459a      	cmp	sl, r3
  2dfa76:	d910      	bls.n	2dfa9a <_ZN14CStreamTexture5StartEv+0xa2>
  2dfa78:	f7a1 fcce 	bl	281418 <_ZdaPv>
  2dfa7c:	464b      	mov	r3, r9
  2dfa7e:	58ee      	ldr	r6, [r5, r3]
  2dfa80:	4642      	mov	r2, r8
  2dfa82:	2300      	movs	r3, #0
  2dfa84:	18a9      	adds	r1, r5, r2
  2dfa86:	6033      	str	r3, [r6, #0]
  2dfa88:	4650      	mov	r0, sl
  2dfa8a:	2302      	movs	r3, #2
  2dfa8c:	227f      	movs	r2, #127
  2dfa8e:	f7a1 fd47 	bl	281520 <_Z11CustomAllocjPKcii>
  2dfa92:	59eb      	ldr	r3, [r5, r7]
  2dfa94:	4651      	mov	r1, sl
  2dfa96:	6030      	str	r0, [r6, #0]
  2dfa98:	6019      	str	r1, [r3, #0]
  2dfa9a:	4b28      	ldr	r3, [pc, #160]	(2dfb3c <_ZN14CStreamTexture5StartEv+0x144>)
  2dfa9c:	58eb      	ldr	r3, [r5, r3]
  2dfa9e:	781b      	ldrb	r3, [r3, #0]
  2dfaa0:	2b00      	cmp	r3, #0
  2dfaa2:	d12a      	bne.n	2dfafa <_ZN14CStreamTexture5StartEv+0x102>
  2dfaa4:	4b26      	ldr	r3, [pc, #152]	(2dfb40 <_ZN14CStreamTexture5StartEv+0x148>)
  2dfaa6:	58eb      	ldr	r3, [r5, r3]
  2dfaa8:	781b      	ldrb	r3, [r3, #0]
  2dfaaa:	2b00      	cmp	r3, #0
  2dfaac:	d039      	beq.n	2dfb22 <_ZN14CStreamTexture5StartEv+0x12a>
  2dfaae:	230c      	movs	r3, #12
  2dfab0:	63a3      	str	r3, [r4, #56]
  2dfab2:	2600      	movs	r6, #0
  2dfab4:	2700      	movs	r7, #0
  2dfab6:	2180      	movs	r1, #128
  2dfab8:	0633      	lsls	r3, r6, #24
  2dfaba:	00c9      	lsls	r1, r1, #3
  2dfabc:	0e1b      	lsrs	r3, r3, #24
  2dfabe:	6e60      	ldr	r0, [r4, #100]
  2dfac0:	1c0a      	adds	r2, r1, #0
  2dfac2:	9700      	str	r7, [sp, #0]
  2dfac4:	f169 fa02 	bl	448ecc <_ZN6glitch5video12pixel_format24computeMipmapSizeInBytesENS0_14E_PIXEL_FORMATEjjhb>
  2dfac8:	6ba3      	ldr	r3, [r4, #56]
  2dfaca:	3601      	adds	r6, #1
  2dfacc:	1818      	adds	r0, r3, r0
  2dface:	63a0      	str	r0, [r4, #56]
  2dfad0:	2e0b      	cmp	r6, #11
  2dfad2:	d1f0      	bne.n	2dfab6 <_ZN14CStreamTexture5StartEv+0xbe>
  2dfad4:	4b1b      	ldr	r3, [pc, #108]	(2dfb44 <_ZN14CStreamTexture5StartEv+0x14c>)
  2dfad6:	2201      	movs	r2, #1
  2dfad8:	4649      	mov	r1, r9
  2dfada:	58eb      	ldr	r3, [r5, r3]
  2dfadc:	701a      	strb	r2, [r3, #0]
  2dfade:	6820      	ldr	r0, [r4, #0]
  2dfae0:	586b      	ldr	r3, [r5, r1]
  2dfae2:	6802      	ldr	r2, [r0, #0]
  2dfae4:	6819      	ldr	r1, [r3, #0]
  2dfae6:	4b18      	ldr	r3, [pc, #96]	(2dfb48 <_ZN14CStreamTexture5StartEv+0x150>)
  2dfae8:	9000      	str	r0, [sp, #0]
  2dfaea:	58eb      	ldr	r3, [r5, r3]
  2dfaec:	6915      	ldr	r5, [r2, #16]
  2dfaee:	4652      	mov	r2, sl
  2dfaf0:	47a8      	blx	r5
  2dfaf2:	2300      	movs	r3, #0
  2dfaf4:	6763      	str	r3, [r4, #116]
  2dfaf6:	2301      	movs	r3, #1
  2dfaf8:	e7a7      	b.n	2dfa4a <_ZN14CStreamTexture5StartEv+0x52>
  2dfafa:	2334      	movs	r3, #52
  2dfafc:	63a3      	str	r3, [r4, #56]
  2dfafe:	2600      	movs	r6, #0
  2dfb00:	2700      	movs	r7, #0
  2dfb02:	2180      	movs	r1, #128
  2dfb04:	0633      	lsls	r3, r6, #24
  2dfb06:	00c9      	lsls	r1, r1, #3
  2dfb08:	0e1b      	lsrs	r3, r3, #24
  2dfb0a:	6e60      	ldr	r0, [r4, #100]
  2dfb0c:	1c0a      	adds	r2, r1, #0
  2dfb0e:	9700      	str	r7, [sp, #0]
  2dfb10:	f169 f9dc 	bl	448ecc <_ZN6glitch5video12pixel_format24computeMipmapSizeInBytesENS0_14E_PIXEL_FORMATEjjhb>
  2dfb14:	6ba3      	ldr	r3, [r4, #56]
  2dfb16:	3601      	adds	r6, #1
  2dfb18:	1818      	adds	r0, r3, r0
  2dfb1a:	63a0      	str	r0, [r4, #56]
  2dfb1c:	2e0b      	cmp	r6, #11
  2dfb1e:	d1f0      	bne.n	2dfb02 <_ZN14CStreamTexture5StartEv+0x10a>
  2dfb20:	e7d8      	b.n	2dfad4 <_ZN14CStreamTexture5StartEv+0xdc>
  2dfb22:	4652      	mov	r2, sl
  2dfb24:	63a2      	str	r2, [r4, #56]
  2dfb26:	e7d5      	b.n	2dfad4 <_ZN14CStreamTexture5StartEv+0xdc>
  2dfb28:	4f03      	ldr	r7, [pc, #12]	(2dfb38 <_ZN14CStreamTexture5StartEv+0x140>)
  2dfb2a:	e7a7      	b.n	2dfa7c <_ZN14CStreamTexture5StartEv+0x84>
  2dfb2c:	0039417a 	.word	0x0039417a
  2dfb30:	fff47a24 	.word	0xfff47a24
  2dfb34:	00002b2c 	.word	0x00002b2c
  2dfb38:	00002b98 	.word	0x00002b98
  2dfb3c:	00001eec 	.word	0x00001eec
  2dfb40:	00001d28 	.word	0x00001d28
  2dfb44:	0000266c 	.word	0x0000266c
  2dfb48:	000028bc 	.word	0x000028bc
