/* _ZN6Player18showWeaponSelectorEv
 * Player::showWeaponSelector()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66980
 * Address: 0x00327a75  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66980
 * Status: analysis listing
 */

00327a74 <_ZN6Player18showWeaponSelectorEv>:
  327a74:	b570      	push	{r4, r5, r6, lr}
  327a76:	4c11      	ldr	r4, [pc, #68]	(327abc <_ZN6Player18showWeaponSelectorEv+0x48>)
  327a78:	1d06      	adds	r6, r0, #4
  327a7a:	1c05      	adds	r5, r0, #0
  327a7c:	1c30      	adds	r0, r6, #0
  327a7e:	447c      	add	r4, pc
  327a80:	f766 fe66 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  327a84:	2800      	cmp	r0, #0
  327a86:	d10c      	bne.n	327aa2 <_ZN6Player18showWeaponSelectorEv+0x2e>
  327a88:	4b0d      	ldr	r3, [pc, #52]	(327ac0 <_ZN6Player18showWeaponSelectorEv+0x4c>)
  327a8a:	682a      	ldr	r2, [r5, #0]
  327a8c:	1c28      	adds	r0, r5, #0
  327a8e:	58e3      	ldr	r3, [r4, r3]
  327a90:	681c      	ldr	r4, [r3, #0]
  327a92:	2390      	movs	r3, #144
  327a94:	58d3      	ldr	r3, [r2, r3]
  327a96:	4798      	blx	r3
  327a98:	1c01      	adds	r1, r0, #0
  327a9a:	1c20      	adds	r0, r4, #0
  327a9c:	f79f ff2e 	bl	2c78fc <_ZN13WeaponManager18showWeaponSelectorER11WeaponInfos>
  327aa0:	bd70      	pop	{r4, r5, r6, pc}
  327aa2:	4b07      	ldr	r3, [pc, #28]	(327ac0 <_ZN6Player18showWeaponSelectorEv+0x4c>)
  327aa4:	1c28      	adds	r0, r5, #0
  327aa6:	58e3      	ldr	r3, [r4, r3]
  327aa8:	681c      	ldr	r4, [r3, #0]
  327aaa:	682b      	ldr	r3, [r5, #0]
  327aac:	6c9b      	ldr	r3, [r3, #72]
  327aae:	4798      	blx	r3
  327ab0:	1c31      	adds	r1, r6, #0
  327ab2:	1c02      	adds	r2, r0, #0
  327ab4:	1c20      	adds	r0, r4, #0
  327ab6:	f7a0 f85f 	bl	2c7b78 <_ZN13WeaponManager25isWeaponUsableFromVehicleER9CharacterP6Weapon>
  327aba:	e7f1      	b.n	327aa0 <_ZN6Player18showWeaponSelectorEv+0x2c>
  327abc:	0034c106 	.word	0x0034c106
  327ac0:	00001224 	.word	0x00001224
