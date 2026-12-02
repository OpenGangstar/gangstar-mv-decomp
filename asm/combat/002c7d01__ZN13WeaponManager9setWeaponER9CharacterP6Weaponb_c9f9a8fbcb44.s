/* _ZN13WeaponManager9setWeaponER9CharacterP6Weaponb
 * WeaponManager::setWeapon(Character&, Weapon*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62191
 * Address: 0x002c7d01  Size: 0x94
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62191
 * Status: analysis listing
 */

002c7d00 <_ZN13WeaponManager9setWeaponER9CharacterP6Weaponb>:
  2c7d00:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2c7d02:	4c21      	ldr	r4, [pc, #132]	(2c7d88 <_ZN13WeaponManager9setWeaponER9CharacterP6Weaponb+0x88>)
  2c7d04:	1c0e      	adds	r6, r1, #0
  2c7d06:	1c15      	adds	r5, r2, #0
  2c7d08:	447c      	add	r4, pc
  2c7d0a:	2b00      	cmp	r3, #0
  2c7d0c:	d12d      	bne.n	2c7d6a <_ZN13WeaponManager9setWeaponER9CharacterP6Weaponb+0x6a>
  2c7d0e:	4b1f      	ldr	r3, [pc, #124]	(2c7d8c <_ZN13WeaponManager9setWeaponER9CharacterP6Weaponb+0x8c>)
  2c7d10:	6917      	ldr	r7, [r2, #16]
  2c7d12:	18e4      	adds	r4, r4, r3
  2c7d14:	f7ba fb78 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c7d18:	1c21      	adds	r1, r4, #0
  2c7d1a:	6930      	ldr	r0, [r6, #16]
  2c7d1c:	f122 fcea 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  2c7d20:	1e04      	subs	r4, r0, #0
  2c7d22:	d01a      	beq.n	2c7d5a <_ZN13WeaponManager9setWeaponER9CharacterP6Weaponb+0x5a>
  2c7d24:	692e      	ldr	r6, [r5, #16]
  2c7d26:	2e00      	cmp	r6, #0
  2c7d28:	d019      	beq.n	2c7d5e <_ZN13WeaponManager9setWeaponER9CharacterP6Weaponb+0x5e>
  2c7d2a:	6823      	ldr	r3, [r4, #0]
  2c7d2c:	1c20      	adds	r0, r4, #0
  2c7d2e:	6e5b      	ldr	r3, [r3, #100]
  2c7d30:	4798      	blx	r3
  2c7d32:	1c28      	adds	r0, r5, #0
  2c7d34:	f7fd fbf6 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c7d38:	2801      	cmp	r0, #1
  2c7d3a:	d00e      	beq.n	2c7d5a <_ZN13WeaponManager9setWeaponER9CharacterP6Weaponb+0x5a>
  2c7d3c:	6823      	ldr	r3, [r4, #0]
  2c7d3e:	1c20      	adds	r0, r4, #0
  2c7d40:	1c39      	adds	r1, r7, #0
  2c7d42:	6ddb      	ldr	r3, [r3, #92]
  2c7d44:	4798      	blx	r3
  2c7d46:	6823      	ldr	r3, [r4, #0]
  2c7d48:	1c20      	adds	r0, r4, #0
  2c7d4a:	2101      	movs	r1, #1
  2c7d4c:	6c9b      	ldr	r3, [r3, #72]
  2c7d4e:	4798      	blx	r3
  2c7d50:	6833      	ldr	r3, [r6, #0]
  2c7d52:	1c30      	adds	r0, r6, #0
  2c7d54:	2101      	movs	r1, #1
  2c7d56:	6c9b      	ldr	r3, [r3, #72]
  2c7d58:	4798      	blx	r3
  2c7d5a:	1c38      	adds	r0, r7, #0
  2c7d5c:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2c7d5e:	1c28      	adds	r0, r5, #0
  2c7d60:	f7fd fbe0 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c7d64:	2801      	cmp	r0, #1
  2c7d66:	d1f8      	bne.n	2c7d5a <_ZN13WeaponManager9setWeaponER9CharacterP6Weaponb+0x5a>
  2c7d68:	e7df      	b.n	2c7d2a <_ZN13WeaponManager9setWeaponER9CharacterP6Weaponb+0x2a>
  2c7d6a:	1c10      	adds	r0, r2, #0
  2c7d6c:	f7fd fc08 	bl	2c5580 <_ZNK6Weapon8isDoubleEv>
  2c7d70:	2800      	cmp	r0, #0
  2c7d72:	d103      	bne.n	2c7d7c <_ZN13WeaponManager9setWeaponER9CharacterP6Weaponb+0x7c>
  2c7d74:	4b06      	ldr	r3, [pc, #24]	(2c7d90 <_ZN13WeaponManager9setWeaponER9CharacterP6Weaponb+0x90>)
  2c7d76:	2700      	movs	r7, #0
  2c7d78:	18e4      	adds	r4, r4, r3
  2c7d7a:	e7cb      	b.n	2c7d14 <_ZN13WeaponManager9setWeaponER9CharacterP6Weaponb+0x14>
  2c7d7c:	2394      	movs	r3, #148
  2c7d7e:	58ef      	ldr	r7, [r5, r3]
  2c7d80:	4b03      	ldr	r3, [pc, #12]	(2c7d90 <_ZN13WeaponManager9setWeaponER9CharacterP6Weaponb+0x90>)
  2c7d82:	18e4      	adds	r4, r4, r3
  2c7d84:	e7c6      	b.n	2c7d14 <_ZN13WeaponManager9setWeaponER9CharacterP6Weaponb+0x14>
  2c7d86:	46c0      	nop			(mov r8, r8)
  2c7d88:	003abe7c 	.word	0x003abe7c
  2c7d8c:	fff46bec 	.word	0xfff46bec
  2c7d90:	fff46bdc 	.word	0xfff46bdc
