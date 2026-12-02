/* _ZNK11LevelObject9getHeightEv
 * LevelObject::getHeight() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61273
 * Address: 0x0029f4b9  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61273
 * Status: analysis listing
 */

0029f4b8 <_ZNK11LevelObject9getHeightEv>:
  29f4b8:	b510      	push	{r4, lr}
  29f4ba:	6803      	ldr	r3, [r0, #0]
  29f4bc:	b084      	sub	sp, #16
  29f4be:	ac01      	add	r4, sp, #4
  29f4c0:	1c01      	adds	r1, r0, #0
  29f4c2:	6ddb      	ldr	r3, [r3, #92]
  29f4c4:	1c20      	adds	r0, r4, #0
  29f4c6:	4798      	blx	r3
  29f4c8:	b004      	add	sp, #16
  29f4ca:	68a0      	ldr	r0, [r4, #8]
  29f4cc:	bd10      	pop	{r4, pc}
