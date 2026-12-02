/* _ZNK11LevelObject11GetRotationEv
 * LevelObject::GetRotation() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54600
 * Address: 0x0029f7fd  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54600
 * Status: analysis listing
 */

0029f7fc <_ZNK11LevelObject11GetRotationEv>:
  29f7fc:	b510      	push	{r4, lr}
  29f7fe:	6900      	ldr	r0, [r0, #16]
  29f800:	2398      	movs	r3, #152
  29f802:	6802      	ldr	r2, [r0, #0]
  29f804:	58d3      	ldr	r3, [r2, r3]
  29f806:	4798      	blx	r3
  29f808:	bd10      	pop	{r4, pc}
