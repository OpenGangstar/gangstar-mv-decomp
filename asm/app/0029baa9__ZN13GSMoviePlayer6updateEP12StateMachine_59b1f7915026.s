/* _ZN13GSMoviePlayer6updateEP12StateMachine
 * GSMoviePlayer::update(StateMachine*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66665
 * Address: 0x0029baa9  Size: 0x7c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMoviePlayer
 * Source file candidate: GSMoviePlayer.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66665
 * Status: analysis listing
 */

0029baa8 <_ZN13GSMoviePlayer6updateEP12StateMachine>:
  29baa8:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  29baaa:	4c18      	ldr	r4, [pc, #96]	(29bb0c <_ZN13GSMoviePlayer6updateEP12StateMachine+0x64>)
  29baac:	4d18      	ldr	r5, [pc, #96]	(29bb10 <_ZN13GSMoviePlayer6updateEP12StateMachine+0x68>)
  29baae:	1c0f      	adds	r7, r1, #0
  29bab0:	447c      	add	r4, pc
  29bab2:	5966      	ldr	r6, [r4, r5]
  29bab4:	6833      	ldr	r3, [r6, #0]
  29bab6:	2b00      	cmp	r3, #0
  29bab8:	d01e      	beq.n	29baf8 <_ZN13GSMoviePlayer6updateEP12StateMachine+0x50>
  29baba:	f7e6 fca5 	bl	282408 <_ZN11Application11GetInstanceEv>
  29babe:	4b15      	ldr	r3, [pc, #84]	(29bb14 <_ZN13GSMoviePlayer6updateEP12StateMachine+0x6c>)
  29bac0:	58c3      	ldr	r3, [r0, r3]
  29bac2:	6a18      	ldr	r0, [r3, #32]
  29bac4:	6803      	ldr	r3, [r0, #0]
  29bac6:	691b      	ldr	r3, [r3, #16]
  29bac8:	4798      	blx	r3
  29baca:	5963      	ldr	r3, [r4, r5]
  29bacc:	681b      	ldr	r3, [r3, #0]
  29bace:	1ac0      	subs	r0, r0, r3
  29bad0:	4b11      	ldr	r3, [pc, #68]	(29bb18 <_ZN13GSMoviePlayer6updateEP12StateMachine+0x70>)
  29bad2:	4298      	cmp	r0, r3
  29bad4:	d903      	bls.n	29bade <_ZN13GSMoviePlayer6updateEP12StateMachine+0x36>
  29bad6:	1c38      	adds	r0, r7, #0
  29bad8:	f7eb fe98 	bl	28780c <_ZN12StateMachine11switchStateI9GSLoadingEEPT_v>
  29badc:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  29bade:	4b0f      	ldr	r3, [pc, #60]	(29bb1c <_ZN13GSMoviePlayer6updateEP12StateMachine+0x74>)
  29bae0:	58e3      	ldr	r3, [r4, r3]
  29bae2:	681b      	ldr	r3, [r3, #0]
  29bae4:	2b00      	cmp	r3, #0
  29bae6:	dcf6      	bgt.n	29bad6 <_ZN13GSMoviePlayer6updateEP12StateMachine+0x2e>
  29bae8:	f0ba f9f8 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29baec:	2112      	movs	r1, #18
  29baee:	4a0c      	ldr	r2, [pc, #48]	(29bb20 <_ZN13GSMoviePlayer6updateEP12StateMachine+0x78>)
  29baf0:	2300      	movs	r3, #0
  29baf2:	f0b9 fbbf 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  29baf6:	e7f1      	b.n	29badc <_ZN13GSMoviePlayer6updateEP12StateMachine+0x34>
  29baf8:	f7e6 fc86 	bl	282408 <_ZN11Application11GetInstanceEv>
  29bafc:	4b05      	ldr	r3, [pc, #20]	(29bb14 <_ZN13GSMoviePlayer6updateEP12StateMachine+0x6c>)
  29bafe:	58c3      	ldr	r3, [r0, r3]
  29bb00:	6a18      	ldr	r0, [r3, #32]
  29bb02:	6803      	ldr	r3, [r0, #0]
  29bb04:	691b      	ldr	r3, [r3, #16]
  29bb06:	4798      	blx	r3
  29bb08:	6030      	str	r0, [r6, #0]
  29bb0a:	e7d6      	b.n	29baba <_ZN13GSMoviePlayer6updateEP12StateMachine+0x12>
  29bb0c:	003d80d4 	.word	0x003d80d4
  29bb10:	00002084 	.word	0x00002084
  29bb14:	000179bc 	.word	0x000179bc
  29bb18:	00001388 	.word	0x00001388
  29bb1c:	0000155c 	.word	0x0000155c
  29bb20:	00006004 	.word	0x00006004
