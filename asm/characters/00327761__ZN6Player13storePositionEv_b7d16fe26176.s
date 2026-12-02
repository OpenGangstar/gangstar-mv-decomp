/* _ZN6Player13storePositionEv
 * Player::storePosition()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64834
 * Address: 0x00327761  Size: 0xb4
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64834
 * Status: analysis listing
 */

00327760 <_ZN6Player13storePositionEv>:
  327760:	b5f0      	push	{r4, r5, r6, r7, lr}
  327762:	4657      	mov	r7, sl
  327764:	464e      	mov	r6, r9
  327766:	4645      	mov	r5, r8
  327768:	b4e0      	push	{r5, r6, r7}
  32776a:	6843      	ldr	r3, [r0, #4]
  32776c:	b088      	sub	sp, #32
  32776e:	1d02      	adds	r2, r0, #4
  327770:	ae05      	add	r6, sp, #20
  327772:	1c04      	adds	r4, r0, #0
  327774:	1c11      	adds	r1, r2, #0
  327776:	1c30      	adds	r0, r6, #0
  327778:	6ddb      	ldr	r3, [r3, #92]
  32777a:	4690      	mov	r8, r2
  32777c:	4798      	blx	r3
  32777e:	4b20      	ldr	r3, [pc, #128]	(327800 <_ZN6Player13storePositionEv+0xa0>)
  327780:	27fa      	movs	r7, #250
  327782:	00ff      	lsls	r7, r7, #3
  327784:	469a      	mov	sl, r3
  327786:	9b05      	ldr	r3, [sp, #20]
  327788:	4652      	mov	r2, sl
  32778a:	4640      	mov	r0, r8
  32778c:	50a3      	str	r3, [r4, r2]
  32778e:	6873      	ldr	r3, [r6, #4]
  327790:	4d1c      	ldr	r5, [pc, #112]	(327804 <_ZN6Player13storePositionEv+0xa4>)
  327792:	51e3      	str	r3, [r4, r7]
  327794:	4b1c      	ldr	r3, [pc, #112]	(327808 <_ZN6Player13storePositionEv+0xa8>)
  327796:	447d      	add	r5, pc
  327798:	4699      	mov	r9, r3
  32779a:	68b3      	ldr	r3, [r6, #8]
  32779c:	464a      	mov	r2, r9
  32779e:	50a3      	str	r3, [r4, r2]
  3277a0:	6863      	ldr	r3, [r4, #4]
  3277a2:	6d5b      	ldr	r3, [r3, #84]
  3277a4:	4798      	blx	r3
  3277a6:	23fb      	movs	r3, #251
  3277a8:	00db      	lsls	r3, r3, #3
  3277aa:	52e0      	strh	r0, [r4, r3]
  3277ac:	6863      	ldr	r3, [r4, #4]
  3277ae:	4640      	mov	r0, r8
  3277b0:	6d9b      	ldr	r3, [r3, #88]
  3277b2:	4798      	blx	r3
  3277b4:	4b15      	ldr	r3, [pc, #84]	(32780c <_ZN6Player13storePositionEv+0xac>)
  3277b6:	52e0      	strh	r0, [r4, r3]
  3277b8:	4b15      	ldr	r3, [pc, #84]	(327810 <_ZN6Player13storePositionEv+0xb0>)
  3277ba:	18ed      	adds	r5, r5, r3
  3277bc:	4653      	mov	r3, sl
  3277be:	58e0      	ldr	r0, [r4, r3]
  3277c0:	f757 ea8c 	blx	27ecdc <_stack+0x1fecdc>
  3277c4:	46a8      	mov	r8, r5
  3277c6:	1c05      	adds	r5, r0, #0
  3277c8:	59e0      	ldr	r0, [r4, r7]
  3277ca:	1c0e      	adds	r6, r1, #0
  3277cc:	f757 ea86 	blx	27ecdc <_stack+0x1fecdc>
  3277d0:	464a      	mov	r2, r9
  3277d2:	9000      	str	r0, [sp, #0]
  3277d4:	9101      	str	r1, [sp, #4]
  3277d6:	58a0      	ldr	r0, [r4, r2]
  3277d8:	f757 ea80 	blx	27ecdc <_stack+0x1fecdc>
  3277dc:	1c2a      	adds	r2, r5, #0
  3277de:	9002      	str	r0, [sp, #8]
  3277e0:	9103      	str	r1, [sp, #12]
  3277e2:	1c33      	adds	r3, r6, #0
  3277e4:	4640      	mov	r0, r8
  3277e6:	f756 ee6c 	blx	27e4c0 <_stack+0x1fe4c0>
  3277ea:	23f9      	movs	r3, #249
  3277ec:	00db      	lsls	r3, r3, #3
  3277ee:	2201      	movs	r2, #1
  3277f0:	b008      	add	sp, #32
  3277f2:	54e2      	strb	r2, [r4, r3]
  3277f4:	bc1c      	pop	{r2, r3, r4}
  3277f6:	4690      	mov	r8, r2
  3277f8:	4699      	mov	r9, r3
  3277fa:	46a2      	mov	sl, r4
  3277fc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3277fe:	46c0      	nop			(mov r8, r8)
  327800:	000007cc 	.word	0x000007cc
  327804:	0034c3ee 	.word	0x0034c3ee
  327808:	000007d4 	.word	0x000007d4
  32780c:	000007da 	.word	0x000007da
  327810:	fff4a3b0 	.word	0xfff4a3b0
