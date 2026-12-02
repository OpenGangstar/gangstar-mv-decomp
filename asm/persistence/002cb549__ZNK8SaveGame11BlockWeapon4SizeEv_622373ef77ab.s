/* _ZNK8SaveGame11BlockWeapon4SizeEv
 * SaveGame::BlockWeapon::Size() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52082
 * Address: 0x002cb549  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:SaveGame
 * Source file candidate: SaveGame.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52082
 * Status: analysis listing
 */

002cb548 <_ZNK8SaveGame11BlockWeapon4SizeEv>:
  2cb548:	b510      	push	{r4, lr}
  2cb54a:	f7ff f889 	bl	2ca660 <_ZNK11Persistence5Block4SizeEv>
  2cb54e:	3011      	adds	r0, #17
  2cb550:	bd10      	pop	{r4, pc}
