/* _ZN11MenuManager10cleanupMapEv
 * MenuManager::cleanupMap()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51844
 * Address: 0x00358025  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager_Map.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51844
 * Status: analysis listing
 */

00358024 <_ZN11MenuManager10cleanupMapEv>:
  358024:	b510      	push	{r4, lr}
  358026:	f763 fd33 	bl	2bba90 <_ZN12TargetMarker11getInstanceEv>
  35802a:	2301      	movs	r3, #1
  35802c:	7403      	strb	r3, [r0, #16]
  35802e:	bd10      	pop	{r4, pc}
