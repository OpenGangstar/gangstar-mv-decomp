/* _ZNK8SaveGame9BlockAmmo4SizeEv
 * SaveGame::BlockAmmo::Size() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58495
 * Address: 0x002cb53d  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: SaveGame.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58495
 * Status: analysis listing
 */

002cb53c <_ZNK8SaveGame9BlockAmmo4SizeEv>:
  2cb53c:	b510      	push	{r4, lr}
  2cb53e:	f7ff f88f 	bl	2ca660 <_ZNK11Persistence5Block4SizeEv>
  2cb542:	300c      	adds	r0, #12
  2cb544:	bd10      	pop	{r4, pc}
