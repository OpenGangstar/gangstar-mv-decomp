/* _ZN17GameObjectManager20ConnectTeleportNodesEv
 * GameObjectManager::ConnectTeleportNodes()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70091
 * Address: 0x0029e4e5  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70091
 * Status: analysis listing
 */

0029e4e4 <_ZN17GameObjectManager20ConnectTeleportNodesEv>:
  29e4e4:	b510      	push	{r4, lr}
  29e4e6:	f091 f8bd 	bl	32f664 <_ZN8Teleport15PairUpTeleportsEv>
  29e4ea:	bd10      	pop	{r4, pc}
