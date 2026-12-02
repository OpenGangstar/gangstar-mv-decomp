/* _ZN6Weapon6reloadEP11WeaponInfos
 * Weapon::reload(WeaponInfos*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56454
 * Address: 0x002c5a89  Size: 0xb4
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56454
 * Status: analysis listing
 */

002c5a88 <_ZN6Weapon6reloadEP11WeaponInfos>:
  2c5a88:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c5a8a:	4647      	mov	r7, r8
  2c5a8c:	b480      	push	{r7}
  2c5a8e:	4c28      	ldr	r4, [pc, #160]	(2c5b30 <_ZN6Weapon6reloadEP11WeaponInfos+0xa8>)
  2c5a90:	1c05      	adds	r5, r0, #0
  2c5a92:	447c      	add	r4, pc
  2c5a94:	1e0f      	subs	r7, r1, #0
  2c5a96:	d03d      	beq.n	2c5b14 <_ZN6Weapon6reloadEP11WeaponInfos+0x8c>
  2c5a98:	4b26      	ldr	r3, [pc, #152]	(2c5b34 <_ZN6Weapon6reloadEP11WeaponInfos+0xac>)
  2c5a9a:	58e3      	ldr	r3, [r4, r3]
  2c5a9c:	681b      	ldr	r3, [r3, #0]
  2c5a9e:	4698      	mov	r8, r3
  2c5aa0:	f7ff fd42 	bl	2c5528 <_ZNK6Weapon11getAmmoTypeEv>
  2c5aa4:	1c3a      	adds	r2, r7, #0
  2c5aa6:	1c01      	adds	r1, r0, #0
  2c5aa8:	4640      	mov	r0, r8
  2c5aaa:	f001 ff33 	bl	2c7914 <_ZN13WeaponManager7getAmmoEiR11WeaponInfos>
  2c5aae:	6bab      	ldr	r3, [r5, #56]
  2c5ab0:	1c06      	adds	r6, r0, #0
  2c5ab2:	3b0b      	subs	r3, #11
  2c5ab4:	2b02      	cmp	r3, #2
  2c5ab6:	d81c      	bhi.n	2c5af2 <_ZN6Weapon6reloadEP11WeaponInfos+0x6a>
  2c5ab8:	2800      	cmp	r0, #0
  2c5aba:	dd31      	ble.n	2c5b20 <_ZN6Weapon6reloadEP11WeaponInfos+0x98>
  2c5abc:	6c6b      	ldr	r3, [r5, #68]
  2c5abe:	2b00      	cmp	r3, #0
  2c5ac0:	d013      	beq.n	2c5aea <_ZN6Weapon6reloadEP11WeaponInfos+0x62>
  2c5ac2:	1c28      	adds	r0, r5, #0
  2c5ac4:	f7ff fd30 	bl	2c5528 <_ZNK6Weapon11getAmmoTypeEv>
  2c5ac8:	4b1b      	ldr	r3, [pc, #108]	(2c5b38 <_ZN6Weapon6reloadEP11WeaponInfos+0xb0>)
  2c5aca:	1c05      	adds	r5, r0, #0
  2c5acc:	58e3      	ldr	r3, [r4, r3]
  2c5ace:	6818      	ldr	r0, [r3, #0]
  2c5ad0:	2390      	movs	r3, #144
  2c5ad2:	6802      	ldr	r2, [r0, #0]
  2c5ad4:	58d3      	ldr	r3, [r2, r3]
  2c5ad6:	4798      	blx	r3
  2c5ad8:	1c29      	adds	r1, r5, #0
  2c5ada:	1c03      	adds	r3, r0, #0
  2c5adc:	1c32      	adds	r2, r6, #0
  2c5ade:	4640      	mov	r0, r8
  2c5ae0:	f001 ff24 	bl	2c792c <_ZN13WeaponManager7setAmmoEiiR11WeaponInfos>
  2c5ae4:	bc04      	pop	{r2}
  2c5ae6:	4690      	mov	r8, r2
  2c5ae8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c5aea:	2301      	movs	r3, #1
  2c5aec:	646b      	str	r3, [r5, #68]
  2c5aee:	3e01      	subs	r6, #1
  2c5af0:	e7e7      	b.n	2c5ac2 <_ZN6Weapon6reloadEP11WeaponInfos+0x3a>
  2c5af2:	4640      	mov	r0, r8
  2c5af4:	1c39      	adds	r1, r7, #0
  2c5af6:	f001 ff09 	bl	2c790c <_ZNK13WeaponManager16areAmmoUnlimitedER11WeaponInfos>
  2c5afa:	2800      	cmp	r0, #0
  2c5afc:	d10d      	bne.n	2c5b1a <_ZN6Weapon6reloadEP11WeaponInfos+0x92>
  2c5afe:	6c6a      	ldr	r2, [r5, #68]
  2c5b00:	6be9      	ldr	r1, [r5, #60]
  2c5b02:	1c33      	adds	r3, r6, #0
  2c5b04:	1a89      	subs	r1, r1, r2
  2c5b06:	428e      	cmp	r6, r1
  2c5b08:	dd00      	ble.n	2c5b0c <_ZN6Weapon6reloadEP11WeaponInfos+0x84>
  2c5b0a:	1c0b      	adds	r3, r1, #0
  2c5b0c:	18d2      	adds	r2, r2, r3
  2c5b0e:	646a      	str	r2, [r5, #68]
  2c5b10:	1af6      	subs	r6, r6, r3
  2c5b12:	e7d6      	b.n	2c5ac2 <_ZN6Weapon6reloadEP11WeaponInfos+0x3a>
  2c5b14:	6bc3      	ldr	r3, [r0, #60]
  2c5b16:	6443      	str	r3, [r0, #68]
  2c5b18:	e7e4      	b.n	2c5ae4 <_ZN6Weapon6reloadEP11WeaponInfos+0x5c>
  2c5b1a:	6beb      	ldr	r3, [r5, #60]
  2c5b1c:	646b      	str	r3, [r5, #68]
  2c5b1e:	e7d0      	b.n	2c5ac2 <_ZN6Weapon6reloadEP11WeaponInfos+0x3a>
  2c5b20:	4640      	mov	r0, r8
  2c5b22:	1c39      	adds	r1, r7, #0
  2c5b24:	f001 fef2 	bl	2c790c <_ZNK13WeaponManager16areAmmoUnlimitedER11WeaponInfos>
  2c5b28:	2800      	cmp	r0, #0
  2c5b2a:	d0ca      	beq.n	2c5ac2 <_ZN6Weapon6reloadEP11WeaponInfos+0x3a>
  2c5b2c:	e7c6      	b.n	2c5abc <_ZN6Weapon6reloadEP11WeaponInfos+0x34>
  2c5b2e:	46c0      	nop			(mov r8, r8)
  2c5b30:	003ae0f2 	.word	0x003ae0f2
  2c5b34:	00001224 	.word	0x00001224
  2c5b38:	00002844 	.word	0x00002844
