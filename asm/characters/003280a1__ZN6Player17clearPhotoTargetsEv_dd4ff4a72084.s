/* _ZN6Player17clearPhotoTargetsEv
 * Player::clearPhotoTargets()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63971
 * Address: 0x003280a1  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63971
 * Status: analysis listing
 */

003280a0 <_ZN6Player17clearPhotoTargetsEv>:
  3280a0:	4b04      	ldr	r3, [pc, #16]	(3280b4 <_ZN6Player17clearPhotoTargetsEv+0x14>)
  3280a2:	58c2      	ldr	r2, [r0, r3]
  3280a4:	23fc      	movs	r3, #252
  3280a6:	00db      	lsls	r3, r3, #3
  3280a8:	58c1      	ldr	r1, [r0, r3]
  3280aa:	428a      	cmp	r2, r1
  3280ac:	d000      	beq.n	3280b0 <_ZN6Player17clearPhotoTargetsEv+0x10>
  3280ae:	50c2      	str	r2, [r0, r3]
  3280b0:	4770      	bx	lr
  3280b2:	46c0      	nop			(mov r8, r8)
  3280b4:	000007dc 	.word	0x000007dc
