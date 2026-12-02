/* _ZNK9Character21getClosestVehicleFromEb
 * Character::getClosestVehicleFrom(bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46088
 * Address: 0x0030cdbd  Size: 0x24c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46088
 * Status: analysis listing
 */

0030cdbc <_ZNK9Character21getClosestVehicleFromEb>:
  30cdbc:	b5f0      	push	{r4, r5, r6, r7, lr}
  30cdbe:	465f      	mov	r7, fp
  30cdc0:	4656      	mov	r6, sl
  30cdc2:	464d      	mov	r5, r9
  30cdc4:	4644      	mov	r4, r8
  30cdc6:	b4f0      	push	{r4, r5, r6, r7}
  30cdc8:	1c06      	adds	r6, r0, #0
  30cdca:	6833      	ldr	r3, [r6, #0]
  30cdcc:	b0a1      	sub	sp, #132
  30cdce:	910a      	str	r1, [sp, #40]
  30cdd0:	a81c      	add	r0, sp, #112
  30cdd2:	6ddb      	ldr	r3, [r3, #92]
  30cdd4:	1c31      	adds	r1, r6, #0
  30cdd6:	4d87      	ldr	r5, [pc, #540]	(30cff4 <_ZNK9Character21getClosestVehicleFromEb+0x238>)
  30cdd8:	4683      	mov	fp, r0
  30cdda:	4798      	blx	r3
  30cddc:	4b86      	ldr	r3, [pc, #536]	(30cff8 <_ZNK9Character21getClosestVehicleFromEb+0x23c>)
  30cdde:	447d      	add	r5, pc
  30cde0:	2100      	movs	r1, #0
  30cde2:	58eb      	ldr	r3, [r5, r3]
  30cde4:	6818      	ldr	r0, [r3, #0]
  30cde6:	f790 fe3b 	bl	29da60 <_ZN17GameObjectManager8GetFirstEi>
  30cdea:	1e04      	subs	r4, r0, #0
  30cdec:	d100      	bne.n	30cdf0 <_ZNK9Character21getClosestVehicleFromEb+0x34>
  30cdee:	e0ec      	b.n	30cfca <_ZNK9Character21getClosestVehicleFromEb+0x20e>
  30cdf0:	4b82      	ldr	r3, [pc, #520]	(30cffc <_ZNK9Character21getClosestVehicleFromEb+0x240>)
  30cdf2:	2100      	movs	r1, #0
  30cdf4:	2288      	movs	r2, #136
  30cdf6:	20a0      	movs	r0, #160
  30cdf8:	930d      	str	r3, [sp, #52]
  30cdfa:	4b81      	ldr	r3, [pc, #516]	(30d000 <_ZNK9Character21getClosestVehicleFromEb+0x244>)
  30cdfc:	468a      	mov	sl, r1
  30cdfe:	4690      	mov	r8, r2
  30ce00:	0081      	lsls	r1, r0, #2
  30ce02:	466a      	mov	r2, sp
  30ce04:	208a      	movs	r0, #138
  30ce06:	2794      	movs	r7, #148
  30ce08:	3264      	adds	r2, #100
  30ce0a:	0040      	lsls	r0, r0, #1
  30ce0c:	46a9      	mov	r9, r5
  30ce0e:	00bf      	lsls	r7, r7, #2
  30ce10:	9209      	str	r2, [sp, #36]
  30ce12:	930e      	str	r3, [sp, #56]
  30ce14:	9008      	str	r0, [sp, #32]
  30ce16:	1c0d      	adds	r5, r1, #0
  30ce18:	e003      	b.n	30ce22 <_ZNK9Character21getClosestVehicleFromEb+0x66>
  30ce1a:	68e4      	ldr	r4, [r4, #12]
  30ce1c:	2c00      	cmp	r4, #0
  30ce1e:	d100      	bne.n	30ce22 <_ZNK9Character21getClosestVehicleFromEb+0x66>
  30ce20:	e086      	b.n	30cf30 <_ZNK9Character21getClosestVehicleFromEb+0x174>
  30ce22:	1c20      	adds	r0, r4, #0
  30ce24:	f790 fca6 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  30ce28:	2800      	cmp	r0, #0
  30ce2a:	d0f6      	beq.n	30ce1a <_ZNK9Character21getClosestVehicleFromEb+0x5e>
  30ce2c:	6823      	ldr	r3, [r4, #0]
  30ce2e:	4641      	mov	r1, r8
  30ce30:	1c20      	adds	r0, r4, #0
  30ce32:	585b      	ldr	r3, [r3, r1]
  30ce34:	4798      	blx	r3
  30ce36:	2800      	cmp	r0, #0
  30ce38:	d1ef      	bne.n	30ce1a <_ZNK9Character21getClosestVehicleFromEb+0x5e>
  30ce3a:	59e3      	ldr	r3, [r4, r7]
  30ce3c:	2b00      	cmp	r3, #0
  30ce3e:	d0ec      	beq.n	30ce1a <_ZNK9Character21getClosestVehicleFromEb+0x5e>
  30ce40:	6823      	ldr	r3, [r4, #0]
  30ce42:	4642      	mov	r2, r8
  30ce44:	1c20      	adds	r0, r4, #0
  30ce46:	589b      	ldr	r3, [r3, r2]
  30ce48:	4798      	blx	r3
  30ce4a:	2800      	cmp	r0, #0
  30ce4c:	d1e5      	bne.n	30ce1a <_ZNK9Character21getClosestVehicleFromEb+0x5e>
  30ce4e:	69e3      	ldr	r3, [r4, #28]
  30ce50:	2b00      	cmp	r3, #0
  30ce52:	d004      	beq.n	30ce5e <_ZNK9Character21getClosestVehicleFromEb+0xa2>
  30ce54:	239c      	movs	r3, #156
  30ce56:	00db      	lsls	r3, r3, #3
  30ce58:	58f3      	ldr	r3, [r6, r3]
  30ce5a:	429c      	cmp	r4, r3
  30ce5c:	d1dd      	bne.n	30ce1a <_ZNK9Character21getClosestVehicleFromEb+0x5e>
  30ce5e:	980d      	ldr	r0, [sp, #52]
  30ce60:	464b      	mov	r3, r9
  30ce62:	2124      	movs	r1, #36
  30ce64:	581a      	ldr	r2, [r3, r0]
  30ce66:	5c63      	ldrb	r3, [r4, r1]
  30ce68:	5cd3      	ldrb	r3, [r2, r3]
  30ce6a:	061b      	lsls	r3, r3, #24
  30ce6c:	161b      	asrs	r3, r3, #24
  30ce6e:	2b06      	cmp	r3, #6
  30ce70:	d0d3      	beq.n	30ce1a <_ZNK9Character21getClosestVehicleFromEb+0x5e>
  30ce72:	2b05      	cmp	r3, #5
  30ce74:	d0d1      	beq.n	30ce1a <_ZNK9Character21getClosestVehicleFromEb+0x5e>
  30ce76:	5963      	ldr	r3, [r4, r5]
  30ce78:	2b00      	cmp	r3, #0
  30ce7a:	d100      	bne.n	30ce7e <_ZNK9Character21getClosestVehicleFromEb+0xc2>
  30ce7c:	e0af      	b.n	30cfde <_ZNK9Character21getClosestVehicleFromEb+0x222>
  30ce7e:	1c30      	adds	r0, r6, #0
  30ce80:	f791 fb8a 	bl	29e598 <_ZN17GameObjectManager5isCopEPK9Character>
  30ce84:	2800      	cmp	r0, #0
  30ce86:	d1c8      	bne.n	30ce1a <_ZNK9Character21getClosestVehicleFromEb+0x5e>
  30ce88:	980a      	ldr	r0, [sp, #40]
  30ce8a:	2800      	cmp	r0, #0
  30ce8c:	d1c5      	bne.n	30ce1a <_ZNK9Character21getClosestVehicleFromEb+0x5e>
  30ce8e:	980e      	ldr	r0, [sp, #56]
  30ce90:	4649      	mov	r1, r9
  30ce92:	5962      	ldr	r2, [r4, r5]
  30ce94:	580b      	ldr	r3, [r1, r0]
  30ce96:	6819      	ldr	r1, [r3, #0]
  30ce98:	1d0b      	adds	r3, r1, #4
  30ce9a:	1e48      	subs	r0, r1, #1
  30ce9c:	4181      	sbcs	r1, r0
  30ce9e:	4249      	negs	r1, r1
  30cea0:	400b      	ands	r3, r1
  30cea2:	4293      	cmp	r3, r2
  30cea4:	d0b9      	beq.n	30ce1a <_ZNK9Character21getClosestVehicleFromEb+0x5e>
  30cea6:	1c30      	adds	r0, r6, #0
  30cea8:	f791 fb76 	bl	29e598 <_ZN17GameObjectManager5isCopEPK9Character>
  30ceac:	2800      	cmp	r0, #0
  30ceae:	d000      	beq.n	30ceb2 <_ZNK9Character21getClosestVehicleFromEb+0xf6>
  30ceb0:	e08e      	b.n	30cfd0 <_ZNK9Character21getClosestVehicleFromEb+0x214>
  30ceb2:	6823      	ldr	r3, [r4, #0]
  30ceb4:	9809      	ldr	r0, [sp, #36]
  30ceb6:	1c21      	adds	r1, r4, #0
  30ceb8:	6ddb      	ldr	r3, [r3, #92]
  30ceba:	4798      	blx	r3
  30cebc:	9a09      	ldr	r2, [sp, #36]
  30cebe:	465b      	mov	r3, fp
  30cec0:	6819      	ldr	r1, [r3, #0]
  30cec2:	6810      	ldr	r0, [r2, #0]
  30cec4:	f771 ecee 	blx	27e8a4 <_stack+0x1fe8a4>
  30cec8:	9909      	ldr	r1, [sp, #36]
  30ceca:	465a      	mov	r2, fp
  30cecc:	9007      	str	r0, [sp, #28]
  30cece:	6848      	ldr	r0, [r1, #4]
  30ced0:	6851      	ldr	r1, [r2, #4]
  30ced2:	f771 ece8 	blx	27e8a4 <_stack+0x1fe8a4>
  30ced6:	9b09      	ldr	r3, [sp, #36]
  30ced8:	465a      	mov	r2, fp
  30ceda:	900b      	str	r0, [sp, #44]
  30cedc:	6898      	ldr	r0, [r3, #8]
  30cede:	6891      	ldr	r1, [r2, #8]
  30cee0:	f771 ece0 	blx	27e8a4 <_stack+0x1fe8a4>
  30cee4:	900c      	str	r0, [sp, #48]
  30cee6:	9807      	ldr	r0, [sp, #28]
  30cee8:	1c01      	adds	r1, r0, #0
  30ceea:	f772 e950 	blx	27f18c <_stack+0x1ff18c>
  30ceee:	9007      	str	r0, [sp, #28]
  30cef0:	980b      	ldr	r0, [sp, #44]
  30cef2:	1c01      	adds	r1, r0, #0
  30cef4:	f772 e94a 	blx	27f18c <_stack+0x1ff18c>
  30cef8:	1c01      	adds	r1, r0, #0
  30cefa:	9807      	ldr	r0, [sp, #28]
  30cefc:	f772 e86e 	blx	27efdc <_stack+0x1fefdc>
  30cf00:	9007      	str	r0, [sp, #28]
  30cf02:	980c      	ldr	r0, [sp, #48]
  30cf04:	1c01      	adds	r1, r0, #0
  30cf06:	f772 e942 	blx	27f18c <_stack+0x1ff18c>
  30cf0a:	1c01      	adds	r1, r0, #0
  30cf0c:	9807      	ldr	r0, [sp, #28]
  30cf0e:	f772 e866 	blx	27efdc <_stack+0x1fefdc>
  30cf12:	4653      	mov	r3, sl
  30cf14:	9007      	str	r0, [sp, #28]
  30cf16:	2b00      	cmp	r3, #0
  30cf18:	d006      	beq.n	30cf28 <_ZNK9Character21getClosestVehicleFromEb+0x16c>
  30cf1a:	980f      	ldr	r0, [sp, #60]
  30cf1c:	9907      	ldr	r1, [sp, #28]
  30cf1e:	f771 ec8c 	blx	27e838 <_stack+0x1fe838>
  30cf22:	2800      	cmp	r0, #0
  30cf24:	d100      	bne.n	30cf28 <_ZNK9Character21getClosestVehicleFromEb+0x16c>
  30cf26:	e778      	b.n	30ce1a <_ZNK9Character21getClosestVehicleFromEb+0x5e>
  30cf28:	9907      	ldr	r1, [sp, #28]
  30cf2a:	46a2      	mov	sl, r4
  30cf2c:	910f      	str	r1, [sp, #60]
  30cf2e:	e774      	b.n	30ce1a <_ZNK9Character21getClosestVehicleFromEb+0x5e>
  30cf30:	4652      	mov	r2, sl
  30cf32:	2a00      	cmp	r2, #0
  30cf34:	d107      	bne.n	30cf46 <_ZNK9Character21getClosestVehicleFromEb+0x18a>
  30cf36:	b021      	add	sp, #132
  30cf38:	4650      	mov	r0, sl
  30cf3a:	bc3c      	pop	{r2, r3, r4, r5}
  30cf3c:	4690      	mov	r8, r2
  30cf3e:	4699      	mov	r9, r3
  30cf40:	46a2      	mov	sl, r4
  30cf42:	46ab      	mov	fp, r5
  30cf44:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30cf46:	6833      	ldr	r3, [r6, #0]
  30cf48:	ad16      	add	r5, sp, #88
  30cf4a:	1c28      	adds	r0, r5, #0
  30cf4c:	6ddb      	ldr	r3, [r3, #92]
  30cf4e:	1c31      	adds	r1, r6, #0
  30cf50:	4798      	blx	r3
  30cf52:	4650      	mov	r0, sl
  30cf54:	6803      	ldr	r3, [r0, #0]
  30cf56:	af13      	add	r7, sp, #76
  30cf58:	1c38      	adds	r0, r7, #0
  30cf5a:	6ddb      	ldr	r3, [r3, #92]
  30cf5c:	4651      	mov	r1, sl
  30cf5e:	4798      	blx	r3
  30cf60:	68a8      	ldr	r0, [r5, #8]
  30cf62:	4928      	ldr	r1, [pc, #160]	(30d004 <_ZNK9Character21getClosestVehicleFromEb+0x248>)
  30cf64:	f772 e83a 	blx	27efdc <_stack+0x1fefdc>
  30cf68:	4926      	ldr	r1, [pc, #152]	(30d004 <_ZNK9Character21getClosestVehicleFromEb+0x248>)
  30cf6a:	4681      	mov	r9, r0
  30cf6c:	60a8      	str	r0, [r5, #8]
  30cf6e:	68b8      	ldr	r0, [r7, #8]
  30cf70:	f772 e834 	blx	27efdc <_stack+0x1fefdc>
  30cf74:	6869      	ldr	r1, [r5, #4]
  30cf76:	60b8      	str	r0, [r7, #8]
  30cf78:	4680      	mov	r8, r0
  30cf7a:	6878      	ldr	r0, [r7, #4]
  30cf7c:	941f      	str	r4, [sp, #124]
  30cf7e:	f771 ec92 	blx	27e8a4 <_stack+0x1fe8a4>
  30cf82:	9916      	ldr	r1, [sp, #88]
  30cf84:	4683      	mov	fp, r0
  30cf86:	9813      	ldr	r0, [sp, #76]
  30cf88:	f771 ec8c 	blx	27e8a4 <_stack+0x1fe8a4>
  30cf8c:	af10      	add	r7, sp, #64
  30cf8e:	4659      	mov	r1, fp
  30cf90:	9010      	str	r0, [sp, #64]
  30cf92:	6079      	str	r1, [r7, #4]
  30cf94:	4640      	mov	r0, r8
  30cf96:	4649      	mov	r1, r9
  30cf98:	f771 ec84 	blx	27e8a4 <_stack+0x1fe8a4>
  30cf9c:	ab1f      	add	r3, sp, #124
  30cf9e:	60b8      	str	r0, [r7, #8]
  30cfa0:	1c29      	adds	r1, r5, #0
  30cfa2:	9304      	str	r3, [sp, #16]
  30cfa4:	1c30      	adds	r0, r6, #0
  30cfa6:	2300      	movs	r3, #0
  30cfa8:	1c3a      	adds	r2, r7, #0
  30cfaa:	9400      	str	r4, [sp, #0]
  30cfac:	9401      	str	r4, [sp, #4]
  30cfae:	9402      	str	r4, [sp, #8]
  30cfb0:	9403      	str	r4, [sp, #12]
  30cfb2:	9405      	str	r4, [sp, #20]
  30cfb4:	f792 fe1e 	bl	29fbf4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_>
  30cfb8:	9b1f      	ldr	r3, [sp, #124]
  30cfba:	2b00      	cmp	r3, #0
  30cfbc:	d005      	beq.n	30cfca <_ZNK9Character21getClosestVehicleFromEb+0x20e>
  30cfbe:	68da      	ldr	r2, [r3, #12]
  30cfc0:	2390      	movs	r3, #144
  30cfc2:	58d3      	ldr	r3, [r2, r3]
  30cfc4:	681b      	ldr	r3, [r3, #0]
  30cfc6:	459a      	cmp	sl, r3
  30cfc8:	d0b5      	beq.n	30cf36 <_ZNK9Character21getClosestVehicleFromEb+0x17a>
  30cfca:	2200      	movs	r2, #0
  30cfcc:	4692      	mov	sl, r2
  30cfce:	e7b2      	b.n	30cf36 <_ZNK9Character21getClosestVehicleFromEb+0x17a>
  30cfd0:	1c20      	adds	r0, r4, #0
  30cfd2:	f791 fad5 	bl	29e580 <_ZN17GameObjectManager5isCopEP11LevelObject>
  30cfd6:	2800      	cmp	r0, #0
  30cfd8:	d000      	beq.n	30cfdc <_ZNK9Character21getClosestVehicleFromEb+0x220>
  30cfda:	e76a      	b.n	30ceb2 <_ZNK9Character21getClosestVehicleFromEb+0xf6>
  30cfdc:	e71d      	b.n	30ce1a <_ZNK9Character21getClosestVehicleFromEb+0x5e>
  30cfde:	9b08      	ldr	r3, [sp, #32]
  30cfe0:	58e0      	ldr	r0, [r4, r3]
  30cfe2:	2800      	cmp	r0, #0
  30cfe4:	d100      	bne.n	30cfe8 <_ZNK9Character21getClosestVehicleFromEb+0x22c>
  30cfe6:	e75e      	b.n	30cea6 <_ZNK9Character21getClosestVehicleFromEb+0xea>
  30cfe8:	f791 fad6 	bl	29e598 <_ZN17GameObjectManager5isCopEPK9Character>
  30cfec:	2800      	cmp	r0, #0
  30cfee:	d100      	bne.n	30cff2 <_ZNK9Character21getClosestVehicleFromEb+0x236>
  30cff0:	e759      	b.n	30cea6 <_ZNK9Character21getClosestVehicleFromEb+0xea>
  30cff2:	e744      	b.n	30ce7e <_ZNK9Character21getClosestVehicleFromEb+0xc2>
  30cff4:	00366da6 	.word	0x00366da6
  30cff8:	000021ac 	.word	0x000021ac
  30cffc:	000005a4 	.word	0x000005a4
  30d000:	00002844 	.word	0x00002844
  30d004:	42480000 	.word	0x42480000
