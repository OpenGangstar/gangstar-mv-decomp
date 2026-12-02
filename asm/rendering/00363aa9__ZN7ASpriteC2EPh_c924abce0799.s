/* _ZN7ASpriteC2EPh
 * ASprite::ASprite(unsigned char*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66489
 * Address: 0x00363aa9  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66489
 * Status: analysis listing
 */

00363aa8 <_ZN7ASpriteC2EPh>:
  363aa8:	b510      	push	{r4, lr}
  363aaa:	4b0d      	ldr	r3, [pc, #52]	(363ae0 <_ZN7ASpriteC2EPh+0x38>)
  363aac:	4a0d      	ldr	r2, [pc, #52]	(363ae4 <_ZN7ASpriteC2EPh+0x3c>)
  363aae:	1c04      	adds	r4, r0, #0
  363ab0:	447b      	add	r3, pc
  363ab2:	589a      	ldr	r2, [r3, r2]
  363ab4:	2300      	movs	r3, #0
  363ab6:	6043      	str	r3, [r0, #4]
  363ab8:	3208      	adds	r2, #8
  363aba:	6002      	str	r2, [r0, #0]
  363abc:	2220      	movs	r2, #32
  363abe:	5483      	strb	r3, [r0, r2]
  363ac0:	7203      	strb	r3, [r0, #8]
  363ac2:	60c3      	str	r3, [r0, #12]
  363ac4:	6263      	str	r3, [r4, #36]
  363ac6:	62a3      	str	r3, [r4, #40]
  363ac8:	2301      	movs	r3, #1
  363aca:	425b      	negs	r3, r3
  363acc:	2221      	movs	r2, #33
  363ace:	2001      	movs	r0, #1
  363ad0:	54a0      	strb	r0, [r4, r2]
  363ad2:	62e3      	str	r3, [r4, #44]
  363ad4:	1c20      	adds	r0, r4, #0
  363ad6:	6323      	str	r3, [r4, #48]
  363ad8:	f7ff ffbe 	bl	363a58 <_ZN7ASprite7_setPtrEPh>
  363adc:	1c20      	adds	r0, r4, #0
  363ade:	bd10      	pop	{r4, pc}
  363ae0:	003100d4 	.word	0x003100d4
  363ae4:	00000b08 	.word	0x00000b08
