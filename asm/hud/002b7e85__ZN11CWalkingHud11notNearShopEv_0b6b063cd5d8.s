/* _ZN11CWalkingHud11notNearShopEv
 * CWalkingHud::notNearShop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54533
 * Address: 0x002b7e85  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: CWalkingHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54533
 * Status: analysis listing
 */

002b7e84 <_ZN11CWalkingHud11notNearShopEv>:
  2b7e84:	b510      	push	{r4, lr}
  2b7e86:	6903      	ldr	r3, [r0, #16]
  2b7e88:	1c04      	adds	r4, r0, #0
  2b7e8a:	6cd8      	ldr	r0, [r3, #76]
  2b7e8c:	6803      	ldr	r3, [r0, #0]
  2b7e8e:	68db      	ldr	r3, [r3, #12]
  2b7e90:	4798      	blx	r3
  2b7e92:	68a2      	ldr	r2, [r4, #8]
  2b7e94:	4b01      	ldr	r3, [pc, #4]	(2b7e9c <_ZN11CWalkingHud11notNearShopEv+0x18>)
  2b7e96:	4013      	ands	r3, r2
  2b7e98:	60a3      	str	r3, [r4, #8]
  2b7e9a:	bd10      	pop	{r4, pc}
  2b7e9c:	fbffffff 	.word	0xfbffffff
