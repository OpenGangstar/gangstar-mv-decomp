/* VZPurchase_getGamePrice
 * VZPurchase_getGamePrice
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51319
 * Address: 0x00373659  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_main.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51319
 * Status: analysis listing
 */

00373658 <VZPurchase_getGamePrice>:
  373658:	b5f0      	push	{r4, r5, r6, r7, lr}
  37365a:	4b18      	ldr	r3, [pc, #96]	(3736bc <VZPurchase_getGamePrice+0x64>)
  37365c:	4a18      	ldr	r2, [pc, #96]	(3736c0 <VZPurchase_getGamePrice+0x68>)
  37365e:	25e4      	movs	r5, #228
  373660:	447b      	add	r3, pc
  373662:	589c      	ldr	r4, [r3, r2]
  373664:	4a17      	ldr	r2, [pc, #92]	(3736c4 <VZPurchase_getGamePrice+0x6c>)
  373666:	006d      	lsls	r5, r5, #1
  373668:	6820      	ldr	r0, [r4, #0]
  37366a:	189b      	adds	r3, r3, r2
  37366c:	b083      	sub	sp, #12
  37366e:	6806      	ldr	r6, [r0, #0]
  373670:	6819      	ldr	r1, [r3, #0]
  373672:	6bda      	ldr	r2, [r3, #60]
  373674:	5973      	ldr	r3, [r6, r5]
  373676:	4798      	blx	r3
  373678:	1c05      	adds	r5, r0, #0
  37367a:	6820      	ldr	r0, [r4, #0]
  37367c:	23ab      	movs	r3, #171
  37367e:	009b      	lsls	r3, r3, #2
  373680:	6802      	ldr	r2, [r0, #0]
  373682:	1c29      	adds	r1, r5, #0
  373684:	58d3      	ldr	r3, [r2, r3]
  373686:	4798      	blx	r3
  373688:	1c06      	adds	r6, r0, #0
  37368a:	3001      	adds	r0, #1
  37368c:	f002 ff7c 	bl	376588 <malloc>
  373690:	1c07      	adds	r7, r0, #0
  373692:	6820      	ldr	r0, [r4, #0]
  373694:	23c8      	movs	r3, #200
  373696:	009b      	lsls	r3, r3, #2
  373698:	6802      	ldr	r2, [r0, #0]
  37369a:	9700      	str	r7, [sp, #0]
  37369c:	1c29      	adds	r1, r5, #0
  37369e:	58d3      	ldr	r3, [r2, r3]
  3736a0:	2200      	movs	r2, #0
  3736a2:	469c      	mov	ip, r3
  3736a4:	1c33      	adds	r3, r6, #0
  3736a6:	47e0      	blx	ip
  3736a8:	2300      	movs	r3, #0
  3736aa:	55bb      	strb	r3, [r7, r6]
  3736ac:	6820      	ldr	r0, [r4, #0]
  3736ae:	1c29      	adds	r1, r5, #0
  3736b0:	6803      	ldr	r3, [r0, #0]
  3736b2:	6ddb      	ldr	r3, [r3, #92]
  3736b4:	4798      	blx	r3
  3736b6:	b003      	add	sp, #12
  3736b8:	1c38      	adds	r0, r7, #0
  3736ba:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3736bc:	00300524 	.word	0x00300524
  3736c0:	0000357c 	.word	0x0000357c
  3736c4:	00437e60 	.word	0x00437e60
