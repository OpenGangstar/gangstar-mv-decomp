/* _ZN7ASpriteC1ERKS_
 * ASprite::ASprite(ASprite const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61761
 * Address: 0x00363439  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61761
 * Status: analysis listing
 */

00363438 <_ZN7ASpriteC1ERKS_>:
  363438:	b510      	push	{r4, lr}
  36343a:	4b0c      	ldr	r3, [pc, #48]	(36346c <_ZN7ASpriteC1ERKS_+0x34>)
  36343c:	4a0c      	ldr	r2, [pc, #48]	(363470 <_ZN7ASpriteC1ERKS_+0x38>)
  36343e:	2401      	movs	r4, #1
  363440:	447b      	add	r3, pc
  363442:	589a      	ldr	r2, [r3, r2]
  363444:	2300      	movs	r3, #0
  363446:	6043      	str	r3, [r0, #4]
  363448:	3208      	adds	r2, #8
  36344a:	6002      	str	r2, [r0, #0]
  36344c:	2220      	movs	r2, #32
  36344e:	5483      	strb	r3, [r0, r2]
  363450:	7203      	strb	r3, [r0, #8]
  363452:	60c3      	str	r3, [r0, #12]
  363454:	6243      	str	r3, [r0, #36]
  363456:	6283      	str	r3, [r0, #40]
  363458:	2301      	movs	r3, #1
  36345a:	425b      	negs	r3, r3
  36345c:	62c3      	str	r3, [r0, #44]
  36345e:	6303      	str	r3, [r0, #48]
  363460:	684b      	ldr	r3, [r1, #4]
  363462:	2221      	movs	r2, #33
  363464:	5484      	strb	r4, [r0, r2]
  363466:	6043      	str	r3, [r0, #4]
  363468:	bd10      	pop	{r4, pc}
  36346a:	46c0      	nop			(mov r8, r8)
  36346c:	00310744 	.word	0x00310744
  363470:	00000b08 	.word	0x00000b08
