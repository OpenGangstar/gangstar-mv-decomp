/* _ZN6Weapon17startGrenadeTimerEv
 * Weapon::startGrenadeTimer()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66833
 * Address: 0x002c6069  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66833
 * Status: analysis listing
 */

002c6068 <_ZN6Weapon17startGrenadeTimerEv>:
  2c6068:	b510      	push	{r4, lr}
  2c606a:	1c04      	adds	r4, r0, #0
  2c606c:	f7ff fa5a 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c6070:	280c      	cmp	r0, #12
  2c6072:	d000      	beq.n	2c6076 <_ZN6Weapon17startGrenadeTimerEv+0xe>
  2c6074:	bd10      	pop	{r4, pc}
  2c6076:	2380      	movs	r3, #128
  2c6078:	58e0      	ldr	r0, [r4, r3]
  2c607a:	2800      	cmp	r0, #0
  2c607c:	d0fa      	beq.n	2c6074 <_ZN6Weapon17startGrenadeTimerEv+0xc>
  2c607e:	f7fd fddd 	bl	2c3c3c <_ZN7Grenade10startTimerEv>
  2c6082:	e7f7      	b.n	2c6074 <_ZN6Weapon17startGrenadeTimerEv+0xc>
