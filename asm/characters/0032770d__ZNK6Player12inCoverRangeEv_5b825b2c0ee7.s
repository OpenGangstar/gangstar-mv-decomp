/* _ZNK6Player12inCoverRangeEv
 * Player::inCoverRange() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63470
 * Address: 0x0032770d  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63470
 * Status: analysis listing
 */

0032770c <_ZNK6Player12inCoverRangeEv>:
  32770c:	4b02      	ldr	r3, [pc, #8]	(327718 <_ZNK6Player12inCoverRangeEv+0xc>)
  32770e:	58c0      	ldr	r0, [r0, r3]
  327710:	3804      	subs	r0, #4
  327712:	1e43      	subs	r3, r0, #1
  327714:	4198      	sbcs	r0, r3
  327716:	4770      	bx	lr
  327718:	0000079c 	.word	0x0000079c
