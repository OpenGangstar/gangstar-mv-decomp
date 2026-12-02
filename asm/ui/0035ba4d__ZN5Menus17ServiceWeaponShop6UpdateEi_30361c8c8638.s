/* _ZN5Menus17ServiceWeaponShop6UpdateEi
 * Menus::ServiceWeaponShop::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67826
 * Address: 0x0035ba4d  Size: 0x1ec
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67826
 * Status: analysis listing
 */

0035ba4c <_ZN5Menus17ServiceWeaponShop6UpdateEi>:
  35ba4c:	b5f0      	push	{r4, r5, r6, r7, lr}
  35ba4e:	465f      	mov	r7, fp
  35ba50:	4656      	mov	r6, sl
  35ba52:	464d      	mov	r5, r9
  35ba54:	4644      	mov	r4, r8
  35ba56:	b4f0      	push	{r4, r5, r6, r7}
  35ba58:	1c05      	adds	r5, r0, #0
  35ba5a:	b085      	sub	sp, #20
  35ba5c:	4c6c      	ldr	r4, [pc, #432]	(35bc10 <_ZN5Menus17ServiceWeaponShop6UpdateEi+0x1c4>)
  35ba5e:	f7ff fef3 	bl	35b848 <_ZN9MenuState6UpdateEi>
  35ba62:	6fab      	ldr	r3, [r5, #120]
  35ba64:	447c      	add	r4, pc
  35ba66:	2b00      	cmp	r3, #0
  35ba68:	db15      	blt.n	35ba96 <_ZN5Menus17ServiceWeaponShop6UpdateEi+0x4a>
  35ba6a:	f7fa fa37 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35ba6e:	4969      	ldr	r1, [pc, #420]	(35bc14 <_ZN5Menus17ServiceWeaponShop6UpdateEi+0x1c8>)
  35ba70:	1c07      	adds	r7, r0, #0
  35ba72:	1861      	adds	r1, r4, r1
  35ba74:	f7f9 fc56 	bl	355324 <_ZNK11MenuManager8getStateEPKc>
  35ba78:	f7fd f866 	bl	358b48 <_ZNK5Menus7Confirm9ConfirmedEv>
  35ba7c:	1e06      	subs	r6, r0, #0
  35ba7e:	d111      	bne.n	35baa4 <_ZN5Menus17ServiceWeaponShop6UpdateEi+0x58>
  35ba80:	f729 fa8c 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35ba84:	215d      	movs	r1, #93
  35ba86:	2200      	movs	r2, #0
  35ba88:	2300      	movs	r3, #0
  35ba8a:	9600      	str	r6, [sp, #0]
  35ba8c:	f012 ff4e 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  35ba90:	2301      	movs	r3, #1
  35ba92:	425b      	negs	r3, r3
  35ba94:	67ab      	str	r3, [r5, #120]
  35ba96:	b005      	add	sp, #20
  35ba98:	bc3c      	pop	{r2, r3, r4, r5}
  35ba9a:	4690      	mov	r8, r2
  35ba9c:	4699      	mov	r9, r3
  35ba9e:	46a2      	mov	sl, r4
  35baa0:	46ab      	mov	fp, r5
  35baa2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35baa4:	4a5c      	ldr	r2, [pc, #368]	(35bc18 <_ZN5Menus17ServiceWeaponShop6UpdateEi+0x1cc>)
  35baa6:	58a3      	ldr	r3, [r4, r2]
  35baa8:	4692      	mov	sl, r2
  35baaa:	681e      	ldr	r6, [r3, #0]
  35baac:	4b5b      	ldr	r3, [pc, #364]	(35bc1c <_ZN5Menus17ServiceWeaponShop6UpdateEi+0x1d0>)
  35baae:	58e2      	ldr	r2, [r4, r3]
  35bab0:	4698      	mov	r8, r3
  35bab2:	6fab      	ldr	r3, [r5, #120]
  35bab4:	0099      	lsls	r1, r3, #2
  35bab6:	18cb      	adds	r3, r1, r3
  35bab8:	009b      	lsls	r3, r3, #2
  35baba:	5898      	ldr	r0, [r3, r2]
  35babc:	f723 e968 	blx	27ed90 <_stack+0x1fed90>
  35bac0:	6f29      	ldr	r1, [r5, #112]
  35bac2:	f723 eb64 	blx	27f18c <_stack+0x1ff18c>
  35bac6:	f722 ef66 	blx	27e994 <_stack+0x1fe994>
  35baca:	4681      	mov	r9, r0
  35bacc:	1c30      	adds	r0, r6, #0
  35bace:	f7cb fdd3 	bl	327678 <_ZNK6Player15isRichAsCroesusEv>
  35bad2:	2800      	cmp	r0, #0
  35bad4:	d103      	bne.n	35bade <_ZN5Menus17ServiceWeaponShop6UpdateEi+0x92>
  35bad6:	4b52      	ldr	r3, [pc, #328]	(35bc20 <_ZN5Menus17ServiceWeaponShop6UpdateEi+0x1d4>)
  35bad8:	58f3      	ldr	r3, [r6, r3]
  35bada:	4599      	cmp	r9, r3
  35badc:	dcd8      	bgt.n	35ba90 <_ZN5Menus17ServiceWeaponShop6UpdateEi+0x44>
  35bade:	4643      	mov	r3, r8
  35bae0:	58e2      	ldr	r2, [r4, r3]
  35bae2:	6fab      	ldr	r3, [r5, #120]
  35bae4:	0099      	lsls	r1, r3, #2
  35bae6:	18cb      	adds	r3, r1, r3
  35bae8:	009b      	lsls	r3, r3, #2
  35baea:	18d3      	adds	r3, r2, r3
  35baec:	685b      	ldr	r3, [r3, #4]
  35baee:	141a      	asrs	r2, r3, #16
  35baf0:	4693      	mov	fp, r2
  35baf2:	4a4c      	ldr	r2, [pc, #304]	(35bc24 <_ZN5Menus17ServiceWeaponShop6UpdateEi+0x1d8>)
  35baf4:	4013      	ands	r3, r2
  35baf6:	2b85      	cmp	r3, #133
  35baf8:	d06d      	beq.n	35bbd6 <_ZN5Menus17ServiceWeaponShop6UpdateEi+0x18a>
  35bafa:	2bfb      	cmp	r3, #251
  35bafc:	d024      	beq.n	35bb48 <_ZN5Menus17ServiceWeaponShop6UpdateEi+0xfc>
  35bafe:	1c30      	adds	r0, r6, #0
  35bb00:	4649      	mov	r1, r9
  35bb02:	f7cc fc17 	bl	328334 <_ZN6Player7subCashEi>
  35bb06:	4b48      	ldr	r3, [pc, #288]	(35bc28 <_ZN5Menus17ServiceWeaponShop6UpdateEi+0x1dc>)
  35bb08:	58e3      	ldr	r3, [r4, r3]
  35bb0a:	681a      	ldr	r2, [r3, #0]
  35bb0c:	23b8      	movs	r3, #184
  35bb0e:	58d0      	ldr	r0, [r2, r3]
  35bb10:	6803      	ldr	r3, [r0, #0]
  35bb12:	68db      	ldr	r3, [r3, #12]
  35bb14:	4798      	blx	r3
  35bb16:	23f6      	movs	r3, #246
  35bb18:	005b      	lsls	r3, r3, #1
  35bb1a:	58fb      	ldr	r3, [r7, r3]
  35bb1c:	2000      	movs	r0, #0
  35bb1e:	2b10      	cmp	r3, #16
  35bb20:	dd03      	ble.n	35bb2a <_ZN5Menus17ServiceWeaponShop6UpdateEi+0xde>
  35bb22:	23f4      	movs	r3, #244
  35bb24:	005b      	lsls	r3, r3, #1
  35bb26:	58fb      	ldr	r3, [r7, r3]
  35bb28:	6c18      	ldr	r0, [r3, #64]
  35bb2a:	6803      	ldr	r3, [r0, #0]
  35bb2c:	699b      	ldr	r3, [r3, #24]
  35bb2e:	4798      	blx	r3
  35bb30:	f729 fa34 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35bb34:	2300      	movs	r3, #0
  35bb36:	493d      	ldr	r1, [pc, #244]	(35bc2c <_ZN5Menus17ServiceWeaponShop6UpdateEi+0x1e0>)
  35bb38:	2200      	movs	r2, #0
  35bb3a:	9300      	str	r3, [sp, #0]
  35bb3c:	f012 fef6 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  35bb40:	1c28      	adds	r0, r5, #0
  35bb42:	f7fd fb77 	bl	359234 <_ZN5Menus17ServiceWeaponShop7RefreshEv>
  35bb46:	e7a3      	b.n	35ba90 <_ZN5Menus17ServiceWeaponShop6UpdateEi+0x44>
  35bb48:	f726 fc5e 	bl	282408 <_ZN11Application11GetInstanceEv>
  35bb4c:	4b38      	ldr	r3, [pc, #224]	(35bc30 <_ZN5Menus17ServiceWeaponShop6UpdateEi+0x1e4>)
  35bb4e:	4652      	mov	r2, sl
  35bb50:	58a2      	ldr	r2, [r4, r2]
  35bb52:	58e3      	ldr	r3, [r4, r3]
  35bb54:	6810      	ldr	r0, [r2, #0]
  35bb56:	681b      	ldr	r3, [r3, #0]
  35bb58:	4690      	mov	r8, r2
  35bb5a:	9303      	str	r3, [sp, #12]
  35bb5c:	6802      	ldr	r2, [r0, #0]
  35bb5e:	2390      	movs	r3, #144
  35bb60:	58d3      	ldr	r3, [r2, r3]
  35bb62:	4798      	blx	r3
  35bb64:	4659      	mov	r1, fp
  35bb66:	1c02      	adds	r2, r0, #0
  35bb68:	2301      	movs	r3, #1
  35bb6a:	9803      	ldr	r0, [sp, #12]
  35bb6c:	f76c f9ec 	bl	2c7f48 <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfosb>
  35bb70:	4643      	mov	r3, r8
  35bb72:	4682      	mov	sl, r0
  35bb74:	6818      	ldr	r0, [r3, #0]
  35bb76:	6803      	ldr	r3, [r0, #0]
  35bb78:	6c9b      	ldr	r3, [r3, #72]
  35bb7a:	4798      	blx	r3
  35bb7c:	4642      	mov	r2, r8
  35bb7e:	4683      	mov	fp, r0
  35bb80:	6810      	ldr	r0, [r2, #0]
  35bb82:	4651      	mov	r1, sl
  35bb84:	6803      	ldr	r3, [r0, #0]
  35bb86:	6f5b      	ldr	r3, [r3, #116]
  35bb88:	4798      	blx	r3
  35bb8a:	4643      	mov	r3, r8
  35bb8c:	6818      	ldr	r0, [r3, #0]
  35bb8e:	3004      	adds	r0, #4
  35bb90:	f732 fdde 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  35bb94:	2800      	cmp	r0, #0
  35bb96:	d0b2      	beq.n	35bafe <_ZN5Menus17ServiceWeaponShop6UpdateEi+0xb2>
  35bb98:	4642      	mov	r2, r8
  35bb9a:	6812      	ldr	r2, [r2, #0]
  35bb9c:	6813      	ldr	r3, [r2, #0]
  35bb9e:	1c10      	adds	r0, r2, #0
  35bba0:	4692      	mov	sl, r2
  35bba2:	6c9b      	ldr	r3, [r3, #72]
  35bba4:	4798      	blx	r3
  35bba6:	4651      	mov	r1, sl
  35bba8:	1c02      	adds	r2, r0, #0
  35bbaa:	3104      	adds	r1, #4
  35bbac:	9803      	ldr	r0, [sp, #12]
  35bbae:	f76b ffe3 	bl	2c7b78 <_ZN13WeaponManager25isWeaponUsableFromVehicleER9CharacterP6Weapon>
  35bbb2:	2800      	cmp	r0, #0
  35bbb4:	d1a3      	bne.n	35bafe <_ZN5Menus17ServiceWeaponShop6UpdateEi+0xb2>
  35bbb6:	465b      	mov	r3, fp
  35bbb8:	2b00      	cmp	r3, #0
  35bbba:	d022      	beq.n	35bc02 <_ZN5Menus17ServiceWeaponShop6UpdateEi+0x1b6>
  35bbbc:	4642      	mov	r2, r8
  35bbbe:	6812      	ldr	r2, [r2, #0]
  35bbc0:	4658      	mov	r0, fp
  35bbc2:	6813      	ldr	r3, [r2, #0]
  35bbc4:	4690      	mov	r8, r2
  35bbc6:	6f5b      	ldr	r3, [r3, #116]
  35bbc8:	469a      	mov	sl, r3
  35bbca:	f769 fcab 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  35bbce:	1c01      	adds	r1, r0, #0
  35bbd0:	4640      	mov	r0, r8
  35bbd2:	47d0      	blx	sl
  35bbd4:	e793      	b.n	35bafe <_ZN5Menus17ServiceWeaponShop6UpdateEi+0xb2>
  35bbd6:	465b      	mov	r3, fp
  35bbd8:	2b01      	cmp	r3, #1
  35bbda:	d009      	beq.n	35bbf0 <_ZN5Menus17ServiceWeaponShop6UpdateEi+0x1a4>
  35bbdc:	2b02      	cmp	r3, #2
  35bbde:	d18e      	bne.n	35bafe <_ZN5Menus17ServiceWeaponShop6UpdateEi+0xb2>
  35bbe0:	6872      	ldr	r2, [r6, #4]
  35bbe2:	2380      	movs	r3, #128
  35bbe4:	1d30      	adds	r0, r6, #4
  35bbe6:	58d3      	ldr	r3, [r2, r3]
  35bbe8:	4798      	blx	r3
  35bbea:	4b12      	ldr	r3, [pc, #72]	(35bc34 <_ZN5Menus17ServiceWeaponShop6UpdateEi+0x1e8>)
  35bbec:	50f0      	str	r0, [r6, r3]
  35bbee:	e786      	b.n	35bafe <_ZN5Menus17ServiceWeaponShop6UpdateEi+0xb2>
  35bbf0:	23b0      	movs	r3, #176
  35bbf2:	00db      	lsls	r3, r3, #3
  35bbf4:	2200      	movs	r2, #0
  35bbf6:	50f2      	str	r2, [r6, r3]
  35bbf8:	1c30      	adds	r0, r6, #0
  35bbfa:	21c8      	movs	r1, #200
  35bbfc:	f7cc fb46 	bl	32828c <_ZN6Player8addArmorEi>
  35bc00:	e77d      	b.n	35bafe <_ZN5Menus17ServiceWeaponShop6UpdateEi+0xb2>
  35bc02:	4643      	mov	r3, r8
  35bc04:	6818      	ldr	r0, [r3, #0]
  35bc06:	2101      	movs	r1, #1
  35bc08:	6803      	ldr	r3, [r0, #0]
  35bc0a:	6f5b      	ldr	r3, [r3, #116]
  35bc0c:	4798      	blx	r3
  35bc0e:	e776      	b.n	35bafe <_ZN5Menus17ServiceWeaponShop6UpdateEi+0xb2>
  35bc10:	00318120 	.word	0x00318120
  35bc14:	fff453bc 	.word	0xfff453bc
  35bc18:	00002844 	.word	0x00002844
  35bc1c:	000018f0 	.word	0x000018f0
  35bc20:	0000074c 	.word	0x0000074c
  35bc24:	0000ffff 	.word	0x0000ffff
  35bc28:	000034a4 	.word	0x000034a4
  35bc2c:	00000109 	.word	0x00000109
  35bc30:	00001224 	.word	0x00001224
  35bc34:	0000057c 	.word	0x0000057c
