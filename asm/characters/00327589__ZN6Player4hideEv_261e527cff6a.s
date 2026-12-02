/* _ZN6Player4hideEv
 * Player::hide()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68821
 * Address: 0x00327589  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68821
 * Status: analysis listing
 */

00327588 <_ZN6Player4hideEv>:
  327588:	b510      	push	{r4, lr}
  32758a:	23b1      	movs	r3, #177
  32758c:	00db      	lsls	r3, r3, #3
  32758e:	58c1      	ldr	r1, [r0, r3]
  327590:	2280      	movs	r2, #128
  327592:	0112      	lsls	r2, r2, #4
  327594:	430a      	orrs	r2, r1
  327596:	50c2      	str	r2, [r0, r3]
  327598:	23bd      	movs	r3, #189
  32759a:	009b      	lsls	r3, r3, #2
  32759c:	1c04      	adds	r4, r0, #0
  32759e:	58c0      	ldr	r0, [r0, r3]
  3275a0:	2100      	movs	r1, #0
  3275a2:	6803      	ldr	r3, [r0, #0]
  3275a4:	6c9b      	ldr	r3, [r3, #72]
  3275a6:	4798      	blx	r3
  3275a8:	6960      	ldr	r0, [r4, #20]
  3275aa:	2100      	movs	r1, #0
  3275ac:	6803      	ldr	r3, [r0, #0]
  3275ae:	6c9b      	ldr	r3, [r3, #72]
  3275b0:	4798      	blx	r3
  3275b2:	bd10      	pop	{r4, pc}
