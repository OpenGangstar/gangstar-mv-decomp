/* _ZN7ASpriteC1EPh
 * ASprite::ASprite(unsigned char*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54549
 * Address: 0x00363a69  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54549
 * Status: analysis listing
 */

00363a68 <_ZN7ASpriteC1EPh>:
  363a68:	b510      	push	{r4, lr}
  363a6a:	4b0d      	ldr	r3, [pc, #52]	(363aa0 <_ZN7ASpriteC1EPh+0x38>)
  363a6c:	4a0d      	ldr	r2, [pc, #52]	(363aa4 <_ZN7ASpriteC1EPh+0x3c>)
  363a6e:	1c04      	adds	r4, r0, #0
  363a70:	447b      	add	r3, pc
  363a72:	589a      	ldr	r2, [r3, r2]
  363a74:	2300      	movs	r3, #0
  363a76:	6043      	str	r3, [r0, #4]
  363a78:	3208      	adds	r2, #8
  363a7a:	6002      	str	r2, [r0, #0]
  363a7c:	2220      	movs	r2, #32
  363a7e:	5483      	strb	r3, [r0, r2]
  363a80:	7203      	strb	r3, [r0, #8]
  363a82:	60c3      	str	r3, [r0, #12]
  363a84:	6263      	str	r3, [r4, #36]
  363a86:	62a3      	str	r3, [r4, #40]
  363a88:	2301      	movs	r3, #1
  363a8a:	425b      	negs	r3, r3
  363a8c:	2221      	movs	r2, #33
  363a8e:	2001      	movs	r0, #1
  363a90:	54a0      	strb	r0, [r4, r2]
  363a92:	62e3      	str	r3, [r4, #44]
  363a94:	1c20      	adds	r0, r4, #0
  363a96:	6323      	str	r3, [r4, #48]
  363a98:	f7ff ffde 	bl	363a58 <_ZN7ASprite7_setPtrEPh>
  363a9c:	1c20      	adds	r0, r4, #0
  363a9e:	bd10      	pop	{r4, pc}
  363aa0:	00310114 	.word	0x00310114
  363aa4:	00000b08 	.word	0x00000b08
