/* _ZN13GSMoviePlayerC2Ev
 * GSMoviePlayer::GSMoviePlayer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53693
 * Address: 0x0029b9bd  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMoviePlayer
 * Source file candidate: GSMoviePlayer.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53693
 * Status: analysis listing
 */

0029b9bc <_ZN13GSMoviePlayerC2Ev>:
  29b9bc:	4b06      	ldr	r3, [pc, #24]	(29b9d8 <_ZN13GSMoviePlayerC2Ev+0x1c>)
  29b9be:	4a07      	ldr	r2, [pc, #28]	(29b9dc <_ZN13GSMoviePlayerC2Ev+0x20>)
  29b9c0:	447b      	add	r3, pc
  29b9c2:	589a      	ldr	r2, [r3, r2]
  29b9c4:	2300      	movs	r3, #0
  29b9c6:	6043      	str	r3, [r0, #4]
  29b9c8:	3208      	adds	r2, #8
  29b9ca:	6002      	str	r2, [r0, #0]
  29b9cc:	6083      	str	r3, [r0, #8]
  29b9ce:	7303      	strb	r3, [r0, #12]
  29b9d0:	7343      	strb	r3, [r0, #13]
  29b9d2:	6103      	str	r3, [r0, #16]
  29b9d4:	4770      	bx	lr
  29b9d6:	46c0      	nop			(mov r8, r8)
  29b9d8:	003d81c4 	.word	0x003d81c4
  29b9dc:	000009b4 	.word	0x000009b4
