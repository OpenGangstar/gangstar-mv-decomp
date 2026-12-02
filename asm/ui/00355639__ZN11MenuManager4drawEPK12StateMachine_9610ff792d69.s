/* _ZN11MenuManager4drawEPK12StateMachine
 * MenuManager::draw(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57198
 * Address: 0x00355639  Size: 0xec
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57198
 * Status: analysis listing
 */

00355638 <_ZN11MenuManager4drawEPK12StateMachine>:
  355638:	b5f0      	push	{r4, r5, r6, r7, lr}
  35563a:	4647      	mov	r7, r8
  35563c:	b480      	push	{r7}
  35563e:	23bc      	movs	r3, #188
  355640:	4d35      	ldr	r5, [pc, #212]	(355718 <_ZN11MenuManager4drawEPK12StateMachine+0xe0>)
  355642:	5cc3      	ldrb	r3, [r0, r3]
  355644:	b082      	sub	sp, #8
  355646:	447d      	add	r5, pc
  355648:	1c04      	adds	r4, r0, #0
  35564a:	2b00      	cmp	r3, #0
  35564c:	d004      	beq.n	355658 <_ZN11MenuManager4drawEPK12StateMachine+0x20>
  35564e:	23ea      	movs	r3, #234
  355650:	005b      	lsls	r3, r3, #1
  355652:	58c3      	ldr	r3, [r0, r3]
  355654:	2b00      	cmp	r3, #0
  355656:	d034      	beq.n	3556c2 <_ZN11MenuManager4drawEPK12StateMachine+0x8a>
  355658:	26b4      	movs	r6, #180
  35565a:	59a0      	ldr	r0, [r4, r6]
  35565c:	2101      	movs	r1, #1
  35565e:	f05b f9ad 	bl	3b09bc <_ZN8RenderFX23SetTextBufferingEnabledEb>
  355662:	f72c fed1 	bl	282408 <_ZN11Application11GetInstanceEv>
  355666:	6c63      	ldr	r3, [r4, #68]
  355668:	1c07      	adds	r7, r0, #0
  35566a:	2b00      	cmp	r3, #0
  35566c:	d12f      	bne.n	3556ce <_ZN11MenuManager4drawEPK12StateMachine+0x96>
  35566e:	25b4      	movs	r5, #180
  355670:	2103      	movs	r1, #3
  355672:	5960      	ldr	r0, [r4, r5]
  355674:	f05b fa3e 	bl	3b0af4 <_ZN8RenderFX14SetOrientationEN7gameswf16orientation_modeE>
  355678:	f72c fec6 	bl	282408 <_ZN11Application11GetInstanceEv>
  35567c:	4e27      	ldr	r6, [pc, #156]	(35571c <_ZN11MenuManager4drawEPK12StateMachine+0xe4>)
  35567e:	27cc      	movs	r7, #204
  355680:	5983      	ldr	r3, [r0, r6]
  355682:	691b      	ldr	r3, [r3, #16]
  355684:	59db      	ldr	r3, [r3, r7]
  355686:	3b04      	subs	r3, #4
  355688:	681b      	ldr	r3, [r3, #0]
  35568a:	69da      	ldr	r2, [r3, #28]
  35568c:	695b      	ldr	r3, [r3, #20]
  35568e:	1ad3      	subs	r3, r2, r3
  355690:	4698      	mov	r8, r3
  355692:	f72c feb9 	bl	282408 <_ZN11Application11GetInstanceEv>
  355696:	5983      	ldr	r3, [r0, r6]
  355698:	2100      	movs	r1, #0
  35569a:	5960      	ldr	r0, [r4, r5]
  35569c:	691b      	ldr	r3, [r3, #16]
  35569e:	59db      	ldr	r3, [r3, r7]
  3556a0:	3b04      	subs	r3, #4
  3556a2:	681b      	ldr	r3, [r3, #0]
  3556a4:	6a1a      	ldr	r2, [r3, #32]
  3556a6:	699b      	ldr	r3, [r3, #24]
  3556a8:	1ad3      	subs	r3, r2, r3
  3556aa:	9300      	str	r3, [sp, #0]
  3556ac:	2200      	movs	r2, #0
  3556ae:	4643      	mov	r3, r8
  3556b0:	f05c fc10 	bl	3b1ed4 <_ZN8RenderFX11SetViewportEiiii>
  3556b4:	5960      	ldr	r0, [r4, r5]
  3556b6:	f05c fba9 	bl	3b1e0c <_ZN8RenderFX6RenderEv>
  3556ba:	b002      	add	sp, #8
  3556bc:	bc04      	pop	{r2}
  3556be:	4690      	mov	r8, r2
  3556c0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3556c2:	23fe      	movs	r3, #254
  3556c4:	005b      	lsls	r3, r3, #1
  3556c6:	58c3      	ldr	r3, [r0, r3]
  3556c8:	2b00      	cmp	r3, #0
  3556ca:	d1c5      	bne.n	355658 <_ZN11MenuManager4drawEPK12StateMachine+0x20>
  3556cc:	e7f5      	b.n	3556ba <_ZN11MenuManager4drawEPK12StateMachine+0x82>
  3556ce:	4b13      	ldr	r3, [pc, #76]	(35571c <_ZN11MenuManager4drawEPK12StateMachine+0xe4>)
  3556d0:	58c3      	ldr	r3, [r0, r3]
  3556d2:	6918      	ldr	r0, [r3, #16]
  3556d4:	6803      	ldr	r3, [r0, #0]
  3556d6:	695b      	ldr	r3, [r3, #20]
  3556d8:	4798      	blx	r3
  3556da:	f765 fca9 	bl	2bb030 <_ZN3Map11getInstanceEv>
  3556de:	f765 fcc3 	bl	2bb068 <_ZN3Map4drawEv>
  3556e2:	490f      	ldr	r1, [pc, #60]	(355720 <_ZN11MenuManager4drawEPK12StateMachine+0xe8>)
  3556e4:	59a0      	ldr	r0, [r4, r6]
  3556e6:	1869      	adds	r1, r5, r1
  3556e8:	f05b fb6a 	bl	3b0dc0 <_ZN6MenuFX8GetStateEPKc>
  3556ec:	1c05      	adds	r5, r0, #0
  3556ee:	1c20      	adds	r0, r4, #0
  3556f0:	f7ff f942 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  3556f4:	1c06      	adds	r6, r0, #0
  3556f6:	1c28      	adds	r0, r5, #0
  3556f8:	f003 fa0a 	bl	358b10 <_ZNK9MenuState8GetDepthEv>
  3556fc:	4286      	cmp	r6, r0
  3556fe:	d006      	beq.n	35570e <_ZN11MenuManager4drawEPK12StateMachine+0xd6>
  355700:	4b06      	ldr	r3, [pc, #24]	(35571c <_ZN11MenuManager4drawEPK12StateMachine+0xe4>)
  355702:	58fb      	ldr	r3, [r7, r3]
  355704:	6918      	ldr	r0, [r3, #16]
  355706:	6803      	ldr	r3, [r0, #0]
  355708:	699b      	ldr	r3, [r3, #24]
  35570a:	4798      	blx	r3
  35570c:	e7af      	b.n	35566e <_ZN11MenuManager4drawEPK12StateMachine+0x36>
  35570e:	1c20      	adds	r0, r4, #0
  355710:	f002 fb62 	bl	357dd8 <_ZNK11MenuManager8_drawMapEv>
  355714:	e7f4      	b.n	355700 <_ZN11MenuManager4drawEPK12StateMachine+0xc8>
  355716:	46c0      	nop			(mov r8, r8)
  355718:	0031e53e 	.word	0x0031e53e
  35571c:	000179bc 	.word	0x000179bc
  355720:	fff43c94 	.word	0xfff43c94
