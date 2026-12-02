/* _ZN7Widgets9Objective4ShowEv
 * Widgets::Objective::Show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51696
 * Address: 0x003624a9  Size: 0x88
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51696
 * Status: analysis listing
 */

003624a8 <_ZN7Widgets9Objective4ShowEv>:
  3624a8:	b570      	push	{r4, r5, r6, lr}
  3624aa:	1c05      	adds	r5, r0, #0
  3624ac:	4c19      	ldr	r4, [pc, #100]	(362514 <_ZN7Widgets9Objective4ShowEv+0x6c>)
  3624ae:	f7ff fedf 	bl	362270 <_ZN10MenuWidget4ShowEv>
  3624b2:	7e2b      	ldrb	r3, [r5, #24]
  3624b4:	447c      	add	r4, pc
  3624b6:	68a8      	ldr	r0, [r5, #8]
  3624b8:	6869      	ldr	r1, [r5, #4]
  3624ba:	2b00      	cmp	r3, #0
  3624bc:	d11b      	bne.n	3624f6 <_ZN7Widgets9Objective4ShowEv+0x4e>
  3624be:	4a16      	ldr	r2, [pc, #88]	(362518 <_ZN7Widgets9Objective4ShowEv+0x70>)
  3624c0:	2300      	movs	r3, #0
  3624c2:	18a2      	adds	r2, r4, r2
  3624c4:	f051 f8a4 	bl	3b3610 <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEPKcb>
  3624c8:	7e2b      	ldrb	r3, [r5, #24]
  3624ca:	68a8      	ldr	r0, [r5, #8]
  3624cc:	2b00      	cmp	r3, #0
  3624ce:	d11b      	bne.n	362508 <_ZN7Widgets9Objective4ShowEv+0x60>
  3624d0:	4a11      	ldr	r2, [pc, #68]	(362518 <_ZN7Widgets9Objective4ShowEv+0x70>)
  3624d2:	18a2      	adds	r2, r4, r2
  3624d4:	4911      	ldr	r1, [pc, #68]	(36251c <_ZN7Widgets9Objective4ShowEv+0x74>)
  3624d6:	2300      	movs	r3, #0
  3624d8:	1861      	adds	r1, r4, r1
  3624da:	f051 f931 	bl	3b3740 <_ZN8RenderFX9GotoFrameEPKcS1_b>
  3624de:	7e2b      	ldrb	r3, [r5, #24]
  3624e0:	68a8      	ldr	r0, [r5, #8]
  3624e2:	2b00      	cmp	r3, #0
  3624e4:	d113      	bne.n	36250e <_ZN7Widgets9Objective4ShowEv+0x66>
  3624e6:	4a0e      	ldr	r2, [pc, #56]	(362520 <_ZN7Widgets9Objective4ShowEv+0x78>)
  3624e8:	18a2      	adds	r2, r4, r2
  3624ea:	490e      	ldr	r1, [pc, #56]	(362524 <_ZN7Widgets9Objective4ShowEv+0x7c>)
  3624ec:	2300      	movs	r3, #0
  3624ee:	1861      	adds	r1, r4, r1
  3624f0:	f051 f926 	bl	3b3740 <_ZN8RenderFX9GotoFrameEPKcS1_b>
  3624f4:	bd70      	pop	{r4, r5, r6, pc}
  3624f6:	4a0c      	ldr	r2, [pc, #48]	(362528 <_ZN7Widgets9Objective4ShowEv+0x80>)
  3624f8:	2300      	movs	r3, #0
  3624fa:	18a2      	adds	r2, r4, r2
  3624fc:	f051 f888 	bl	3b3610 <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEPKcb>
  362500:	7e2b      	ldrb	r3, [r5, #24]
  362502:	68a8      	ldr	r0, [r5, #8]
  362504:	2b00      	cmp	r3, #0
  362506:	d0e3      	beq.n	3624d0 <_ZN7Widgets9Objective4ShowEv+0x28>
  362508:	4a07      	ldr	r2, [pc, #28]	(362528 <_ZN7Widgets9Objective4ShowEv+0x80>)
  36250a:	18a2      	adds	r2, r4, r2
  36250c:	e7e2      	b.n	3624d4 <_ZN7Widgets9Objective4ShowEv+0x2c>
  36250e:	4a07      	ldr	r2, [pc, #28]	(36252c <_ZN7Widgets9Objective4ShowEv+0x84>)
  362510:	18a2      	adds	r2, r4, r2
  362512:	e7ea      	b.n	3624ea <_ZN7Widgets9Objective4ShowEv+0x42>
  362514:	003116d0 	.word	0x003116d0
  362518:	fff50eb0 	.word	0xfff50eb0
  36251c:	fff50ef4 	.word	0xfff50ef4
  362520:	fff4d688 	.word	0xfff4d688
  362524:	fff50f14 	.word	0xfff50f14
  362528:	fff50eb8 	.word	0xfff50eb8
  36252c:	fff60e00 	.word	0xfff60e00
