/* _ZN11LevelObject14getBoundingBoxEv
 * LevelObject::getBoundingBox()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65566
 * Address: 0x0029f4d5  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65566
 * Status: analysis listing
 */

0029f4d4 <_ZN11LevelObject14getBoundingBoxEv>:
  29f4d4:	b510      	push	{r4, lr}
  29f4d6:	6900      	ldr	r0, [r0, #16]
  29f4d8:	6803      	ldr	r3, [r0, #0]
  29f4da:	6b5b      	ldr	r3, [r3, #52]
  29f4dc:	4798      	blx	r3
  29f4de:	bd10      	pop	{r4, pc}
