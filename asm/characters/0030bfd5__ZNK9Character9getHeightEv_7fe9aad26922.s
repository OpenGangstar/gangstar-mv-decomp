/* _ZNK9Character9getHeightEv
 * Character::getHeight() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58726
 * Address: 0x0030bfd5  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58726
 * Status: analysis listing
 */

0030bfd4 <_ZNK9Character9getHeightEv>:
  30bfd4:	b510      	push	{r4, lr}
  30bfd6:	6803      	ldr	r3, [r0, #0]
  30bfd8:	b084      	sub	sp, #16
  30bfda:	ac01      	add	r4, sp, #4
  30bfdc:	1c01      	adds	r1, r0, #0
  30bfde:	6ddb      	ldr	r3, [r3, #92]
  30bfe0:	1c20      	adds	r0, r4, #0
  30bfe2:	4798      	blx	r3
  30bfe4:	b004      	add	sp, #16
  30bfe6:	68a0      	ldr	r0, [r4, #8]
  30bfe8:	bd10      	pop	{r4, pc}
