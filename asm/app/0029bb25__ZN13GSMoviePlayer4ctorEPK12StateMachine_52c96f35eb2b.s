/* _ZN13GSMoviePlayer4ctorEPK12StateMachine
 * GSMoviePlayer::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52470
 * Address: 0x0029bb25  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMoviePlayer
 * Source file candidate: GSMoviePlayer.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52470
 * Status: analysis listing
 */

0029bb24 <_ZN13GSMoviePlayer4ctorEPK12StateMachine>:
  29bb24:	b510      	push	{r4, lr}
  29bb26:	f0ba f9d9 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29bb2a:	4c09      	ldr	r4, [pc, #36]	(29bb50 <_ZN13GSMoviePlayer4ctorEPK12StateMachine+0x2c>)
  29bb2c:	f0b8 ff20 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  29bb30:	4908      	ldr	r1, [pc, #32]	(29bb54 <_ZN13GSMoviePlayer4ctorEPK12StateMachine+0x30>)
  29bb32:	447c      	add	r4, pc
  29bb34:	2200      	movs	r2, #0
  29bb36:	1861      	adds	r1, r4, r1
  29bb38:	f115 fefc 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  29bb3c:	f0ba f9ce 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29bb40:	f0b8 ff16 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  29bb44:	4904      	ldr	r1, [pc, #16]	(29bb58 <_ZN13GSMoviePlayer4ctorEPK12StateMachine+0x34>)
  29bb46:	2200      	movs	r2, #0
  29bb48:	1861      	adds	r1, r4, r1
  29bb4a:	f115 fef3 	bl	3b1934 <_ZN8RenderFX10SetVisibleEPKcb>
  29bb4e:	bd10      	pop	{r4, pc}
  29bb50:	003d8052 	.word	0x003d8052
  29bb54:	fff452b0 	.word	0xfff452b0
  29bb58:	fff452c0 	.word	0xfff452c0
