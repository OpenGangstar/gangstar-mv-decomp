/* _ZN6Weapon4showEv
 * Weapon::show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55548
 * Address: 0x002c5611  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55548
 * Status: analysis listing
 */

002c5610 <_ZN6Weapon4showEv>:
  2c5610:	b510      	push	{r4, lr}
  2c5612:	8883      	ldrh	r3, [r0, #4]
  2c5614:	1c04      	adds	r4, r0, #0
  2c5616:	079a      	lsls	r2, r3, #30
  2c5618:	d400      	bmi.n	2c561c <_ZN6Weapon4showEv+0xc>
  2c561a:	bd10      	pop	{r4, pc}
  2c561c:	f7ff ffb8 	bl	2c5590 <_ZNK6Weapon5isGunEv>
  2c5620:	2800      	cmp	r0, #0
  2c5622:	d010      	beq.n	2c5646 <_ZN6Weapon4showEv+0x36>
  2c5624:	6920      	ldr	r0, [r4, #16]
  2c5626:	2101      	movs	r1, #1
  2c5628:	6803      	ldr	r3, [r0, #0]
  2c562a:	6c9b      	ldr	r3, [r3, #72]
  2c562c:	4798      	blx	r3
  2c562e:	1c20      	adds	r0, r4, #0
  2c5630:	f7ff ffa6 	bl	2c5580 <_ZNK6Weapon8isDoubleEv>
  2c5634:	2800      	cmp	r0, #0
  2c5636:	d0f0      	beq.n	2c561a <_ZN6Weapon4showEv+0xa>
  2c5638:	2394      	movs	r3, #148
  2c563a:	58e0      	ldr	r0, [r4, r3]
  2c563c:	2101      	movs	r1, #1
  2c563e:	6803      	ldr	r3, [r0, #0]
  2c5640:	6c9b      	ldr	r3, [r3, #72]
  2c5642:	4798      	blx	r3
  2c5644:	e7e9      	b.n	2c561a <_ZN6Weapon4showEv+0xa>
  2c5646:	1c20      	adds	r0, r4, #0
  2c5648:	f7ff ffca 	bl	2c55e0 <_ZNK6Weapon12isProjectileEv>
  2c564c:	2800      	cmp	r0, #0
  2c564e:	d1e9      	bne.n	2c5624 <_ZN6Weapon4showEv+0x14>
  2c5650:	1c20      	adds	r0, r4, #0
  2c5652:	f7ff ff67 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c5656:	2802      	cmp	r0, #2
  2c5658:	d1df      	bne.n	2c561a <_ZN6Weapon4showEv+0xa>
  2c565a:	e7e3      	b.n	2c5624 <_ZN6Weapon4showEv+0x14>
