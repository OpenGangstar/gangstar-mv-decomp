/* _ZN13WeaponManager12createWeaponEi
 * WeaponManager::createWeapon(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69205
 * Address: 0x002c7c6d  Size: 0x94
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69205
 * Status: analysis listing
 */

002c7c6c <_ZN13WeaponManager12createWeaponEi>:
  2c7c6c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2c7c6e:	4c20      	ldr	r4, [pc, #128]	(2c7cf0 <_ZN13WeaponManager12createWeaponEi+0x84>)
  2c7c70:	3801      	subs	r0, #1
  2c7c72:	447c      	add	r4, pc
  2c7c74:	280e      	cmp	r0, #14
  2c7c76:	d839      	bhi.n	2c7cec <_ZN13WeaponManager12createWeaponEi+0x80>
  2c7c78:	4b1e      	ldr	r3, [pc, #120]	(2c7cf4 <_ZN13WeaponManager12createWeaponEi+0x88>)
  2c7c7a:	0080      	lsls	r0, r0, #2
  2c7c7c:	18e3      	adds	r3, r4, r3
  2c7c7e:	1818      	adds	r0, r3, r0
  2c7c80:	6841      	ldr	r1, [r0, #4]
  2c7c82:	2900      	cmp	r1, #0
  2c7c84:	db32      	blt.n	2c7cec <_ZN13WeaponManager12createWeaponEi+0x80>
  2c7c86:	4b1c      	ldr	r3, [pc, #112]	(2c7cf8 <_ZN13WeaponManager12createWeaponEi+0x8c>)
  2c7c88:	58e3      	ldr	r3, [r4, r3]
  2c7c8a:	681f      	ldr	r7, [r3, #0]
  2c7c8c:	1c38      	adds	r0, r7, #0
  2c7c8e:	f7d7 f88f 	bl	29edb0 <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi>
  2c7c92:	1e05      	subs	r5, r0, #0
  2c7c94:	d028      	beq.n	2c7ce8 <_ZN13WeaponManager12createWeaponEi+0x7c>
  2c7c96:	6928      	ldr	r0, [r5, #16]
  2c7c98:	2800      	cmp	r0, #0
  2c7c9a:	d01d      	beq.n	2c7cd8 <_ZN13WeaponManager12createWeaponEi+0x6c>
  2c7c9c:	f121 fc2a 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  2c7ca0:	6802      	ldr	r2, [r0, #0]
  2c7ca2:	4282      	cmp	r2, r0
  2c7ca4:	d013      	beq.n	2c7cce <_ZN13WeaponManager12createWeaponEi+0x62>
  2c7ca6:	1c13      	adds	r3, r2, #0
  2c7ca8:	681b      	ldr	r3, [r3, #0]
  2c7caa:	4298      	cmp	r0, r3
  2c7cac:	d1fc      	bne.n	2c7ca8 <_ZN13WeaponManager12createWeaponEi+0x3c>
  2c7cae:	6890      	ldr	r0, [r2, #8]
  2c7cb0:	6803      	ldr	r3, [r0, #0]
  2c7cb2:	6c5b      	ldr	r3, [r3, #68]
  2c7cb4:	4798      	blx	r3
  2c7cb6:	1e06      	subs	r6, r0, #0
  2c7cb8:	d009      	beq.n	2c7cce <_ZN13WeaponManager12createWeaponEi+0x62>
  2c7cba:	6833      	ldr	r3, [r6, #0]
  2c7cbc:	6931      	ldr	r1, [r6, #16]
  2c7cbe:	1c30      	adds	r0, r6, #0
  2c7cc0:	68db      	ldr	r3, [r3, #12]
  2c7cc2:	4798      	blx	r3
  2c7cc4:	6833      	ldr	r3, [r6, #0]
  2c7cc6:	1c30      	adds	r0, r6, #0
  2c7cc8:	2100      	movs	r1, #0
  2c7cca:	6c9b      	ldr	r3, [r3, #72]
  2c7ccc:	4798      	blx	r3
  2c7cce:	6928      	ldr	r0, [r5, #16]
  2c7cd0:	2100      	movs	r1, #0
  2c7cd2:	6803      	ldr	r3, [r0, #0]
  2c7cd4:	6c9b      	ldr	r3, [r3, #72]
  2c7cd6:	4798      	blx	r3
  2c7cd8:	4b08      	ldr	r3, [pc, #32]	(2c7cfc <_ZN13WeaponManager12createWeaponEi+0x90>)
  2c7cda:	1c38      	adds	r0, r7, #0
  2c7cdc:	58e2      	ldr	r2, [r4, r3]
  2c7cde:	2324      	movs	r3, #36
  2c7ce0:	5ceb      	ldrb	r3, [r5, r3]
  2c7ce2:	56d1      	ldrsb	r1, [r2, r3]
  2c7ce4:	f7d5 fde0 	bl	29d8a8 <_ZN17GameObjectManager19AddGameObjectOfTypeEi>
  2c7ce8:	1c28      	adds	r0, r5, #0
  2c7cea:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2c7cec:	2500      	movs	r5, #0
  2c7cee:	e7fb      	b.n	2c7ce8 <_ZN13WeaponManager12createWeaponEi+0x7c>
  2c7cf0:	003abf12 	.word	0x003abf12
  2c7cf4:	fff46aac 	.word	0xfff46aac
  2c7cf8:	000021ac 	.word	0x000021ac
  2c7cfc:	000005a4 	.word	0x000005a4
