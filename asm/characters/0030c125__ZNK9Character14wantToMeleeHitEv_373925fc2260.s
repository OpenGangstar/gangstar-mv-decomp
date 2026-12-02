/* _ZNK9Character14wantToMeleeHitEv
 * Character::wantToMeleeHit() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58825
 * Address: 0x0030c125  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58825
 * Status: analysis listing
 */

0030c124 <_ZNK9Character14wantToMeleeHitEv>:
  30c124:	2387      	movs	r3, #135
  30c126:	00db      	lsls	r3, r3, #3
  30c128:	58c3      	ldr	r3, [r0, r3]
  30c12a:	1c02      	adds	r2, r0, #0
  30c12c:	2001      	movs	r0, #1
  30c12e:	3301      	adds	r3, #1
  30c130:	d104      	bne.n	30c13c <_ZNK9Character14wantToMeleeHitEv+0x18>
  30c132:	4b03      	ldr	r3, [pc, #12]	(30c140 <_ZNK9Character14wantToMeleeHitEv+0x1c>)
  30c134:	58d3      	ldr	r3, [r2, r3]
  30c136:	17d8      	asrs	r0, r3, #31
  30c138:	1ac0      	subs	r0, r0, r3
  30c13a:	0fc0      	lsrs	r0, r0, #31
  30c13c:	4770      	bx	lr
  30c13e:	46c0      	nop			(mov r8, r8)
  30c140:	00000434 	.word	0x00000434
