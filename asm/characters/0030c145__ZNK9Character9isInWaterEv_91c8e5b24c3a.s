/* _ZNK9Character9isInWaterEv
 * Character::isInWater() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54281
 * Address: 0x0030c145  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54281
 * Status: analysis listing
 */

0030c144 <_ZNK9Character9isInWaterEv>:
  30c144:	6982      	ldr	r2, [r0, #24]
  30c146:	4b05      	ldr	r3, [pc, #20]	(30c15c <_ZNK9Character9isInWaterEv+0x18>)
  30c148:	6b12      	ldr	r2, [r2, #48]
  30c14a:	447b      	add	r3, pc
  30c14c:	8810      	ldrh	r0, [r2, #0]
  30c14e:	4a04      	ldr	r2, [pc, #16]	(30c160 <_ZNK9Character9isInWaterEv+0x1c>)
  30c150:	589b      	ldr	r3, [r3, r2]
  30c152:	681b      	ldr	r3, [r3, #0]
  30c154:	1ac0      	subs	r0, r0, r3
  30c156:	4243      	negs	r3, r0
  30c158:	4158      	adcs	r0, r3
  30c15a:	4770      	bx	lr
  30c15c:	00367a3a 	.word	0x00367a3a
  30c160:	000033a4 	.word	0x000033a4
