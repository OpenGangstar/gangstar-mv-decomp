/* _ZN13GSMoviePlayerD1Ev
 * GSMoviePlayer::~GSMoviePlayer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67007
 * Address: 0x0029ba1d  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMoviePlayer
 * Source file candidate: GSMoviePlayer.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67007
 * Status: analysis listing
 */

0029ba1c <_ZN13GSMoviePlayerD1Ev>:
  29ba1c:	4b03      	ldr	r3, [pc, #12]	(29ba2c <_ZN13GSMoviePlayerD1Ev+0x10>)
  29ba1e:	4a04      	ldr	r2, [pc, #16]	(29ba30 <_ZN13GSMoviePlayerD1Ev+0x14>)
  29ba20:	447b      	add	r3, pc
  29ba22:	589a      	ldr	r2, [r3, r2]
  29ba24:	3208      	adds	r2, #8
  29ba26:	6002      	str	r2, [r0, #0]
  29ba28:	4770      	bx	lr
  29ba2a:	46c0      	nop			(mov r8, r8)
  29ba2c:	003d8164 	.word	0x003d8164
  29ba30:	00000a94 	.word	0x00000a94
