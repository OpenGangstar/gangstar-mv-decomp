/* _ZN13WeaponManager10swapWeaponER9CharacterR11WeaponInfos
 * WeaponManager::swapWeapon(Character&, WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70434
 * Address: 0x002c7db5  Size: 0x98
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70434
 * Status: analysis listing
 */

002c7db4 <_ZN13WeaponManager10swapWeaponER9CharacterR11WeaponInfos>:
  2c7db4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c7db6:	4647      	mov	r7, r8
  2c7db8:	b480      	push	{r7}
  2c7dba:	6ed3      	ldr	r3, [r2, #108]
  2c7dbc:	4d21      	ldr	r5, [pc, #132]	(2c7e44 <_ZN13WeaponManager10swapWeaponER9CharacterR11WeaponInfos+0x90>)
  2c7dbe:	1c16      	adds	r6, r2, #0
  2c7dc0:	009b      	lsls	r3, r3, #2
  2c7dc2:	589c      	ldr	r4, [r3, r2]
  2c7dc4:	4680      	mov	r8, r0
  2c7dc6:	1c0f      	adds	r7, r1, #0
  2c7dc8:	1c22      	adds	r2, r4, #0
  2c7dca:	f7ff ffeb 	bl	2c7da4 <_ZN13WeaponManager11setRHWeaponER9CharacterP6Weapon>
  2c7dce:	1c20      	adds	r0, r4, #0
  2c7dd0:	447d      	add	r5, pc
  2c7dd2:	f7fd fba7 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c7dd6:	280b      	cmp	r0, #11
  2c7dd8:	d026      	beq.n	2c7e28 <_ZN13WeaponManager10swapWeaponER9CharacterR11WeaponInfos+0x74>
  2c7dda:	1c20      	adds	r0, r4, #0
  2c7ddc:	f7fd fbd0 	bl	2c5580 <_ZNK6Weapon8isDoubleEv>
  2c7de0:	2800      	cmp	r0, #0
  2c7de2:	d109      	bne.n	2c7df8 <_ZN13WeaponManager10swapWeaponER9CharacterR11WeaponInfos+0x44>
  2c7de4:	4918      	ldr	r1, [pc, #96]	(2c7e48 <_ZN13WeaponManager10swapWeaponER9CharacterR11WeaponInfos+0x94>)
  2c7de6:	6938      	ldr	r0, [r7, #16]
  2c7de8:	1869      	adds	r1, r5, r1
  2c7dea:	f122 fc83 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  2c7dee:	2800      	cmp	r0, #0
  2c7df0:	d002      	beq.n	2c7df8 <_ZN13WeaponManager10swapWeaponER9CharacterR11WeaponInfos+0x44>
  2c7df2:	6803      	ldr	r3, [r0, #0]
  2c7df4:	6e5b      	ldr	r3, [r3, #100]
  2c7df6:	4798      	blx	r3
  2c7df8:	1c20      	adds	r0, r4, #0
  2c7dfa:	f7fd fbc1 	bl	2c5580 <_ZNK6Weapon8isDoubleEv>
  2c7dfe:	2800      	cmp	r0, #0
  2c7e00:	d007      	beq.n	2c7e12 <_ZN13WeaponManager10swapWeaponER9CharacterR11WeaponInfos+0x5e>
  2c7e02:	4640      	mov	r0, r8
  2c7e04:	1c39      	adds	r1, r7, #0
  2c7e06:	1c22      	adds	r2, r4, #0
  2c7e08:	f7ff ffc4 	bl	2c7d94 <_ZN13WeaponManager11setLHWeaponER9CharacterP6Weapon>
  2c7e0c:	bc04      	pop	{r2}
  2c7e0e:	4690      	mov	r8, r2
  2c7e10:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c7e12:	1c20      	adds	r0, r4, #0
  2c7e14:	f7fd fbb8 	bl	2c5588 <_ZNK6Weapon11isTwoHandedEv>
  2c7e18:	2800      	cmp	r0, #0
  2c7e1a:	d1f2      	bne.n	2c7e02 <_ZN13WeaponManager10swapWeaponER9CharacterR11WeaponInfos+0x4e>
  2c7e1c:	1c20      	adds	r0, r4, #0
  2c7e1e:	f7fd fb81 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c7e22:	2801      	cmp	r0, #1
  2c7e24:	d1f2      	bne.n	2c7e0c <_ZN13WeaponManager10swapWeaponER9CharacterR11WeaponInfos+0x58>
  2c7e26:	e7ec      	b.n	2c7e02 <_ZN13WeaponManager10swapWeaponER9CharacterR11WeaponInfos+0x4e>
  2c7e28:	1c20      	adds	r0, r4, #0
  2c7e2a:	f7fd fb83 	bl	2c5534 <_ZNK6Weapon7getClipEv>
  2c7e2e:	2801      	cmp	r0, #1
  2c7e30:	d1d3      	bne.n	2c7dda <_ZN13WeaponManager10swapWeaponER9CharacterR11WeaponInfos+0x26>
  2c7e32:	6fe3      	ldr	r3, [r4, #124]
  2c7e34:	2b00      	cmp	r3, #0
  2c7e36:	d1d0      	bne.n	2c7dda <_ZN13WeaponManager10swapWeaponER9CharacterR11WeaponInfos+0x26>
  2c7e38:	1c20      	adds	r0, r4, #0
  2c7e3a:	1c31      	adds	r1, r6, #0
  2c7e3c:	f7fd fdb0 	bl	2c59a0 <_ZN6Weapon12reloadRocketEP11WeaponInfos>
  2c7e40:	e7cb      	b.n	2c7dda <_ZN13WeaponManager10swapWeaponER9CharacterR11WeaponInfos+0x26>
  2c7e42:	46c0      	nop			(mov r8, r8)
  2c7e44:	003abdb4 	.word	0x003abdb4
  2c7e48:	fff46bdc 	.word	0xfff46bdc
