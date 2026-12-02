/* _ZN6Weapon4hideEv
 * Weapon::hide()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58392
 * Address: 0x002c565d  Size: 0x46
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58392
 * Status: analysis listing
 */

002c565c <_ZN6Weapon4hideEv>:
  2c565c:	b510      	push	{r4, lr}
  2c565e:	1c04      	adds	r4, r0, #0
  2c5660:	f7ff ff96 	bl	2c5590 <_ZNK6Weapon5isGunEv>
  2c5664:	2800      	cmp	r0, #0
  2c5666:	d00a      	beq.n	2c567e <_ZN6Weapon4hideEv+0x22>
  2c5668:	6920      	ldr	r0, [r4, #16]
  2c566a:	2100      	movs	r1, #0
  2c566c:	6803      	ldr	r3, [r0, #0]
  2c566e:	6c9b      	ldr	r3, [r3, #72]
  2c5670:	4798      	blx	r3
  2c5672:	1c20      	adds	r0, r4, #0
  2c5674:	f7ff ff84 	bl	2c5580 <_ZNK6Weapon8isDoubleEv>
  2c5678:	2800      	cmp	r0, #0
  2c567a:	d10b      	bne.n	2c5694 <_ZN6Weapon4hideEv+0x38>
  2c567c:	bd10      	pop	{r4, pc}
  2c567e:	1c20      	adds	r0, r4, #0
  2c5680:	f7ff ffae 	bl	2c55e0 <_ZNK6Weapon12isProjectileEv>
  2c5684:	2800      	cmp	r0, #0
  2c5686:	d1ef      	bne.n	2c5668 <_ZN6Weapon4hideEv+0xc>
  2c5688:	1c20      	adds	r0, r4, #0
  2c568a:	f7ff ff4b 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c568e:	2802      	cmp	r0, #2
  2c5690:	d1f4      	bne.n	2c567c <_ZN6Weapon4hideEv+0x20>
  2c5692:	e7e9      	b.n	2c5668 <_ZN6Weapon4hideEv+0xc>
  2c5694:	2394      	movs	r3, #148
  2c5696:	58e0      	ldr	r0, [r4, r3]
  2c5698:	2100      	movs	r1, #0
  2c569a:	6803      	ldr	r3, [r0, #0]
  2c569c:	6c9b      	ldr	r3, [r3, #72]
  2c569e:	4798      	blx	r3
  2c56a0:	e7ec      	b.n	2c567c <_ZN6Weapon4hideEv+0x20>
