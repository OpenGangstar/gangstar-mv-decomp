/* _ZNK11CHudManager10isNearShopEv
 * CHudManager::isNearShop() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46896
 * Address: 0x002b6769  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46896
 * Status: analysis listing
 */

002b6768 <_ZNK11CHudManager10isNearShopEv>:
  2b6768:	b510      	push	{r4, lr}
  2b676a:	1c04      	adds	r4, r0, #0
  2b676c:	6840      	ldr	r0, [r0, #4]
  2b676e:	6803      	ldr	r3, [r0, #0]
  2b6770:	68db      	ldr	r3, [r3, #12]
  2b6772:	4798      	blx	r3
  2b6774:	1c03      	adds	r3, r0, #0
  2b6776:	2000      	movs	r0, #0
  2b6778:	2b00      	cmp	r3, #0
  2b677a:	d002      	beq.n	2b6782 <_ZNK11CHudManager10isNearShopEv+0x1a>
  2b677c:	6860      	ldr	r0, [r4, #4]
  2b677e:	f001 fb79 	bl	2b7e74 <_ZNK11CWalkingHud10isNearShopEv>
  2b6782:	bd10      	pop	{r4, pc}
