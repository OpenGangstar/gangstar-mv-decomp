/* _ZNK6Player9getWeaponEv
 * Player::getWeapon() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61207
 * Address: 0x003284e1  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61207
 * Status: analysis listing
 */

003284e0 <_ZNK6Player9getWeaponEv>:
  3284e0:	b510      	push	{r4, lr}
  3284e2:	4b07      	ldr	r3, [pc, #28]	(328500 <_ZNK6Player9getWeaponEv+0x20>)
  3284e4:	4a07      	ldr	r2, [pc, #28]	(328504 <_ZNK6Player9getWeaponEv+0x24>)
  3284e6:	447b      	add	r3, pc
  3284e8:	589b      	ldr	r3, [r3, r2]
  3284ea:	6802      	ldr	r2, [r0, #0]
  3284ec:	681c      	ldr	r4, [r3, #0]
  3284ee:	2390      	movs	r3, #144
  3284f0:	58d3      	ldr	r3, [r2, r3]
  3284f2:	4798      	blx	r3
  3284f4:	1c01      	adds	r1, r0, #0
  3284f6:	1c20      	adds	r0, r4, #0
  3284f8:	f79f fa36 	bl	2c7968 <_ZNK13WeaponManager16getCurrentWeaponER11WeaponInfos>
  3284fc:	bd10      	pop	{r4, pc}
  3284fe:	46c0      	nop			(mov r8, r8)
  328500:	0034b69e 	.word	0x0034b69e
  328504:	00001224 	.word	0x00001224
