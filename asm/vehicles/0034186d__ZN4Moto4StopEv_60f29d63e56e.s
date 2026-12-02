/* _ZN4Moto4StopEv
 * Moto::Stop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70943
 * Address: 0x0034186d  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto
 * Source file candidate: Moto.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70943
 * Status: analysis listing
 */

0034186c <_ZN4Moto4StopEv>:
  34186c:	b530      	push	{r4, r5, lr}
  34186e:	25a0      	movs	r5, #160
  341870:	1c04      	adds	r4, r0, #0
  341872:	b085      	sub	sp, #20
  341874:	00ad      	lsls	r5, r5, #2
  341876:	f006 ff7f 	bl	348778 <_ZN7Vehicle4StopEv>
  34187a:	5960      	ldr	r0, [r4, r5]
  34187c:	2800      	cmp	r0, #0
  34187e:	d00a      	beq.n	341896 <_ZN4Moto4StopEv+0x2a>
  341880:	6802      	ldr	r2, [r0, #0]
  341882:	2388      	movs	r3, #136
  341884:	58d3      	ldr	r3, [r2, r3]
  341886:	4798      	blx	r3
  341888:	2800      	cmp	r0, #0
  34188a:	d104      	bne.n	341896 <_ZN4Moto4StopEv+0x2a>
  34188c:	5960      	ldr	r0, [r4, r5]
  34188e:	4b0c      	ldr	r3, [pc, #48]	(3418c0 <_ZN4Moto4StopEv+0x54>)
  341890:	58c3      	ldr	r3, [r0, r3]
  341892:	2b00      	cmp	r3, #0
  341894:	d005      	beq.n	3418a2 <_ZN4Moto4StopEv+0x36>
  341896:	238b      	movs	r3, #139
  341898:	00db      	lsls	r3, r3, #3
  34189a:	2200      	movs	r2, #0
  34189c:	b005      	add	sp, #20
  34189e:	54e2      	strb	r2, [r4, r3]
  3418a0:	bd30      	pop	{r4, r5, pc}
  3418a2:	6801      	ldr	r1, [r0, #0]
  3418a4:	2506      	movs	r5, #6
  3418a6:	9500      	str	r5, [sp, #0]
  3418a8:	22c4      	movs	r2, #196
  3418aa:	257d      	movs	r5, #125
  3418ac:	0052      	lsls	r2, r2, #1
  3418ae:	9501      	str	r5, [sp, #4]
  3418b0:	9302      	str	r3, [sp, #8]
  3418b2:	588d      	ldr	r5, [r1, r2]
  3418b4:	22fe      	movs	r2, #254
  3418b6:	219f      	movs	r1, #159
  3418b8:	0592      	lsls	r2, r2, #22
  3418ba:	47a8      	blx	r5
  3418bc:	e7eb      	b.n	341896 <_ZN4Moto4StopEv+0x2a>
  3418be:	46c0      	nop			(mov r8, r8)
  3418c0:	0000064c 	.word	0x0000064c
