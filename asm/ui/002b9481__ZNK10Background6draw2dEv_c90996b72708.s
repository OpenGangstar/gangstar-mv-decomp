/* _ZNK10Background6draw2dEv
 * Background::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60016
 * Address: 0x002b9481  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Background
 * Source file candidate: Background.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60016
 * Status: analysis listing
 */

002b9480 <_ZNK10Background6draw2dEv>:
  2b9480:	b530      	push	{r4, r5, lr}
  2b9482:	2358      	movs	r3, #88
  2b9484:	5cc3      	ldrb	r3, [r0, r3]
  2b9486:	b089      	sub	sp, #36
  2b9488:	1c04      	adds	r4, r0, #0
  2b948a:	2b00      	cmp	r3, #0
  2b948c:	d01c      	beq.n	2b94c8 <_ZNK10Background6draw2dEv+0x48>
  2b948e:	f7c8 ffbb 	bl	282408 <_ZN11Application11GetInstanceEv>
  2b9492:	4b10      	ldr	r3, [pc, #64]	(2b94d4 <_ZNK10Background6draw2dEv+0x54>)
  2b9494:	a907      	add	r1, sp, #28
  2b9496:	aa06      	add	r2, sp, #24
  2b9498:	58c3      	ldr	r3, [r0, r3]
  2b949a:	695d      	ldr	r5, [r3, #20]
  2b949c:	f7ca f916 	bl	2836cc <_ZNK11Application19GetScreenDimensionsERiS0_>
  2b94a0:	2101      	movs	r1, #1
  2b94a2:	2300      	movs	r3, #0
  2b94a4:	aa05      	add	r2, sp, #20
  2b94a6:	4249      	negs	r1, r1
  2b94a8:	7013      	strb	r3, [r2, #0]
  2b94aa:	7053      	strb	r3, [r2, #1]
  2b94ac:	7093      	strb	r3, [r2, #2]
  2b94ae:	70d1      	strb	r1, [r2, #3]
  2b94b0:	aa01      	add	r2, sp, #4
  2b94b2:	6053      	str	r3, [r2, #4]
  2b94b4:	9301      	str	r3, [sp, #4]
  2b94b6:	9b07      	ldr	r3, [sp, #28]
  2b94b8:	1c28      	adds	r0, r5, #0
  2b94ba:	9905      	ldr	r1, [sp, #20]
  2b94bc:	6093      	str	r3, [r2, #8]
  2b94be:	9b06      	ldr	r3, [sp, #24]
  2b94c0:	60d3      	str	r3, [r2, #12]
  2b94c2:	2300      	movs	r3, #0
  2b94c4:	f1ae ff00 	bl	4682c8 <_ZN6glitch5video9C2DDriver15draw2DRectangleENS0_6SColorERKNS_4core4rectIiEEPS6_>
  2b94c8:	1c20      	adds	r0, r4, #0
  2b94ca:	f001 fb4d 	bl	2bab68 <_ZNK10HudElement6draw2dEv>
  2b94ce:	b009      	add	sp, #36
  2b94d0:	bd30      	pop	{r4, r5, pc}
  2b94d2:	46c0      	nop			(mov r8, r8)
  2b94d4:	000179bc 	.word	0x000179bc
