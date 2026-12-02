/* VZPurchase_getGameName
 * VZPurchase_getGameName
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67904
 * Address: 0x003735e9  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_main.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67904
 * Status: analysis listing
 */

003735e8 <VZPurchase_getGameName>:
  3735e8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3735ea:	4b18      	ldr	r3, [pc, #96]	(37364c <VZPurchase_getGameName+0x64>)
  3735ec:	4a18      	ldr	r2, [pc, #96]	(373650 <VZPurchase_getGameName+0x68>)
  3735ee:	25e4      	movs	r5, #228
  3735f0:	447b      	add	r3, pc
  3735f2:	589c      	ldr	r4, [r3, r2]
  3735f4:	4a17      	ldr	r2, [pc, #92]	(373654 <VZPurchase_getGameName+0x6c>)
  3735f6:	006d      	lsls	r5, r5, #1
  3735f8:	6820      	ldr	r0, [r4, #0]
  3735fa:	189b      	adds	r3, r3, r2
  3735fc:	b083      	sub	sp, #12
  3735fe:	6806      	ldr	r6, [r0, #0]
  373600:	6819      	ldr	r1, [r3, #0]
  373602:	6c1a      	ldr	r2, [r3, #64]
  373604:	5973      	ldr	r3, [r6, r5]
  373606:	4798      	blx	r3
  373608:	1c05      	adds	r5, r0, #0
  37360a:	6820      	ldr	r0, [r4, #0]
  37360c:	23ab      	movs	r3, #171
  37360e:	009b      	lsls	r3, r3, #2
  373610:	6802      	ldr	r2, [r0, #0]
  373612:	1c29      	adds	r1, r5, #0
  373614:	58d3      	ldr	r3, [r2, r3]
  373616:	4798      	blx	r3
  373618:	1c06      	adds	r6, r0, #0
  37361a:	3001      	adds	r0, #1
  37361c:	f002 ffb4 	bl	376588 <malloc>
  373620:	1c07      	adds	r7, r0, #0
  373622:	6820      	ldr	r0, [r4, #0]
  373624:	23c8      	movs	r3, #200
  373626:	009b      	lsls	r3, r3, #2
  373628:	6802      	ldr	r2, [r0, #0]
  37362a:	9700      	str	r7, [sp, #0]
  37362c:	1c29      	adds	r1, r5, #0
  37362e:	58d3      	ldr	r3, [r2, r3]
  373630:	2200      	movs	r2, #0
  373632:	469c      	mov	ip, r3
  373634:	1c33      	adds	r3, r6, #0
  373636:	47e0      	blx	ip
  373638:	2300      	movs	r3, #0
  37363a:	55bb      	strb	r3, [r7, r6]
  37363c:	6820      	ldr	r0, [r4, #0]
  37363e:	1c29      	adds	r1, r5, #0
  373640:	6803      	ldr	r3, [r0, #0]
  373642:	6ddb      	ldr	r3, [r3, #92]
  373644:	4798      	blx	r3
  373646:	b003      	add	sp, #12
  373648:	1c38      	adds	r0, r7, #0
  37364a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  37364c:	00300594 	.word	0x00300594
  373650:	0000357c 	.word	0x0000357c
  373654:	00437e60 	.word	0x00437e60
