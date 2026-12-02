/* _ZNK11CWalkingHud10isNearShopEv
 * CWalkingHud::isNearShop() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53747
 * Address: 0x002b7e75  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: CWalkingHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53747
 * Status: analysis listing
 */

002b7e74 <_ZNK11CWalkingHud10isNearShopEv>:
  2b7e74:	b510      	push	{r4, lr}
  2b7e76:	6903      	ldr	r3, [r0, #16]
  2b7e78:	6cd8      	ldr	r0, [r3, #76]
  2b7e7a:	6803      	ldr	r3, [r0, #0]
  2b7e7c:	695b      	ldr	r3, [r3, #20]
  2b7e7e:	4798      	blx	r3
  2b7e80:	bd10      	pop	{r4, pc}
