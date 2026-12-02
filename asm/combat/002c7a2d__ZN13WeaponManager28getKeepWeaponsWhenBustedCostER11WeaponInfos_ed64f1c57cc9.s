/* _ZN13WeaponManager28getKeepWeaponsWhenBustedCostER11WeaponInfos
 * WeaponManager::getKeepWeaponsWhenBustedCost(WeaponInfos&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53883
 * Address: 0x002c7a2d  Size: 0xf8
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponManager
 * Source file candidate: WeaponManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53883
 * Status: analysis listing
 */

002c7a2c <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostER11WeaponInfos>:
  2c7a2c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c7a2e:	465f      	mov	r7, fp
  2c7a30:	4656      	mov	r6, sl
  2c7a32:	464d      	mov	r5, r9
  2c7a34:	4644      	mov	r4, r8
  2c7a36:	b4f0      	push	{r4, r5, r6, r7}
  2c7a38:	4b34      	ldr	r3, [pc, #208]	(2c7b0c <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostER11WeaponInfos+0xe0>)
  2c7a3a:	4a35      	ldr	r2, [pc, #212]	(2c7b10 <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostER11WeaponInfos+0xe4>)
  2c7a3c:	b083      	sub	sp, #12
  2c7a3e:	447b      	add	r3, pc
  2c7a40:	589a      	ldr	r2, [r3, r2]
  2c7a42:	9101      	str	r1, [sp, #4]
  2c7a44:	2100      	movs	r1, #0
  2c7a46:	6812      	ldr	r2, [r2, #0]
  2c7a48:	4688      	mov	r8, r1
  2c7a4a:	9200      	str	r2, [sp, #0]
  2c7a4c:	4a31      	ldr	r2, [pc, #196]	(2c7b14 <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostER11WeaponInfos+0xe8>)
  2c7a4e:	589a      	ldr	r2, [r3, r2]
  2c7a50:	6812      	ldr	r2, [r2, #0]
  2c7a52:	4692      	mov	sl, r2
  2c7a54:	2a00      	cmp	r2, #0
  2c7a56:	dd2a      	ble.n	2c7aae <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostER11WeaponInfos+0x82>
  2c7a58:	4c2f      	ldr	r4, [pc, #188]	(2c7b18 <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostER11WeaponInfos+0xec>)
  2c7a5a:	4a30      	ldr	r2, [pc, #192]	(2c7b1c <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostER11WeaponInfos+0xf0>)
  2c7a5c:	2500      	movs	r5, #0
  2c7a5e:	591c      	ldr	r4, [r3, r4]
  2c7a60:	23b0      	movs	r3, #176
  2c7a62:	00d9      	lsls	r1, r3, #3
  2c7a64:	3404      	adds	r4, #4
  2c7a66:	4691      	mov	r9, r2
  2c7a68:	468b      	mov	fp, r1
  2c7a6a:	e003      	b.n	2c7a74 <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostER11WeaponInfos+0x48>
  2c7a6c:	3501      	adds	r5, #1
  2c7a6e:	3414      	adds	r4, #20
  2c7a70:	45aa      	cmp	sl, r5
  2c7a72:	dd1c      	ble.n	2c7aae <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostER11WeaponInfos+0x82>
  2c7a74:	6826      	ldr	r6, [r4, #0]
  2c7a76:	464f      	mov	r7, r9
  2c7a78:	4037      	ands	r7, r6
  2c7a7a:	1436      	asrs	r6, r6, #16
  2c7a7c:	2ffb      	cmp	r7, #251
  2c7a7e:	d01e      	beq.n	2c7abe <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostER11WeaponInfos+0x92>
  2c7a80:	2e01      	cmp	r6, #1
  2c7a82:	d1f3      	bne.n	2c7a6c <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostER11WeaponInfos+0x40>
  2c7a84:	2f85      	cmp	r7, #133
  2c7a86:	d1f1      	bne.n	2c7a6c <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostER11WeaponInfos+0x40>
  2c7a88:	9a00      	ldr	r2, [sp, #0]
  2c7a8a:	4659      	mov	r1, fp
  2c7a8c:	5853      	ldr	r3, [r2, r1]
  2c7a8e:	2b00      	cmp	r3, #0
  2c7a90:	ddec      	ble.n	2c7a6c <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostER11WeaponInfos+0x40>
  2c7a92:	1f22      	subs	r2, r4, #4
  2c7a94:	6812      	ldr	r2, [r2, #0]
  2c7a96:	4922      	ldr	r1, [pc, #136]	(2c7b20 <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostER11WeaponInfos+0xf4>)
  2c7a98:	3501      	adds	r5, #1
  2c7a9a:	4353      	muls	r3, r2
  2c7a9c:	3414      	adds	r4, #20
  2c7a9e:	0098      	lsls	r0, r3, #2
  2c7aa0:	18c3      	adds	r3, r0, r3
  2c7aa2:	0058      	lsls	r0, r3, #1
  2c7aa4:	f7b6 eeaa 	blx	27e7fc <_stack+0x1fe7fc>
  2c7aa8:	4480      	add	r8, r0
  2c7aaa:	45aa      	cmp	sl, r5
  2c7aac:	dce2      	bgt.n	2c7a74 <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostER11WeaponInfos+0x48>
  2c7aae:	b003      	add	sp, #12
  2c7ab0:	4640      	mov	r0, r8
  2c7ab2:	bc3c      	pop	{r2, r3, r4, r5}
  2c7ab4:	4690      	mov	r8, r2
  2c7ab6:	4699      	mov	r9, r3
  2c7ab8:	46a2      	mov	sl, r4
  2c7aba:	46ab      	mov	fp, r5
  2c7abc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c7abe:	9a01      	ldr	r2, [sp, #4]
  2c7ac0:	00b3      	lsls	r3, r6, #2
  2c7ac2:	5898      	ldr	r0, [r3, r2]
  2c7ac4:	f7fd fd46 	bl	2c5554 <_ZNK6Weapon8isLockedEv>
  2c7ac8:	2800      	cmp	r0, #0
  2c7aca:	d1d9      	bne.n	2c7a80 <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostER11WeaponInfos+0x54>
  2c7acc:	2e03      	cmp	r6, #3
  2c7ace:	d015      	beq.n	2c7afc <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostER11WeaponInfos+0xd0>
  2c7ad0:	2e07      	cmp	r6, #7
  2c7ad2:	d00b      	beq.n	2c7aec <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostER11WeaponInfos+0xc0>
  2c7ad4:	2001      	movs	r0, #1
  2c7ad6:	1f23      	subs	r3, r4, #4
  2c7ad8:	681b      	ldr	r3, [r3, #0]
  2c7ada:	2164      	movs	r1, #100
  2c7adc:	009a      	lsls	r2, r3, #2
  2c7ade:	18d3      	adds	r3, r2, r3
  2c7ae0:	005b      	lsls	r3, r3, #1
  2c7ae2:	4358      	muls	r0, r3
  2c7ae4:	f7b6 ee8a 	blx	27e7fc <_stack+0x1fe7fc>
  2c7ae8:	4480      	add	r8, r0
  2c7aea:	e7bf      	b.n	2c7a6c <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostER11WeaponInfos+0x40>
  2c7aec:	9901      	ldr	r1, [sp, #4]
  2c7aee:	6a08      	ldr	r0, [r1, #32]
  2c7af0:	f7fd fd30 	bl	2c5554 <_ZNK6Weapon8isLockedEv>
  2c7af4:	2800      	cmp	r0, #0
  2c7af6:	d1ed      	bne.n	2c7ad4 <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostER11WeaponInfos+0xa8>
  2c7af8:	2002      	movs	r0, #2
  2c7afa:	e7ec      	b.n	2c7ad6 <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostER11WeaponInfos+0xaa>
  2c7afc:	9b01      	ldr	r3, [sp, #4]
  2c7afe:	6958      	ldr	r0, [r3, #20]
  2c7b00:	f7fd fd28 	bl	2c5554 <_ZNK6Weapon8isLockedEv>
  2c7b04:	2800      	cmp	r0, #0
  2c7b06:	d1e5      	bne.n	2c7ad4 <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostER11WeaponInfos+0xa8>
  2c7b08:	2002      	movs	r0, #2
  2c7b0a:	e7e4      	b.n	2c7ad6 <_ZN13WeaponManager28getKeepWeaponsWhenBustedCostER11WeaponInfos+0xaa>
  2c7b0c:	003ac146 	.word	0x003ac146
  2c7b10:	00002844 	.word	0x00002844
  2c7b14:	00000b60 	.word	0x00000b60
  2c7b18:	000018f0 	.word	0x000018f0
  2c7b1c:	0000ffff 	.word	0x0000ffff
  2c7b20:	00004e20 	.word	0x00004e20
