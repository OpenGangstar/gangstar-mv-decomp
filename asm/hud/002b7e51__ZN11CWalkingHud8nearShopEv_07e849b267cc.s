/* _ZN11CWalkingHud8nearShopEv
 * CWalkingHud::nearShop()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61039
 * Address: 0x002b7e51  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: CWalkingHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61039
 * Status: analysis listing
 */

002b7e50 <_ZN11CWalkingHud8nearShopEv>:
  2b7e50:	b510      	push	{r4, lr}
  2b7e52:	6803      	ldr	r3, [r0, #0]
  2b7e54:	1c04      	adds	r4, r0, #0
  2b7e56:	689b      	ldr	r3, [r3, #8]
  2b7e58:	4798      	blx	r3
  2b7e5a:	2800      	cmp	r0, #0
  2b7e5c:	d004      	beq.n	2b7e68 <_ZN11CWalkingHud8nearShopEv+0x18>
  2b7e5e:	6923      	ldr	r3, [r4, #16]
  2b7e60:	6cd8      	ldr	r0, [r3, #76]
  2b7e62:	6803      	ldr	r3, [r0, #0]
  2b7e64:	691b      	ldr	r3, [r3, #16]
  2b7e66:	4798      	blx	r3
  2b7e68:	68a2      	ldr	r2, [r4, #8]
  2b7e6a:	2380      	movs	r3, #128
  2b7e6c:	04db      	lsls	r3, r3, #19
  2b7e6e:	4313      	orrs	r3, r2
  2b7e70:	60a3      	str	r3, [r4, #8]
  2b7e72:	bd10      	pop	{r4, pc}
