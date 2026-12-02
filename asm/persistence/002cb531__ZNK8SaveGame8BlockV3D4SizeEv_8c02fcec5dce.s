/* _ZNK8SaveGame8BlockV3D4SizeEv
 * SaveGame::BlockV3D::Size() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61710
 * Address: 0x002cb531  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: SaveGame.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61710
 * Status: analysis listing
 */

002cb530 <_ZNK8SaveGame8BlockV3D4SizeEv>:
  2cb530:	b510      	push	{r4, lr}
  2cb532:	f7ff f895 	bl	2ca660 <_ZNK11Persistence5Block4SizeEv>
  2cb536:	300c      	adds	r0, #12
  2cb538:	bd10      	pop	{r4, pc}
