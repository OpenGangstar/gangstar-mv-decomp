/* _ZN4Shop7triggerEb
 * Shop::trigger(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61972
 * Address: 0x0032b9e5  Size: 0x12c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Shop
 * Source file candidate: Shop.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61972
 * Status: analysis listing
 */

0032b9e4 <_ZN4Shop7triggerEb>:
  32b9e4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  32b9e6:	4657      	mov	r7, sl
  32b9e8:	4646      	mov	r6, r8
  32b9ea:	b4c0      	push	{r6, r7}
  32b9ec:	4c42      	ldr	r4, [pc, #264]	(32baf8 <_ZN4Shop7triggerEb+0x114>)
  32b9ee:	8883      	ldrh	r3, [r0, #4]
  32b9f0:	1c05      	adds	r5, r0, #0
  32b9f2:	447c      	add	r4, pc
  32b9f4:	079a      	lsls	r2, r3, #30
  32b9f6:	d503      	bpl.n	32ba00 <_ZN4Shop7triggerEb+0x1c>
  32b9f8:	2360      	movs	r3, #96
  32b9fa:	54c1      	strb	r1, [r0, r3]
  32b9fc:	2900      	cmp	r1, #0
  32b9fe:	d103      	bne.n	32ba08 <_ZN4Shop7triggerEb+0x24>
  32ba00:	bc0c      	pop	{r2, r3}
  32ba02:	4690      	mov	r8, r2
  32ba04:	469a      	mov	sl, r3
  32ba06:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  32ba08:	f776 f94a 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  32ba0c:	2835      	cmp	r0, #53
  32ba0e:	d00e      	beq.n	32ba2e <_ZN4Shop7triggerEb+0x4a>
  32ba10:	2836      	cmp	r0, #54
  32ba12:	d051      	beq.n	32bab8 <_ZN4Shop7triggerEb+0xd4>
  32ba14:	2834      	cmp	r0, #52
  32ba16:	d1f3      	bne.n	32ba00 <_ZN4Shop7triggerEb+0x1c>
  32ba18:	f759 fade 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  32ba1c:	f7ff ffca 	bl	32b9b4 <_ZN12StateMachine9pushStateI15GSCarRentalMenuEEPT_v>
  32ba20:	4b36      	ldr	r3, [pc, #216]	(32bafc <_ZN4Shop7triggerEb+0x118>)
  32ba22:	6de9      	ldr	r1, [r5, #92]
  32ba24:	58e3      	ldr	r3, [r4, r3]
  32ba26:	6818      	ldr	r0, [r3, #0]
  32ba28:	f7a1 fc5a 	bl	2cd2e0 <_ZN18AchievementManager19recordShopCarRentalEi>
  32ba2c:	e7e8      	b.n	32ba00 <_ZN4Shop7triggerEb+0x1c>
  32ba2e:	4b34      	ldr	r3, [pc, #208]	(32bb00 <_ZN4Shop7triggerEb+0x11c>)
  32ba30:	58e3      	ldr	r3, [r4, r3]
  32ba32:	681d      	ldr	r5, [r3, #0]
  32ba34:	682b      	ldr	r3, [r5, #0]
  32ba36:	1c28      	adds	r0, r5, #0
  32ba38:	6c5b      	ldr	r3, [r3, #68]
  32ba3a:	4798      	blx	r3
  32ba3c:	1e04      	subs	r4, r0, #0
  32ba3e:	d0df      	beq.n	32ba00 <_ZN4Shop7triggerEb+0x1c>
  32ba40:	6823      	ldr	r3, [r4, #0]
  32ba42:	2784      	movs	r7, #132
  32ba44:	1c20      	adds	r0, r4, #0
  32ba46:	59db      	ldr	r3, [r3, r7]
  32ba48:	4798      	blx	r3
  32ba4a:	6823      	ldr	r3, [r4, #0]
  32ba4c:	2680      	movs	r6, #128
  32ba4e:	4680      	mov	r8, r0
  32ba50:	599b      	ldr	r3, [r3, r6]
  32ba52:	1c20      	adds	r0, r4, #0
  32ba54:	4798      	blx	r3
  32ba56:	4580      	cmp	r8, r0
  32ba58:	d048      	beq.n	32baec <_ZN4Shop7triggerEb+0x108>
  32ba5a:	6823      	ldr	r3, [r4, #0]
  32ba5c:	1c20      	adds	r0, r4, #0
  32ba5e:	599b      	ldr	r3, [r3, r6]
  32ba60:	4798      	blx	r3
  32ba62:	2800      	cmp	r0, #0
  32ba64:	ddcc      	ble.n	32ba00 <_ZN4Shop7triggerEb+0x1c>
  32ba66:	23b0      	movs	r3, #176
  32ba68:	58e3      	ldr	r3, [r4, r3]
  32ba6a:	1c20      	adds	r0, r4, #0
  32ba6c:	469a      	mov	sl, r3
  32ba6e:	6823      	ldr	r3, [r4, #0]
  32ba70:	599b      	ldr	r3, [r3, r6]
  32ba72:	4798      	blx	r3
  32ba74:	6823      	ldr	r3, [r4, #0]
  32ba76:	4680      	mov	r8, r0
  32ba78:	1c20      	adds	r0, r4, #0
  32ba7a:	59db      	ldr	r3, [r3, r7]
  32ba7c:	4798      	blx	r3
  32ba7e:	6823      	ldr	r3, [r4, #0]
  32ba80:	1c07      	adds	r7, r0, #0
  32ba82:	1c20      	adds	r0, r4, #0
  32ba84:	599b      	ldr	r3, [r3, r6]
  32ba86:	4798      	blx	r3
  32ba88:	4643      	mov	r3, r8
  32ba8a:	1c01      	adds	r1, r0, #0
  32ba8c:	1bd8      	subs	r0, r3, r7
  32ba8e:	1c02      	adds	r2, r0, #0
  32ba90:	4650      	mov	r0, sl
  32ba92:	4350      	muls	r0, r2
  32ba94:	f752 eeb2 	blx	27e7fc <_stack+0x1fe7fc>
  32ba98:	1c06      	adds	r6, r0, #0
  32ba9a:	1c28      	adds	r0, r5, #0
  32ba9c:	f7fb fdec 	bl	327678 <_ZNK6Player15isRichAsCroesusEv>
  32baa0:	2800      	cmp	r0, #0
  32baa2:	d114      	bne.n	32bace <_ZN4Shop7triggerEb+0xea>
  32baa4:	4b17      	ldr	r3, [pc, #92]	(32bb04 <_ZN4Shop7triggerEb+0x120>)
  32baa6:	58eb      	ldr	r3, [r5, r3]
  32baa8:	429e      	cmp	r6, r3
  32baaa:	dd10      	ble.n	32bace <_ZN4Shop7triggerEb+0xea>
  32baac:	f7dd f96c 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  32bab0:	4915      	ldr	r1, [pc, #84]	(32bb08 <_ZN4Shop7triggerEb+0x124>)
  32bab2:	f7dc fb17 	bl	3080e4 <_ZN13ScriptManager7messageEi>
  32bab6:	e7a3      	b.n	32ba00 <_ZN4Shop7triggerEb+0x1c>
  32bab8:	f759 fa8e 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  32babc:	f7ff ff4a 	bl	32b954 <_ZN12StateMachine9pushStateI16GSWeaponShopMenuEEPT_v>
  32bac0:	4b0e      	ldr	r3, [pc, #56]	(32bafc <_ZN4Shop7triggerEb+0x118>)
  32bac2:	6de9      	ldr	r1, [r5, #92]
  32bac4:	58e3      	ldr	r3, [r4, r3]
  32bac6:	6818      	ldr	r0, [r3, #0]
  32bac8:	f7a1 fc10 	bl	2cd2ec <_ZN18AchievementManager16recordShopWeaponEi>
  32bacc:	e798      	b.n	32ba00 <_ZN4Shop7triggerEb+0x1c>
  32bace:	f02a fa05 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  32bad2:	1c31      	adds	r1, r6, #0
  32bad4:	f028 ff10 	bl	3548f8 <_ZN11MenuManager13setRepairCostEi>
  32bad8:	6822      	ldr	r2, [r4, #0]
  32bada:	23e0      	movs	r3, #224
  32badc:	1c20      	adds	r0, r4, #0
  32bade:	58d3      	ldr	r3, [r2, r3]
  32bae0:	4798      	blx	r3
  32bae2:	f759 fa79 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  32bae6:	f7ff ff4d 	bl	32b984 <_ZN12StateMachine9pushStateI15GSCarRepairMenuEEPT_v>
  32baea:	e789      	b.n	32ba00 <_ZN4Shop7triggerEb+0x1c>
  32baec:	f7dd f94c 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  32baf0:	4906      	ldr	r1, [pc, #24]	(32bb0c <_ZN4Shop7triggerEb+0x128>)
  32baf2:	f7dc faf7 	bl	3080e4 <_ZN13ScriptManager7messageEi>
  32baf6:	e783      	b.n	32ba00 <_ZN4Shop7triggerEb+0x1c>
  32baf8:	00348192 	.word	0x00348192
  32bafc:	00000950 	.word	0x00000950
  32bb00:	00002844 	.word	0x00002844
  32bb04:	0000074c 	.word	0x0000074c
  32bb08:	00003024 	.word	0x00003024
  32bb0c:	00003025 	.word	0x00003025
