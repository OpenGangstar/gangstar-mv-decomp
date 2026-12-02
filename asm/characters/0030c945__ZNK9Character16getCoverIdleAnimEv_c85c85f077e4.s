/* _ZNK9Character16getCoverIdleAnimEv
 * Character::getCoverIdleAnim() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64849
 * Address: 0x0030c945  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64849
 * Status: analysis listing
 */

0030c944 <_ZNK9Character16getCoverIdleAnimEv>:
  30c944:	4b03      	ldr	r3, [pc, #12]	(30c954 <_ZNK9Character16getCoverIdleAnimEv+0x10>)
  30c946:	5cc3      	ldrb	r3, [r0, r3]
  30c948:	2054      	movs	r0, #84
  30c94a:	2b00      	cmp	r3, #0
  30c94c:	d100      	bne.n	30c950 <_ZNK9Character16getCoverIdleAnimEv+0xc>
  30c94e:	2056      	movs	r0, #86
  30c950:	4770      	bx	lr
  30c952:	46c0      	nop			(mov r8, r8)
  30c954:	000003d6 	.word	0x000003d6
