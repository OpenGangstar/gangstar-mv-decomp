/* _ZN13GSMoviePlayerD2Ev
 * GSMoviePlayer::~GSMoviePlayer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56926
 * Address: 0x0029ba05  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMoviePlayer
 * Source file candidate: GSMoviePlayer.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56926
 * Status: analysis listing
 */

0029ba04 <_ZN13GSMoviePlayerD2Ev>:
  29ba04:	4b03      	ldr	r3, [pc, #12]	(29ba14 <_ZN13GSMoviePlayerD2Ev+0x10>)
  29ba06:	4a04      	ldr	r2, [pc, #16]	(29ba18 <_ZN13GSMoviePlayerD2Ev+0x14>)
  29ba08:	447b      	add	r3, pc
  29ba0a:	589a      	ldr	r2, [r3, r2]
  29ba0c:	3208      	adds	r2, #8
  29ba0e:	6002      	str	r2, [r0, #0]
  29ba10:	4770      	bx	lr
  29ba12:	46c0      	nop			(mov r8, r8)
  29ba14:	003d817c 	.word	0x003d817c
  29ba18:	00000a94 	.word	0x00000a94
