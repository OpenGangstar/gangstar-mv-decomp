/* _ZN9Character13stopForObjectEv
 * Character::stopForObject()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52520
 * Address: 0x0030c8c9  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52520
 * Status: analysis listing
 */

0030c8c8 <_ZN9Character13stopForObjectEv>:
  30c8c8:	b510      	push	{r4, lr}
  30c8ca:	6802      	ldr	r2, [r0, #0]
  30c8cc:	23e4      	movs	r3, #228
  30c8ce:	21fe      	movs	r1, #254
  30c8d0:	58d3      	ldr	r3, [r2, r3]
  30c8d2:	0589      	lsls	r1, r1, #22
  30c8d4:	4798      	blx	r3
  30c8d6:	bd10      	pop	{r4, pc}
