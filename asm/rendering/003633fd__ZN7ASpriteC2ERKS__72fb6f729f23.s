/* _ZN7ASpriteC2ERKS_
 * ASprite::ASprite(ASprite const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67493
 * Address: 0x003633fd  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67493
 * Status: analysis listing
 */

003633fc <_ZN7ASpriteC2ERKS_>:
  3633fc:	b510      	push	{r4, lr}
  3633fe:	4b0c      	ldr	r3, [pc, #48]	(363430 <_ZN7ASpriteC2ERKS_+0x34>)
  363400:	4a0c      	ldr	r2, [pc, #48]	(363434 <_ZN7ASpriteC2ERKS_+0x38>)
  363402:	2401      	movs	r4, #1
  363404:	447b      	add	r3, pc
  363406:	589a      	ldr	r2, [r3, r2]
  363408:	2300      	movs	r3, #0
  36340a:	6043      	str	r3, [r0, #4]
  36340c:	3208      	adds	r2, #8
  36340e:	6002      	str	r2, [r0, #0]
  363410:	2220      	movs	r2, #32
  363412:	5483      	strb	r3, [r0, r2]
  363414:	7203      	strb	r3, [r0, #8]
  363416:	60c3      	str	r3, [r0, #12]
  363418:	6243      	str	r3, [r0, #36]
  36341a:	6283      	str	r3, [r0, #40]
  36341c:	2301      	movs	r3, #1
  36341e:	425b      	negs	r3, r3
  363420:	62c3      	str	r3, [r0, #44]
  363422:	6303      	str	r3, [r0, #48]
  363424:	684b      	ldr	r3, [r1, #4]
  363426:	2221      	movs	r2, #33
  363428:	5484      	strb	r4, [r0, r2]
  36342a:	6043      	str	r3, [r0, #4]
  36342c:	bd10      	pop	{r4, pc}
  36342e:	46c0      	nop			(mov r8, r8)
  363430:	00310780 	.word	0x00310780
  363434:	00000b08 	.word	0x00000b08
