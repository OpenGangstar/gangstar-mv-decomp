/* _ZN7ASprite15DestroyRendererEv
 * ASprite::DestroyRenderer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68771
 * Address: 0x0036333d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68771
 * Status: analysis listing
 */

0036333c <_ZN7ASprite15DestroyRendererEv>:
  36333c:	b570      	push	{r4, r5, r6, lr}
  36333e:	4c07      	ldr	r4, [pc, #28]	(36335c <_ZN7ASprite15DestroyRendererEv+0x20>)
  363340:	4d07      	ldr	r5, [pc, #28]	(363360 <_ZN7ASprite15DestroyRendererEv+0x24>)
  363342:	447c      	add	r4, pc
  363344:	5963      	ldr	r3, [r4, r5]
  363346:	6818      	ldr	r0, [r3, #0]
  363348:	2800      	cmp	r0, #0
  36334a:	d002      	beq.n	363352 <_ZN7ASprite15DestroyRendererEv+0x16>
  36334c:	6803      	ldr	r3, [r0, #0]
  36334e:	685b      	ldr	r3, [r3, #4]
  363350:	4798      	blx	r3
  363352:	5963      	ldr	r3, [r4, r5]
  363354:	2200      	movs	r2, #0
  363356:	601a      	str	r2, [r3, #0]
  363358:	bd70      	pop	{r4, r5, r6, pc}
  36335a:	46c0      	nop			(mov r8, r8)
  36335c:	00310842 	.word	0x00310842
  363360:	0000267c 	.word	0x0000267c
