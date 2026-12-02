/* _ZN13WeaponManager12unlockWeaponEiR11WeaponInfosb
 * WeaponManager::unlockWeapon(int, WeaponInfos&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52371
 * Address: 0x002c7f49  Size: 0xe4
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52371
 * Status: analysis listing
 */

002c7f48 <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfosb>:
  2c7f48:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c7f4a:	4657      	mov	r7, sl
  2c7f4c:	464e      	mov	r6, r9
  2c7f4e:	4645      	mov	r5, r8
  2c7f50:	b4e0      	push	{r5, r6, r7}
  2c7f52:	4688      	mov	r8, r1
  2c7f54:	1c16      	adds	r6, r2, #0
  2c7f56:	4699      	mov	r9, r3
  2c7f58:	1c07      	adds	r7, r0, #0
  2c7f5a:	f7ff fd01 	bl	2c7960 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  2c7f5e:	1c04      	adds	r4, r0, #0
  2c7f60:	f7fd fae0 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c7f64:	4682      	mov	sl, r0
  2c7f66:	1c20      	adds	r0, r4, #0
  2c7f68:	f7fd faf4 	bl	2c5554 <_ZNK6Weapon8isLockedEv>
  2c7f6c:	2800      	cmp	r0, #0
  2c7f6e:	d13c      	bne.n	2c7fea <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfosb+0xa2>
  2c7f70:	4643      	mov	r3, r8
  2c7f72:	2b03      	cmp	r3, #3
  2c7f74:	d044      	beq.n	2c8000 <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfosb+0xb8>
  2c7f76:	2500      	movs	r5, #0
  2c7f78:	2b07      	cmp	r3, #7
  2c7f7a:	d008      	beq.n	2c7f8e <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfosb+0x46>
  2c7f7c:	464b      	mov	r3, r9
  2c7f7e:	2b00      	cmp	r3, #0
  2c7f80:	d119      	bne.n	2c7fb6 <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfosb+0x6e>
  2c7f82:	4650      	mov	r0, sl
  2c7f84:	bc1c      	pop	{r2, r3, r4}
  2c7f86:	4690      	mov	r8, r2
  2c7f88:	4699      	mov	r9, r3
  2c7f8a:	46a2      	mov	sl, r4
  2c7f8c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c7f8e:	1c38      	adds	r0, r7, #0
  2c7f90:	2108      	movs	r1, #8
  2c7f92:	1c32      	adds	r2, r6, #0
  2c7f94:	f7ff fce4 	bl	2c7960 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  2c7f98:	1c05      	adds	r5, r0, #0
  2c7f9a:	2d00      	cmp	r5, #0
  2c7f9c:	d0ee      	beq.n	2c7f7c <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfosb+0x34>
  2c7f9e:	1c28      	adds	r0, r5, #0
  2c7fa0:	f7fd fad8 	bl	2c5554 <_ZNK6Weapon8isLockedEv>
  2c7fa4:	2800      	cmp	r0, #0
  2c7fa6:	d132      	bne.n	2c800e <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfosb+0xc6>
  2c7fa8:	1c28      	adds	r0, r5, #0
  2c7faa:	f7fd fabb 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c7fae:	464b      	mov	r3, r9
  2c7fb0:	4682      	mov	sl, r0
  2c7fb2:	2b00      	cmp	r3, #0
  2c7fb4:	d0e5      	beq.n	2c7f82 <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfosb+0x3a>
  2c7fb6:	1c20      	adds	r0, r4, #0
  2c7fb8:	f7fd fab6 	bl	2c5528 <_ZNK6Weapon11getAmmoTypeEv>
  2c7fbc:	1c32      	adds	r2, r6, #0
  2c7fbe:	1c01      	adds	r1, r0, #0
  2c7fc0:	1c38      	adds	r0, r7, #0
  2c7fc2:	f7ff fca7 	bl	2c7914 <_ZN13WeaponManager7getAmmoEiR11WeaponInfos>
  2c7fc6:	4680      	mov	r8, r0
  2c7fc8:	2d00      	cmp	r5, #0
  2c7fca:	d02a      	beq.n	2c8022 <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfosb+0xda>
  2c7fcc:	1c28      	adds	r0, r5, #0
  2c7fce:	f7fd faad 	bl	2c552c <_ZNK6Weapon11getClipSizeEv>
  2c7fd2:	1c05      	adds	r5, r0, #0
  2c7fd4:	1c20      	adds	r0, r4, #0
  2c7fd6:	f7fd faa7 	bl	2c5528 <_ZNK6Weapon11getAmmoTypeEv>
  2c7fda:	4643      	mov	r3, r8
  2c7fdc:	1c01      	adds	r1, r0, #0
  2c7fde:	18ea      	adds	r2, r5, r3
  2c7fe0:	1c38      	adds	r0, r7, #0
  2c7fe2:	1c33      	adds	r3, r6, #0
  2c7fe4:	f7ff fca2 	bl	2c792c <_ZN13WeaponManager7setAmmoEiiR11WeaponInfos>
  2c7fe8:	e7cb      	b.n	2c7f82 <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfosb+0x3a>
  2c7fea:	1c20      	adds	r0, r4, #0
  2c7fec:	f7fd fbd8 	bl	2c57a0 <_ZN6Weapon6unlockEv>
  2c7ff0:	4653      	mov	r3, sl
  2c7ff2:	2500      	movs	r5, #0
  2c7ff4:	2b01      	cmp	r3, #1
  2c7ff6:	d0c1      	beq.n	2c7f7c <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfosb+0x34>
  2c7ff8:	2201      	movs	r2, #1
  2c7ffa:	2370      	movs	r3, #112
  2c7ffc:	54f2      	strb	r2, [r6, r3]
  2c7ffe:	e7bd      	b.n	2c7f7c <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfosb+0x34>
  2c8000:	1c38      	adds	r0, r7, #0
  2c8002:	2105      	movs	r1, #5
  2c8004:	1c32      	adds	r2, r6, #0
  2c8006:	f7ff fcab 	bl	2c7960 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  2c800a:	1c05      	adds	r5, r0, #0
  2c800c:	e7c5      	b.n	2c7f9a <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfosb+0x52>
  2c800e:	1c28      	adds	r0, r5, #0
  2c8010:	f7fd fbc6 	bl	2c57a0 <_ZN6Weapon6unlockEv>
  2c8014:	4653      	mov	r3, sl
  2c8016:	2b01      	cmp	r3, #1
  2c8018:	d0c6      	beq.n	2c7fa8 <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfosb+0x60>
  2c801a:	2201      	movs	r2, #1
  2c801c:	2370      	movs	r3, #112
  2c801e:	54f2      	strb	r2, [r6, r3]
  2c8020:	e7c2      	b.n	2c7fa8 <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfosb+0x60>
  2c8022:	1c20      	adds	r0, r4, #0
  2c8024:	f7fd fa82 	bl	2c552c <_ZNK6Weapon11getClipSizeEv>
  2c8028:	0045      	lsls	r5, r0, #1
  2c802a:	e7d3      	b.n	2c7fd4 <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfosb+0x8c>
