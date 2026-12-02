/* _ZNK6Weapon23getSecondWeaponPositionEv
 * Weapon::getSecondWeaponPosition() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58173
 * Address: 0x002c5b3d  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58173
 * Status: analysis listing
 */

002c5b3c <_ZNK6Weapon23getSecondWeaponPositionEv>:
  2c5b3c:	b510      	push	{r4, lr}
  2c5b3e:	2394      	movs	r3, #148
  2c5b40:	1c04      	adds	r4, r0, #0
  2c5b42:	58c9      	ldr	r1, [r1, r3]
  2c5b44:	f123 fd2c 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  2c5b48:	1c20      	adds	r0, r4, #0
  2c5b4a:	bd10      	pop	{r4, pc}
