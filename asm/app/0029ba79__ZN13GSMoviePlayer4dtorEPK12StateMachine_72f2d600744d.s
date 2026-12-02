/* _ZN13GSMoviePlayer4dtorEPK12StateMachine
 * GSMoviePlayer::dtor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52978
 * Address: 0x0029ba79  Size: 0x2e
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSMoviePlayer
 * Source file candidate: GSMoviePlayer.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52978
 * Status: analysis listing
 */

0029ba78 <_ZN13GSMoviePlayer4dtorEPK12StateMachine>:
  29ba78:	b510      	push	{r4, lr}
  29ba7a:	1c04      	adds	r4, r0, #0
  29ba7c:	f0ba fa2e 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  29ba80:	2201      	movs	r2, #1
  29ba82:	2300      	movs	r3, #0
  29ba84:	2112      	movs	r1, #18
  29ba86:	4252      	negs	r2, r2
  29ba88:	f0b9 fbf4 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  29ba8c:	6863      	ldr	r3, [r4, #4]
  29ba8e:	2b00      	cmp	r3, #0
  29ba90:	d005      	beq.n	29ba9e <_ZN13GSMoviePlayer4dtorEPK12StateMachine+0x26>
  29ba92:	68a0      	ldr	r0, [r4, #8]
  29ba94:	2800      	cmp	r0, #0
  29ba96:	d002      	beq.n	29ba9e <_ZN13GSMoviePlayer4dtorEPK12StateMachine+0x26>
  29ba98:	6803      	ldr	r3, [r0, #0]
  29ba9a:	689b      	ldr	r3, [r3, #8]
  29ba9c:	4798      	blx	r3
  29ba9e:	2300      	movs	r3, #0
  29baa0:	60a3      	str	r3, [r4, #8]
  29baa2:	6063      	str	r3, [r4, #4]
  29baa4:	bd10      	pop	{r4, pc}
