/* _ZN9Character14getBoundingBoxEv
 * Character::getBoundingBox()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52972
 * Address: 0x0030c01d  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52972
 * Status: analysis listing
 */

0030c01c <_ZN9Character14getBoundingBoxEv>:
  30c01c:	b510      	push	{r4, lr}
  30c01e:	6802      	ldr	r2, [r0, #0]
  30c020:	2398      	movs	r3, #152
  30c022:	58d3      	ldr	r3, [r2, r3]
  30c024:	4798      	blx	r3
  30c026:	6803      	ldr	r3, [r0, #0]
  30c028:	6b5b      	ldr	r3, [r3, #52]
  30c02a:	4798      	blx	r3
  30c02c:	bd10      	pop	{r4, pc}
