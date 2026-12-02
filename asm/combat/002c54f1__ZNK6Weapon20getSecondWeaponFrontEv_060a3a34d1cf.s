/* _ZNK6Weapon20getSecondWeaponFrontEv
 * Weapon::getSecondWeaponFront() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65827
 * Address: 0x002c54f1  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65827
 * Status: analysis listing
 */

002c54f0 <_ZNK6Weapon20getSecondWeaponFrontEv>:
  2c54f0:	b510      	push	{r4, lr}
  2c54f2:	2394      	movs	r3, #148
  2c54f4:	1c04      	adds	r4, r0, #0
  2c54f6:	58c8      	ldr	r0, [r1, r3]
  2c54f8:	6803      	ldr	r3, [r0, #0]
  2c54fa:	6b9b      	ldr	r3, [r3, #56]
  2c54fc:	4798      	blx	r3
  2c54fe:	6842      	ldr	r2, [r0, #4]
  2c5500:	6883      	ldr	r3, [r0, #8]
  2c5502:	6801      	ldr	r1, [r0, #0]
  2c5504:	1c20      	adds	r0, r4, #0
  2c5506:	6062      	str	r2, [r4, #4]
  2c5508:	6021      	str	r1, [r4, #0]
  2c550a:	60a3      	str	r3, [r4, #8]
  2c550c:	bd10      	pop	{r4, pc}
