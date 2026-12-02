/* _ZN6Player12cleanDrivingEv
 * Player::cleanDriving()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57111
 * Address: 0x00327561  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57111
 * Status: analysis listing
 */

00327560 <_ZN6Player12cleanDrivingEv>:
  327560:	4a03      	ldr	r2, [pc, #12]	(327570 <_ZN6Player12cleanDrivingEv+0x10>)
  327562:	2300      	movs	r3, #0
  327564:	5483      	strb	r3, [r0, r2]
  327566:	3af7      	subs	r2, #247
  327568:	3aff      	subs	r2, #255
  32756a:	5483      	strb	r3, [r0, r2]
  32756c:	4770      	bx	lr
  32756e:	46c0      	nop			(mov r8, r8)
  327570:	0000064d 	.word	0x0000064d
