/* _ZN12DebugConsole4drawEv
 * DebugConsole::draw()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57817
 * Address: 0x003716ed  Size: 0x78
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:DebugConsole
 * Source file candidate: DebugConsole.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57817
 * Status: analysis listing
 */

003716ec <_ZN12DebugConsole4drawEv>:
  3716ec:	b5f0      	push	{r4, r5, r6, r7, lr}
  3716ee:	b093      	sub	sp, #76
  3716f0:	f710 fe8a 	bl	282408 <_ZN11Application11GetInstanceEv>
  3716f4:	4b17      	ldr	r3, [pc, #92]	(371754 <_ZN12DebugConsole4drawEv+0x68>)
  3716f6:	ac01      	add	r4, sp, #4
  3716f8:	2100      	movs	r1, #0
  3716fa:	58c3      	ldr	r3, [r0, r3]
  3716fc:	2240      	movs	r2, #64
  3716fe:	1c20      	adds	r0, r4, #0
  371700:	691e      	ldr	r6, [r3, #16]
  371702:	4d15      	ldr	r5, [pc, #84]	(371758 <_ZN12DebugConsole4drawEv+0x6c>)
  371704:	6833      	ldr	r3, [r6, #0]
  371706:	447d      	add	r5, pc
  371708:	6cdf      	ldr	r7, [r3, #76]
  37170a:	f70d e926 	blx	27e958 <_stack+0x1fe958>
  37170e:	23fe      	movs	r3, #254
  371710:	059b      	lsls	r3, r3, #22
  371712:	9301      	str	r3, [sp, #4]
  371714:	6163      	str	r3, [r4, #20]
  371716:	62a3      	str	r3, [r4, #40]
  371718:	63e3      	str	r3, [r4, #60]
  37171a:	2201      	movs	r2, #1
  37171c:	2340      	movs	r3, #64
  37171e:	54e2      	strb	r2, [r4, r3]
  371720:	1c30      	adds	r0, r6, #0
  371722:	2101      	movs	r1, #1
  371724:	1c22      	adds	r2, r4, #0
  371726:	47b8      	blx	r7
  371728:	4b0c      	ldr	r3, [pc, #48]	(37175c <_ZN12DebugConsole4drawEv+0x70>)
  37172a:	58eb      	ldr	r3, [r5, r3]
  37172c:	681b      	ldr	r3, [r3, #0]
  37172e:	2b00      	cmp	r3, #0
  371730:	dd0d      	ble.n	37174e <_ZN12DebugConsole4drawEv+0x62>
  371732:	4a0b      	ldr	r2, [pc, #44]	(371760 <_ZN12DebugConsole4drawEv+0x74>)
  371734:	58aa      	ldr	r2, [r5, r2]
  371736:	6811      	ldr	r1, [r2, #0]
  371738:	6852      	ldr	r2, [r2, #4]
  37173a:	1a52      	subs	r2, r2, r1
  37173c:	1092      	asrs	r2, r2, #2
  37173e:	4293      	cmp	r3, r2
  371740:	d205      	bcs.n	37174e <_ZN12DebugConsole4drawEv+0x62>
  371742:	009b      	lsls	r3, r3, #2
  371744:	5858      	ldr	r0, [r3, r1]
  371746:	1c31      	adds	r1, r6, #0
  371748:	6803      	ldr	r3, [r0, #0]
  37174a:	691b      	ldr	r3, [r3, #16]
  37174c:	4798      	blx	r3
  37174e:	b013      	add	sp, #76
  371750:	bdf0      	pop	{r4, r5, r6, r7, pc}
  371752:	46c0      	nop			(mov r8, r8)
  371754:	000179bc 	.word	0x000179bc
  371758:	0030247e 	.word	0x0030247e
  37175c:	00003280 	.word	0x00003280
  371760:	00001e88 	.word	0x00001e88
