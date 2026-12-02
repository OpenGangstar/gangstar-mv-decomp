/* _ZN13GSMoviePlayer8setMovieEPKc
 * GSMoviePlayer::setMovie(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59856
 * Address: 0x0029ba51  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMoviePlayer
 * Source file candidate: GSMoviePlayer.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59856
 * Status: analysis listing
 */

0029ba50 <_ZN13GSMoviePlayer8setMovieEPKc>:
  29ba50:	b510      	push	{r4, lr}
  29ba52:	6041      	str	r1, [r0, #4]
  29ba54:	1c04      	adds	r4, r0, #0
  29ba56:	f7e6 fcd7 	bl	282408 <_ZN11Application11GetInstanceEv>
  29ba5a:	4b06      	ldr	r3, [pc, #24]	(29ba74 <_ZN13GSMoviePlayer8setMovieEPKc+0x24>)
  29ba5c:	6861      	ldr	r1, [r4, #4]
  29ba5e:	58c0      	ldr	r0, [r0, r3]
  29ba60:	60a0      	str	r0, [r4, #8]
  29ba62:	2900      	cmp	r1, #0
  29ba64:	d004      	beq.n	29ba70 <_ZN13GSMoviePlayer8setMovieEPKc+0x20>
  29ba66:	2800      	cmp	r0, #0
  29ba68:	d002      	beq.n	29ba70 <_ZN13GSMoviePlayer8setMovieEPKc+0x20>
  29ba6a:	6803      	ldr	r3, [r0, #0]
  29ba6c:	681b      	ldr	r3, [r3, #0]
  29ba6e:	4798      	blx	r3
  29ba70:	bd10      	pop	{r4, pc}
  29ba72:	46c0      	nop			(mov r8, r8)
  29ba74:	000179d8 	.word	0x000179d8
