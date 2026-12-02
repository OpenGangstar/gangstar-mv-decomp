/* _ZN6Player4showEb
 * Player::show(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48702
 * Address: 0x003275c9  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48702
 * Status: analysis listing
 */

003275c8 <_ZN6Player4showEb>:
  3275c8:	b510      	push	{r4, lr}
  3275ca:	23b1      	movs	r3, #177
  3275cc:	00db      	lsls	r3, r3, #3
  3275ce:	58c1      	ldr	r1, [r0, r3]
  3275d0:	4a08      	ldr	r2, [pc, #32]	(3275f4 <_ZN6Player4showEb+0x2c>)
  3275d2:	1c04      	adds	r4, r0, #0
  3275d4:	400a      	ands	r2, r1
  3275d6:	50c2      	str	r2, [r0, r3]
  3275d8:	23bd      	movs	r3, #189
  3275da:	009b      	lsls	r3, r3, #2
  3275dc:	58c0      	ldr	r0, [r0, r3]
  3275de:	2101      	movs	r1, #1
  3275e0:	6803      	ldr	r3, [r0, #0]
  3275e2:	6c9b      	ldr	r3, [r3, #72]
  3275e4:	4798      	blx	r3
  3275e6:	6960      	ldr	r0, [r4, #20]
  3275e8:	2101      	movs	r1, #1
  3275ea:	6803      	ldr	r3, [r0, #0]
  3275ec:	6c9b      	ldr	r3, [r3, #72]
  3275ee:	4798      	blx	r3
  3275f0:	bd10      	pop	{r4, pc}
  3275f2:	46c0      	nop			(mov r8, r8)
  3275f4:	fffff7ff 	.word	0xfffff7ff
