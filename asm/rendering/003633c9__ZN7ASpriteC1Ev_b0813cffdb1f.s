/* _ZN7ASpriteC1Ev
 * ASprite::ASprite()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71124
 * Address: 0x003633c9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71124
 * Status: analysis listing
 */

003633c8 <_ZN7ASpriteC1Ev>:
  3633c8:	4b0a      	ldr	r3, [pc, #40]	(3633f4 <_ZN7ASpriteC1Ev+0x2c>)
  3633ca:	4a0b      	ldr	r2, [pc, #44]	(3633f8 <_ZN7ASpriteC1Ev+0x30>)
  3633cc:	2101      	movs	r1, #1
  3633ce:	447b      	add	r3, pc
  3633d0:	589a      	ldr	r2, [r3, r2]
  3633d2:	2300      	movs	r3, #0
  3633d4:	6043      	str	r3, [r0, #4]
  3633d6:	3208      	adds	r2, #8
  3633d8:	6002      	str	r2, [r0, #0]
  3633da:	2220      	movs	r2, #32
  3633dc:	5483      	strb	r3, [r0, r2]
  3633de:	7203      	strb	r3, [r0, #8]
  3633e0:	60c3      	str	r3, [r0, #12]
  3633e2:	6243      	str	r3, [r0, #36]
  3633e4:	6283      	str	r3, [r0, #40]
  3633e6:	2301      	movs	r3, #1
  3633e8:	425b      	negs	r3, r3
  3633ea:	2221      	movs	r2, #33
  3633ec:	5481      	strb	r1, [r0, r2]
  3633ee:	62c3      	str	r3, [r0, #44]
  3633f0:	6303      	str	r3, [r0, #48]
  3633f2:	4770      	bx	lr
  3633f4:	003107b6 	.word	0x003107b6
  3633f8:	00000b08 	.word	0x00000b08
