/* _ZNK6Weapon11isAutomaticEv
 * Weapon::isAutomatic() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56785
 * Address: 0x002c55c9  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56785
 * Status: analysis listing
 */

002c55c8 <_ZNK6Weapon11isAutomaticEv>:
  2c55c8:	b510      	push	{r4, lr}
  2c55ca:	1c04      	adds	r4, r0, #0
  2c55cc:	f7ff ffe0 	bl	2c5590 <_ZNK6Weapon5isGunEv>
  2c55d0:	2300      	movs	r3, #0
  2c55d2:	2800      	cmp	r0, #0
  2c55d4:	d001      	beq.n	2c55da <_ZNK6Weapon11isAutomaticEv+0x12>
  2c55d6:	23a2      	movs	r3, #162
  2c55d8:	5ce3      	ldrb	r3, [r4, r3]
  2c55da:	1c18      	adds	r0, r3, #0
  2c55dc:	bd10      	pop	{r4, pc}
