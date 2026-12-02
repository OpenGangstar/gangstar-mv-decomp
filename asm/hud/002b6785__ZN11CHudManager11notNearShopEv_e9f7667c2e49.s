/* _ZN11CHudManager11notNearShopEv
 * CHudManager::notNearShop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64907
 * Address: 0x002b6785  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64907
 * Status: analysis listing
 */

002b6784 <_ZN11CHudManager11notNearShopEv>:
  2b6784:	b510      	push	{r4, lr}
  2b6786:	1c04      	adds	r4, r0, #0
  2b6788:	6840      	ldr	r0, [r0, #4]
  2b678a:	6803      	ldr	r3, [r0, #0]
  2b678c:	68db      	ldr	r3, [r3, #12]
  2b678e:	4798      	blx	r3
  2b6790:	2800      	cmp	r0, #0
  2b6792:	d002      	beq.n	2b679a <_ZN11CHudManager11notNearShopEv+0x16>
  2b6794:	6860      	ldr	r0, [r4, #4]
  2b6796:	f001 fb75 	bl	2b7e84 <_ZN11CWalkingHud11notNearShopEv>
  2b679a:	bd10      	pop	{r4, pc}
