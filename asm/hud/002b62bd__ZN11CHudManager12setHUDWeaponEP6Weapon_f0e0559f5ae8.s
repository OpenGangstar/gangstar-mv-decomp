/* _ZN11CHudManager12setHUDWeaponEP6Weapon
 * CHudManager::setHUDWeapon(Weapon*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52650
 * Address: 0x002b62bd  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52650
 * Status: analysis listing
 */

002b62bc <_ZN11CHudManager12setHUDWeaponEP6Weapon>:
  2b62bc:	b510      	push	{r4, lr}
  2b62be:	23d0      	movs	r3, #208
  2b62c0:	58c0      	ldr	r0, [r0, r3]
  2b62c2:	f00a f831 	bl	2c0328 <_ZN14WeaponSelector9setWeaponEP6Weapon>
  2b62c6:	bd10      	pop	{r4, pc}
