/* _ZNK6Weapon5isGunEv
 * Weapon::isGun() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47071
 * Address: 0x002c5591  Size: 0x36
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47071
 * Status: analysis listing
 */

002c5590 <_ZNK6Weapon5isGunEv>:
  2c5590:	6b80      	ldr	r0, [r0, #56]
  2c5592:	2805      	cmp	r0, #5
  2c5594:	d015      	beq.n	2c55c2 <_ZNK6Weapon5isGunEv+0x32>
  2c5596:	2803      	cmp	r0, #3
  2c5598:	d013      	beq.n	2c55c2 <_ZNK6Weapon5isGunEv+0x32>
  2c559a:	2807      	cmp	r0, #7
  2c559c:	d011      	beq.n	2c55c2 <_ZNK6Weapon5isGunEv+0x32>
  2c559e:	2808      	cmp	r0, #8
  2c55a0:	d00f      	beq.n	2c55c2 <_ZNK6Weapon5isGunEv+0x32>
  2c55a2:	2806      	cmp	r0, #6
  2c55a4:	d00d      	beq.n	2c55c2 <_ZNK6Weapon5isGunEv+0x32>
  2c55a6:	2809      	cmp	r0, #9
  2c55a8:	d00b      	beq.n	2c55c2 <_ZNK6Weapon5isGunEv+0x32>
  2c55aa:	280a      	cmp	r0, #10
  2c55ac:	d009      	beq.n	2c55c2 <_ZNK6Weapon5isGunEv+0x32>
  2c55ae:	280b      	cmp	r0, #11
  2c55b0:	d007      	beq.n	2c55c2 <_ZNK6Weapon5isGunEv+0x32>
  2c55b2:	280c      	cmp	r0, #12
  2c55b4:	d005      	beq.n	2c55c2 <_ZNK6Weapon5isGunEv+0x32>
  2c55b6:	280d      	cmp	r0, #13
  2c55b8:	d003      	beq.n	2c55c2 <_ZNK6Weapon5isGunEv+0x32>
  2c55ba:	380e      	subs	r0, #14
  2c55bc:	4243      	negs	r3, r0
  2c55be:	4158      	adcs	r0, r3
  2c55c0:	e000      	b.n	2c55c4 <_ZNK6Weapon5isGunEv+0x34>
  2c55c2:	2001      	movs	r0, #1
  2c55c4:	4770      	bx	lr
