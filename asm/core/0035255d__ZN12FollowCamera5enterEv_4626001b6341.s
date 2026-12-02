/* _ZN12FollowCamera5enterEv
 * FollowCamera::enter()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54518
 * Address: 0x0035255d  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FollowCamera
 * Source file candidate: FollowCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54518
 * Status: analysis listing
 */

0035255c <_ZN12FollowCamera5enterEv>:
  35255c:	6843      	ldr	r3, [r0, #4]
  35255e:	2b00      	cmp	r3, #0
  352560:	d002      	beq.n	352568 <_ZN12FollowCamera5enterEv+0xc>
  352562:	4a03      	ldr	r2, [pc, #12]	(352570 <_ZN12FollowCamera5enterEv+0x14>)
  352564:	2101      	movs	r1, #1
  352566:	5499      	strb	r1, [r3, r2]
  352568:	2201      	movs	r2, #1
  35256a:	2320      	movs	r3, #32
  35256c:	54c2      	strb	r2, [r0, r3]
  35256e:	4770      	bx	lr
  352570:	000003d7 	.word	0x000003d7
