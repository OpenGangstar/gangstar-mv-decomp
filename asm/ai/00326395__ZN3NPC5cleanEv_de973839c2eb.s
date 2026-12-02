/* _ZN3NPC5cleanEv
 * NPC::clean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52607
 * Address: 0x00326395  Size: 0x90
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: NPC.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52607
 * Status: analysis listing
 */

00326394 <_ZN3NPC5cleanEv>:
  326394:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  326396:	4d1c      	ldr	r5, [pc, #112]	(326408 <_ZN3NPC5cleanEv+0x74>)
  326398:	4b1c      	ldr	r3, [pc, #112]	(32640c <_ZN3NPC5cleanEv+0x78>)
  32639a:	1c04      	adds	r4, r0, #0
  32639c:	447d      	add	r5, pc
  32639e:	58eb      	ldr	r3, [r5, r3]
  3263a0:	681a      	ldr	r2, [r3, #0]
  3263a2:	42a2      	cmp	r2, r4
  3263a4:	d02c      	beq.n	326400 <_ZN3NPC5cleanEv+0x6c>
  3263a6:	1c20      	adds	r0, r4, #0
  3263a8:	f7ee fd88 	bl	314ebc <_ZN9Character5cleanEv>
  3263ac:	4b18      	ldr	r3, [pc, #96]	(326410 <_ZN3NPC5cleanEv+0x7c>)
  3263ae:	4e19      	ldr	r6, [pc, #100]	(326414 <_ZN3NPC5cleanEv+0x80>)
  3263b0:	2700      	movs	r7, #0
  3263b2:	58eb      	ldr	r3, [r5, r3]
  3263b4:	51a7      	str	r7, [r4, r6]
  3263b6:	2113      	movs	r1, #19
  3263b8:	6818      	ldr	r0, [r3, #0]
  3263ba:	23f4      	movs	r3, #244
  3263bc:	009b      	lsls	r3, r3, #2
  3263be:	18e2      	adds	r2, r4, r3
  3263c0:	f04a fac2 	bl	370948 <_ZN12EventManager6detachEiP14IEventReceiver>
  3263c4:	59a2      	ldr	r2, [r4, r6]
  3263c6:	4b14      	ldr	r3, [pc, #80]	(326418 <_ZN3NPC5cleanEv+0x84>)
  3263c8:	4013      	ands	r3, r2
  3263ca:	51a3      	str	r3, [r4, r6]
  3263cc:	23d7      	movs	r3, #215
  3263ce:	26d6      	movs	r6, #214
  3263d0:	00db      	lsls	r3, r3, #3
  3263d2:	00f6      	lsls	r6, r6, #3
  3263d4:	58e2      	ldr	r2, [r4, r3]
  3263d6:	59a1      	ldr	r1, [r4, r6]
  3263d8:	4b10      	ldr	r3, [pc, #64]	(32641c <_ZN3NPC5cleanEv+0x88>)
  3263da:	50e2      	str	r2, [r4, r3]
  3263dc:	2900      	cmp	r1, #0
  3263de:	d00e      	beq.n	3263fe <_ZN3NPC5cleanEv+0x6a>
  3263e0:	690a      	ldr	r2, [r1, #16]
  3263e2:	2a00      	cmp	r2, #0
  3263e4:	d00b      	beq.n	3263fe <_ZN3NPC5cleanEv+0x6a>
  3263e6:	238e      	movs	r3, #142
  3263e8:	005b      	lsls	r3, r3, #1
  3263ea:	58d3      	ldr	r3, [r2, r3]
  3263ec:	07da      	lsls	r2, r3, #31
  3263ee:	d506      	bpl.n	3263fe <_ZN3NPC5cleanEv+0x6a>
  3263f0:	4b0b      	ldr	r3, [pc, #44]	(326420 <_ZN3NPC5cleanEv+0x8c>)
  3263f2:	58eb      	ldr	r3, [r5, r3]
  3263f4:	6818      	ldr	r0, [r3, #0]
  3263f6:	6803      	ldr	r3, [r0, #0]
  3263f8:	68db      	ldr	r3, [r3, #12]
  3263fa:	4798      	blx	r3
  3263fc:	51a7      	str	r7, [r4, r6]
  3263fe:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  326400:	2200      	movs	r2, #0
  326402:	601a      	str	r2, [r3, #0]
  326404:	e7cf      	b.n	3263a6 <_ZN3NPC5cleanEv+0x12>
  326406:	46c0      	nop			(mov r8, r8)
  326408:	0034d7e8 	.word	0x0034d7e8
  32640c:	00000870 	.word	0x00000870
  326410:	00000504 	.word	0x00000504
  326414:	000006fc 	.word	0x000006fc
  326418:	ffe0ffff 	.word	0xffe0ffff
  32641c:	000006b4 	.word	0x000006b4
  326420:	000021ac 	.word	0x000021ac
