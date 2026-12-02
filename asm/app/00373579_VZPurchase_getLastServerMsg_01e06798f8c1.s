/* VZPurchase_getLastServerMsg
 * VZPurchase_getLastServerMsg
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61156
 * Address: 0x00373579  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_main.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61156
 * Status: analysis listing
 */

00373578 <VZPurchase_getLastServerMsg>:
  373578:	b5f0      	push	{r4, r5, r6, r7, lr}
  37357a:	4b18      	ldr	r3, [pc, #96]	(3735dc <VZPurchase_getLastServerMsg+0x64>)
  37357c:	4a18      	ldr	r2, [pc, #96]	(3735e0 <VZPurchase_getLastServerMsg+0x68>)
  37357e:	25e4      	movs	r5, #228
  373580:	447b      	add	r3, pc
  373582:	589c      	ldr	r4, [r3, r2]
  373584:	4a17      	ldr	r2, [pc, #92]	(3735e4 <VZPurchase_getLastServerMsg+0x6c>)
  373586:	006d      	lsls	r5, r5, #1
  373588:	6820      	ldr	r0, [r4, #0]
  37358a:	189b      	adds	r3, r3, r2
  37358c:	b083      	sub	sp, #12
  37358e:	6806      	ldr	r6, [r0, #0]
  373590:	6819      	ldr	r1, [r3, #0]
  373592:	6c5a      	ldr	r2, [r3, #68]
  373594:	5973      	ldr	r3, [r6, r5]
  373596:	4798      	blx	r3
  373598:	1c05      	adds	r5, r0, #0
  37359a:	6820      	ldr	r0, [r4, #0]
  37359c:	23ab      	movs	r3, #171
  37359e:	009b      	lsls	r3, r3, #2
  3735a0:	6802      	ldr	r2, [r0, #0]
  3735a2:	1c29      	adds	r1, r5, #0
  3735a4:	58d3      	ldr	r3, [r2, r3]
  3735a6:	4798      	blx	r3
  3735a8:	1c06      	adds	r6, r0, #0
  3735aa:	3001      	adds	r0, #1
  3735ac:	f002 ffec 	bl	376588 <malloc>
  3735b0:	1c07      	adds	r7, r0, #0
  3735b2:	6820      	ldr	r0, [r4, #0]
  3735b4:	23c8      	movs	r3, #200
  3735b6:	009b      	lsls	r3, r3, #2
  3735b8:	6802      	ldr	r2, [r0, #0]
  3735ba:	9700      	str	r7, [sp, #0]
  3735bc:	1c29      	adds	r1, r5, #0
  3735be:	58d3      	ldr	r3, [r2, r3]
  3735c0:	2200      	movs	r2, #0
  3735c2:	469c      	mov	ip, r3
  3735c4:	1c33      	adds	r3, r6, #0
  3735c6:	47e0      	blx	ip
  3735c8:	2300      	movs	r3, #0
  3735ca:	55bb      	strb	r3, [r7, r6]
  3735cc:	6820      	ldr	r0, [r4, #0]
  3735ce:	1c29      	adds	r1, r5, #0
  3735d0:	6803      	ldr	r3, [r0, #0]
  3735d2:	6ddb      	ldr	r3, [r3, #92]
  3735d4:	4798      	blx	r3
  3735d6:	b003      	add	sp, #12
  3735d8:	1c38      	adds	r0, r7, #0
  3735da:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3735dc:	00300604 	.word	0x00300604
  3735e0:	0000357c 	.word	0x0000357c
  3735e4:	00437e60 	.word	0x00437e60
