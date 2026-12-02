/* _ZN7ASpriteC2Ev
 * ASprite::ASprite()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64650
 * Address: 0x00363395  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64650
 * Status: analysis listing
 */

00363394 <_ZN7ASpriteC2Ev>:
  363394:	4b0a      	ldr	r3, [pc, #40]	(3633c0 <_ZN7ASpriteC2Ev+0x2c>)
  363396:	4a0b      	ldr	r2, [pc, #44]	(3633c4 <_ZN7ASpriteC2Ev+0x30>)
  363398:	2101      	movs	r1, #1
  36339a:	447b      	add	r3, pc
  36339c:	589a      	ldr	r2, [r3, r2]
  36339e:	2300      	movs	r3, #0
  3633a0:	6043      	str	r3, [r0, #4]
  3633a2:	3208      	adds	r2, #8
  3633a4:	6002      	str	r2, [r0, #0]
  3633a6:	2220      	movs	r2, #32
  3633a8:	5483      	strb	r3, [r0, r2]
  3633aa:	7203      	strb	r3, [r0, #8]
  3633ac:	60c3      	str	r3, [r0, #12]
  3633ae:	6243      	str	r3, [r0, #36]
  3633b0:	6283      	str	r3, [r0, #40]
  3633b2:	2301      	movs	r3, #1
  3633b4:	425b      	negs	r3, r3
  3633b6:	2221      	movs	r2, #33
  3633b8:	5481      	strb	r1, [r0, r2]
  3633ba:	62c3      	str	r3, [r0, #44]
  3633bc:	6303      	str	r3, [r0, #48]
  3633be:	4770      	bx	lr
  3633c0:	003107ea 	.word	0x003107ea
  3633c4:	00000b08 	.word	0x00000b08
