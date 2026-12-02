/* _ZN13GSMoviePlayerC1Ev
 * GSMoviePlayer::GSMoviePlayer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56392
 * Address: 0x0029b9e1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMoviePlayer
 * Source file candidate: GSMoviePlayer.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56392
 * Status: analysis listing
 */

0029b9e0 <_ZN13GSMoviePlayerC1Ev>:
  29b9e0:	4b06      	ldr	r3, [pc, #24]	(29b9fc <_ZN13GSMoviePlayerC1Ev+0x1c>)
  29b9e2:	4a07      	ldr	r2, [pc, #28]	(29ba00 <_ZN13GSMoviePlayerC1Ev+0x20>)
  29b9e4:	447b      	add	r3, pc
  29b9e6:	589a      	ldr	r2, [r3, r2]
  29b9e8:	2300      	movs	r3, #0
  29b9ea:	6043      	str	r3, [r0, #4]
  29b9ec:	3208      	adds	r2, #8
  29b9ee:	6002      	str	r2, [r0, #0]
  29b9f0:	6083      	str	r3, [r0, #8]
  29b9f2:	7303      	strb	r3, [r0, #12]
  29b9f4:	7343      	strb	r3, [r0, #13]
  29b9f6:	6103      	str	r3, [r0, #16]
  29b9f8:	4770      	bx	lr
  29b9fa:	46c0      	nop			(mov r8, r8)
  29b9fc:	003d81a0 	.word	0x003d81a0
  29ba00:	000009b4 	.word	0x000009b4
