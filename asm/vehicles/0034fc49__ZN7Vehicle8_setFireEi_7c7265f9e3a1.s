/* _ZN7Vehicle8_setFireEi
 * Vehicle::_setFire(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68114
 * Address: 0x0034fc49  Size: 0x318
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68114
 * Status: analysis listing
 */

0034fc48 <_ZN7Vehicle8_setFireEi>:
  34fc48:	b5f0      	push	{r4, r5, r6, r7, lr}
  34fc4a:	4657      	mov	r7, sl
  34fc4c:	464e      	mov	r6, r9
  34fc4e:	4645      	mov	r5, r8
  34fc50:	b4e0      	push	{r5, r6, r7}
  34fc52:	2284      	movs	r2, #132
  34fc54:	4bc0      	ldr	r3, [pc, #768]	(34ff58 <_ZN7Vehicle8_setFireEi+0x310>)
  34fc56:	1c04      	adds	r4, r0, #0
  34fc58:	5880      	ldr	r0, [r0, r2]
  34fc5a:	447b      	add	r3, pc
  34fc5c:	b090      	sub	sp, #64
  34fc5e:	2800      	cmp	r0, #0
  34fc60:	db11      	blt.n	34fc86 <_ZN7Vehicle8_setFireEi+0x3e>
  34fc62:	69a2      	ldr	r2, [r4, #24]
  34fc64:	49bd      	ldr	r1, [pc, #756]	(34ff5c <_ZN7Vehicle8_setFireEi+0x314>)
  34fc66:	6b12      	ldr	r2, [r2, #48]
  34fc68:	585b      	ldr	r3, [r3, r1]
  34fc6a:	681d      	ldr	r5, [r3, #0]
  34fc6c:	8813      	ldrh	r3, [r2, #0]
  34fc6e:	42ab      	cmp	r3, r5
  34fc70:	d009      	beq.n	34fc86 <_ZN7Vehicle8_setFireEi+0x3e>
  34fc72:	32d0      	adds	r2, #208
  34fc74:	2300      	movs	r3, #0
  34fc76:	e003      	b.n	34fc80 <_ZN7Vehicle8_setFireEi+0x38>
  34fc78:	8811      	ldrh	r1, [r2, #0]
  34fc7a:	32d0      	adds	r2, #208
  34fc7c:	42a9      	cmp	r1, r5
  34fc7e:	d002      	beq.n	34fc86 <_ZN7Vehicle8_setFireEi+0x3e>
  34fc80:	3301      	adds	r3, #1
  34fc82:	4283      	cmp	r3, r0
  34fc84:	ddf8      	ble.n	34fc78 <_ZN7Vehicle8_setFireEi+0x30>
  34fc86:	25b2      	movs	r5, #178
  34fc88:	00ad      	lsls	r5, r5, #2
  34fc8a:	5960      	ldr	r0, [r4, r5]
  34fc8c:	2800      	cmp	r0, #0
  34fc8e:	d100      	bne.n	34fc92 <_ZN7Vehicle8_setFireEi+0x4a>
  34fc90:	e0a6      	b.n	34fde0 <_ZN7Vehicle8_setFireEi+0x198>
  34fc92:	6803      	ldr	r3, [r0, #0]
  34fc94:	2101      	movs	r1, #1
  34fc96:	6c9b      	ldr	r3, [r3, #72]
  34fc98:	4798      	blx	r3
  34fc9a:	5960      	ldr	r0, [r4, r5]
  34fc9c:	f099 fc2a 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  34fca0:	6803      	ldr	r3, [r0, #0]
  34fca2:	6898      	ldr	r0, [r3, #8]
  34fca4:	6803      	ldr	r3, [r0, #0]
  34fca6:	6c5b      	ldr	r3, [r3, #68]
  34fca8:	4798      	blx	r3
  34fcaa:	1e05      	subs	r5, r0, #0
  34fcac:	d015      	beq.n	34fcda <_ZN7Vehicle8_setFireEi+0x92>
  34fcae:	692b      	ldr	r3, [r5, #16]
  34fcb0:	6968      	ldr	r0, [r5, #20]
  34fcb2:	682e      	ldr	r6, [r5, #0]
  34fcb4:	18c0      	adds	r0, r0, r3
  34fcb6:	f72f e86c 	blx	27ed90 <_stack+0x1fed90>
  34fcba:	21fc      	movs	r1, #252
  34fcbc:	0589      	lsls	r1, r1, #22
  34fcbe:	f72f ea66 	blx	27f18c <_stack+0x1ff18c>
  34fcc2:	f72e ee68 	blx	27e994 <_stack+0x1fe994>
  34fcc6:	68f3      	ldr	r3, [r6, #12]
  34fcc8:	1c01      	adds	r1, r0, #0
  34fcca:	1c28      	adds	r0, r5, #0
  34fccc:	4798      	blx	r3
  34fcce:	682b      	ldr	r3, [r5, #0]
  34fcd0:	21fe      	movs	r1, #254
  34fcd2:	1c28      	adds	r0, r5, #0
  34fcd4:	6c9b      	ldr	r3, [r3, #72]
  34fcd6:	0589      	lsls	r1, r1, #22
  34fcd8:	4798      	blx	r3
  34fcda:	25ad      	movs	r5, #173
  34fcdc:	00ad      	lsls	r5, r5, #2
  34fcde:	5d63      	ldrb	r3, [r4, r5]
  34fce0:	2b00      	cmp	r3, #0
  34fce2:	d000      	beq.n	34fce6 <_ZN7Vehicle8_setFireEi+0x9e>
  34fce4:	e0e0      	b.n	34fea8 <_ZN7Vehicle8_setFireEi+0x260>
  34fce6:	33ca      	adds	r3, #202
  34fce8:	33ff      	adds	r3, #255
  34fcea:	5ce6      	ldrb	r6, [r4, r3]
  34fcec:	2e00      	cmp	r6, #0
  34fcee:	d100      	bne.n	34fcf2 <_ZN7Vehicle8_setFireEi+0xaa>
  34fcf0:	e0ee      	b.n	34fed0 <_ZN7Vehicle8_setFireEi+0x288>
  34fcf2:	25af      	movs	r5, #175
  34fcf4:	00ad      	lsls	r5, r5, #2
  34fcf6:	5960      	ldr	r0, [r4, r5]
  34fcf8:	6803      	ldr	r3, [r0, #0]
  34fcfa:	6c9b      	ldr	r3, [r3, #72]
  34fcfc:	2101      	movs	r1, #1
  34fcfe:	4798      	blx	r3
  34fd00:	5960      	ldr	r0, [r4, r5]
  34fd02:	f099 fbf7 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  34fd06:	6803      	ldr	r3, [r0, #0]
  34fd08:	6898      	ldr	r0, [r3, #8]
  34fd0a:	6803      	ldr	r3, [r0, #0]
  34fd0c:	6c5b      	ldr	r3, [r3, #68]
  34fd0e:	4798      	blx	r3
  34fd10:	1e05      	subs	r5, r0, #0
  34fd12:	d015      	beq.n	34fd40 <_ZN7Vehicle8_setFireEi+0xf8>
  34fd14:	692b      	ldr	r3, [r5, #16]
  34fd16:	6968      	ldr	r0, [r5, #20]
  34fd18:	682e      	ldr	r6, [r5, #0]
  34fd1a:	18c0      	adds	r0, r0, r3
  34fd1c:	f72f e838 	blx	27ed90 <_stack+0x1fed90>
  34fd20:	21fc      	movs	r1, #252
  34fd22:	0589      	lsls	r1, r1, #22
  34fd24:	f72f ea32 	blx	27f18c <_stack+0x1ff18c>
  34fd28:	f72e ee34 	blx	27e994 <_stack+0x1fe994>
  34fd2c:	68f3      	ldr	r3, [r6, #12]
  34fd2e:	1c01      	adds	r1, r0, #0
  34fd30:	1c28      	adds	r0, r5, #0
  34fd32:	4798      	blx	r3
  34fd34:	682b      	ldr	r3, [r5, #0]
  34fd36:	21fe      	movs	r1, #254
  34fd38:	1c28      	adds	r0, r5, #0
  34fd3a:	6c9b      	ldr	r3, [r3, #72]
  34fd3c:	0589      	lsls	r1, r1, #22
  34fd3e:	4798      	blx	r3
  34fd40:	23e4      	movs	r3, #228
  34fd42:	005b      	lsls	r3, r3, #1
  34fd44:	5ce5      	ldrb	r5, [r4, r3]
  34fd46:	2d00      	cmp	r5, #0
  34fd48:	d144      	bne.n	34fdd4 <_ZN7Vehicle8_setFireEi+0x18c>
  34fd4a:	23e7      	movs	r3, #231
  34fd4c:	009b      	lsls	r3, r3, #2
  34fd4e:	58e0      	ldr	r0, [r4, r3]
  34fd50:	f72f e81e 	blx	27ed90 <_stack+0x1fed90>
  34fd54:	23e6      	movs	r3, #230
  34fd56:	009b      	lsls	r3, r3, #2
  34fd58:	1c06      	adds	r6, r0, #0
  34fd5a:	58e0      	ldr	r0, [r4, r3]
  34fd5c:	f72f e818 	blx	27ed90 <_stack+0x1fed90>
  34fd60:	1c01      	adds	r1, r0, #0
  34fd62:	1c30      	adds	r0, r6, #0
  34fd64:	f72f e9a6 	blx	27f0b4 <_stack+0x1ff0b4>
  34fd68:	f72e efb8 	blx	27ecdc <_stack+0x1fecdc>
  34fd6c:	4b79      	ldr	r3, [pc, #484]	(34ff54 <_ZN7Vehicle8_setFireEi+0x30c>)
  34fd6e:	4a78      	ldr	r2, [pc, #480]	(34ff50 <_ZN7Vehicle8_setFireEi+0x308>)
  34fd70:	f72e ef48 	blx	27ec04 <_stack+0x1fec04>
  34fd74:	2800      	cmp	r0, #0
  34fd76:	d02d      	beq.n	34fdd4 <_ZN7Vehicle8_setFireEi+0x18c>
  34fd78:	23e2      	movs	r3, #226
  34fd7a:	005b      	lsls	r3, r3, #1
  34fd7c:	58e1      	ldr	r1, [r4, r3]
  34fd7e:	ae0f      	add	r6, sp, #60
  34fd80:	950f      	str	r5, [sp, #60]
  34fd82:	2900      	cmp	r1, #0
  34fd84:	d100      	bne.n	34fd88 <_ZN7Vehicle8_setFireEi+0x140>
  34fd86:	e0cd      	b.n	34ff24 <_ZN7Vehicle8_setFireEi+0x2dc>
  34fd88:	680a      	ldr	r2, [r1, #0]
  34fd8a:	ad0e      	add	r5, sp, #56
  34fd8c:	2384      	movs	r3, #132
  34fd8e:	58d3      	ldr	r3, [r2, r3]
  34fd90:	1c28      	adds	r0, r5, #0
  34fd92:	2200      	movs	r2, #0
  34fd94:	4798      	blx	r3
  34fd96:	9b0e      	ldr	r3, [sp, #56]
  34fd98:	2200      	movs	r2, #0
  34fd9a:	930c      	str	r3, [sp, #48]
  34fd9c:	2b00      	cmp	r3, #0
  34fd9e:	d003      	beq.n	34fda8 <_ZN7Vehicle8_setFireEi+0x160>
  34fda0:	681a      	ldr	r2, [r3, #0]
  34fda2:	3201      	adds	r2, #1
  34fda4:	601a      	str	r2, [r3, #0]
  34fda6:	9a0c      	ldr	r2, [sp, #48]
  34fda8:	9b0f      	ldr	r3, [sp, #60]
  34fdaa:	a80c      	add	r0, sp, #48
  34fdac:	920f      	str	r2, [sp, #60]
  34fdae:	930c      	str	r3, [sp, #48]
  34fdb0:	f733 ff08 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  34fdb4:	1c28      	adds	r0, r5, #0
  34fdb6:	f733 ff05 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  34fdba:	23e0      	movs	r3, #224
  34fdbc:	005b      	lsls	r3, r3, #1
  34fdbe:	18e1      	adds	r1, r4, r3
  34fdc0:	1c30      	adds	r0, r6, #0
  34fdc2:	f740 fe39 	bl	290a38 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEERNS1_INS3_8ITextureEEE>
  34fdc6:	23e4      	movs	r3, #228
  34fdc8:	005b      	lsls	r3, r3, #1
  34fdca:	2201      	movs	r2, #1
  34fdcc:	54e2      	strb	r2, [r4, r3]
  34fdce:	1c30      	adds	r0, r6, #0
  34fdd0:	f733 fef8 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  34fdd4:	b010      	add	sp, #64
  34fdd6:	bc1c      	pop	{r2, r3, r4}
  34fdd8:	4690      	mov	r8, r2
  34fdda:	4699      	mov	r9, r3
  34fddc:	46a2      	mov	sl, r4
  34fdde:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34fde0:	25af      	movs	r5, #175
  34fde2:	00ad      	lsls	r5, r5, #2
  34fde4:	5966      	ldr	r6, [r4, r5]
  34fde6:	2e00      	cmp	r6, #0
  34fde8:	d01e      	beq.n	34fe28 <_ZN7Vehicle8_setFireEi+0x1e0>
  34fdea:	23e7      	movs	r3, #231
  34fdec:	009b      	lsls	r3, r3, #2
  34fdee:	58e0      	ldr	r0, [r4, r3]
  34fdf0:	f72e efce 	blx	27ed90 <_stack+0x1fed90>
  34fdf4:	23e6      	movs	r3, #230
  34fdf6:	009b      	lsls	r3, r3, #2
  34fdf8:	1c07      	adds	r7, r0, #0
  34fdfa:	58e0      	ldr	r0, [r4, r3]
  34fdfc:	f72e efc8 	blx	27ed90 <_stack+0x1fed90>
  34fe00:	1c01      	adds	r1, r0, #0
  34fe02:	1c38      	adds	r0, r7, #0
  34fe04:	f72f e956 	blx	27f0b4 <_stack+0x1ff0b4>
  34fe08:	1c07      	adds	r7, r0, #0
  34fe0a:	f72e ef68 	blx	27ecdc <_stack+0x1fecdc>
  34fe0e:	4b51      	ldr	r3, [pc, #324]	(34ff54 <_ZN7Vehicle8_setFireEi+0x30c>)
  34fe10:	4a4f      	ldr	r2, [pc, #316]	(34ff50 <_ZN7Vehicle8_setFireEi+0x308>)
  34fe12:	f72e eef8 	blx	27ec04 <_stack+0x1fec04>
  34fe16:	2800      	cmp	r0, #0
  34fe18:	d006      	beq.n	34fe28 <_ZN7Vehicle8_setFireEi+0x1e0>
  34fe1a:	1c38      	adds	r0, r7, #0
  34fe1c:	2100      	movs	r1, #0
  34fe1e:	f72e ed0c 	blx	27e838 <_stack+0x1fe838>
  34fe22:	2800      	cmp	r0, #0
  34fe24:	d000      	beq.n	34fe28 <_ZN7Vehicle8_setFireEi+0x1e0>
  34fe26:	e08f      	b.n	34ff48 <_ZN7Vehicle8_setFireEi+0x300>
  34fe28:	1c30      	adds	r0, r6, #0
  34fe2a:	f099 fb63 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  34fe2e:	6803      	ldr	r3, [r0, #0]
  34fe30:	6898      	ldr	r0, [r3, #8]
  34fe32:	6803      	ldr	r3, [r0, #0]
  34fe34:	6c5b      	ldr	r3, [r3, #68]
  34fe36:	4798      	blx	r3
  34fe38:	1e05      	subs	r5, r0, #0
  34fe3a:	d009      	beq.n	34fe50 <_ZN7Vehicle8_setFireEi+0x208>
  34fe3c:	682b      	ldr	r3, [r5, #0]
  34fe3e:	6929      	ldr	r1, [r5, #16]
  34fe40:	1c28      	adds	r0, r5, #0
  34fe42:	68db      	ldr	r3, [r3, #12]
  34fe44:	4798      	blx	r3
  34fe46:	682b      	ldr	r3, [r5, #0]
  34fe48:	1c28      	adds	r0, r5, #0
  34fe4a:	2100      	movs	r1, #0
  34fe4c:	6c9b      	ldr	r3, [r3, #72]
  34fe4e:	4798      	blx	r3
  34fe50:	23b2      	movs	r3, #178
  34fe52:	009b      	lsls	r3, r3, #2
  34fe54:	58e0      	ldr	r0, [r4, r3]
  34fe56:	f099 fb4d 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  34fe5a:	6803      	ldr	r3, [r0, #0]
  34fe5c:	6898      	ldr	r0, [r3, #8]
  34fe5e:	6803      	ldr	r3, [r0, #0]
  34fe60:	6c5b      	ldr	r3, [r3, #68]
  34fe62:	4798      	blx	r3
  34fe64:	1e05      	subs	r5, r0, #0
  34fe66:	d009      	beq.n	34fe7c <_ZN7Vehicle8_setFireEi+0x234>
  34fe68:	682b      	ldr	r3, [r5, #0]
  34fe6a:	6929      	ldr	r1, [r5, #16]
  34fe6c:	1c28      	adds	r0, r5, #0
  34fe6e:	68db      	ldr	r3, [r3, #12]
  34fe70:	4798      	blx	r3
  34fe72:	682b      	ldr	r3, [r5, #0]
  34fe74:	1c28      	adds	r0, r5, #0
  34fe76:	2100      	movs	r1, #0
  34fe78:	6c9b      	ldr	r3, [r3, #72]
  34fe7a:	4798      	blx	r3
  34fe7c:	25ad      	movs	r5, #173
  34fe7e:	00ad      	lsls	r5, r5, #2
  34fe80:	5d63      	ldrb	r3, [r4, r5]
  34fe82:	2b00      	cmp	r3, #0
  34fe84:	d100      	bne.n	34fe88 <_ZN7Vehicle8_setFireEi+0x240>
  34fe86:	e75b      	b.n	34fd40 <_ZN7Vehicle8_setFireEi+0xf8>
  34fe88:	26ac      	movs	r6, #172
  34fe8a:	f735 f887 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34fe8e:	00b6      	lsls	r6, r6, #2
  34fe90:	2190      	movs	r1, #144
  34fe92:	2300      	movs	r3, #0
  34fe94:	59a2      	ldr	r2, [r4, r6]
  34fe96:	0049      	lsls	r1, r1, #1
  34fe98:	f01f fbda 	bl	36f650 <_ZN12SoundManager4stopEiif>
  34fe9c:	2301      	movs	r3, #1
  34fe9e:	425b      	negs	r3, r3
  34fea0:	51a3      	str	r3, [r4, r6]
  34fea2:	2300      	movs	r3, #0
  34fea4:	5563      	strb	r3, [r4, r5]
  34fea6:	e74b      	b.n	34fd40 <_ZN7Vehicle8_setFireEi+0xf8>
  34fea8:	f735 f878 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34feac:	23ac      	movs	r3, #172
  34feae:	009b      	lsls	r3, r3, #2
  34feb0:	58e7      	ldr	r7, [r4, r3]
  34feb2:	6823      	ldr	r3, [r4, #0]
  34feb4:	ad06      	add	r5, sp, #24
  34feb6:	1c06      	adds	r6, r0, #0
  34feb8:	1c21      	adds	r1, r4, #0
  34feba:	1c28      	adds	r0, r5, #0
  34febc:	6ddb      	ldr	r3, [r3, #92]
  34febe:	4798      	blx	r3
  34fec0:	2190      	movs	r1, #144
  34fec2:	1c30      	adds	r0, r6, #0
  34fec4:	0049      	lsls	r1, r1, #1
  34fec6:	1c3a      	adds	r2, r7, #0
  34fec8:	1c2b      	adds	r3, r5, #0
  34feca:	f01e fb2b 	bl	36e524 <_ZN12SoundManager12setSourcePosEiiRKN6glitch4core8vector3dIfEE>
  34fece:	e710      	b.n	34fcf2 <_ZN7Vehicle8_setFireEi+0xaa>
  34fed0:	f735 f864 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34fed4:	6823      	ldr	r3, [r4, #0]
  34fed6:	aa09      	add	r2, sp, #36
  34fed8:	4680      	mov	r8, r0
  34feda:	6ddb      	ldr	r3, [r3, #92]
  34fedc:	1c10      	adds	r0, r2, #0
  34fede:	1c21      	adds	r1, r4, #0
  34fee0:	279f      	movs	r7, #159
  34fee2:	4691      	mov	r9, r2
  34fee4:	00bf      	lsls	r7, r7, #2
  34fee6:	4798      	blx	r3
  34fee8:	2301      	movs	r3, #1
  34feea:	4642      	mov	r2, r8
  34feec:	55d3      	strb	r3, [r2, r7]
  34feee:	469a      	mov	sl, r3
  34fef0:	23fe      	movs	r3, #254
  34fef2:	059b      	lsls	r3, r3, #22
  34fef4:	4652      	mov	r2, sl
  34fef6:	2190      	movs	r1, #144
  34fef8:	9300      	str	r3, [sp, #0]
  34fefa:	9202      	str	r2, [sp, #8]
  34fefc:	9303      	str	r3, [sp, #12]
  34fefe:	4640      	mov	r0, r8
  34ff00:	2301      	movs	r3, #1
  34ff02:	0049      	lsls	r1, r1, #1
  34ff04:	464a      	mov	r2, r9
  34ff06:	9601      	str	r6, [sp, #4]
  34ff08:	9604      	str	r6, [sp, #16]
  34ff0a:	f020 fb25 	bl	370558 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE>
  34ff0e:	4643      	mov	r3, r8
  34ff10:	55de      	strb	r6, [r3, r7]
  34ff12:	23ac      	movs	r3, #172
  34ff14:	009b      	lsls	r3, r3, #2
  34ff16:	50e0      	str	r0, [r4, r3]
  34ff18:	3001      	adds	r0, #1
  34ff1a:	d100      	bne.n	34ff1e <_ZN7Vehicle8_setFireEi+0x2d6>
  34ff1c:	e6e9      	b.n	34fcf2 <_ZN7Vehicle8_setFireEi+0xaa>
  34ff1e:	4652      	mov	r2, sl
  34ff20:	5562      	strb	r2, [r4, r5]
  34ff22:	e6e6      	b.n	34fcf2 <_ZN7Vehicle8_setFireEi+0xaa>
  34ff24:	239e      	movs	r3, #158
  34ff26:	009b      	lsls	r3, r3, #2
  34ff28:	58e1      	ldr	r1, [r4, r3]
  34ff2a:	ad0d      	add	r5, sp, #52
  34ff2c:	2384      	movs	r3, #132
  34ff2e:	680a      	ldr	r2, [r1, #0]
  34ff30:	1c28      	adds	r0, r5, #0
  34ff32:	58d3      	ldr	r3, [r2, r3]
  34ff34:	2200      	movs	r2, #0
  34ff36:	4798      	blx	r3
  34ff38:	1c30      	adds	r0, r6, #0
  34ff3a:	1c29      	adds	r1, r5, #0
  34ff3c:	f7f6 fe36 	bl	346bac <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEEaSERKS4_>
  34ff40:	1c28      	adds	r0, r5, #0
  34ff42:	f733 fe3f 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  34ff46:	e738      	b.n	34fdba <_ZN7Vehicle8_setFireEi+0x172>
  34ff48:	6833      	ldr	r3, [r6, #0]
  34ff4a:	1c30      	adds	r0, r6, #0
  34ff4c:	6c9b      	ldr	r3, [r3, #72]
  34ff4e:	e6d5      	b.n	34fcfc <_ZN7Vehicle8_setFireEi+0xb4>
  34ff50:	33333333 	.word	0x33333333
  34ff54:	3fd33333 	.word	0x3fd33333
  34ff58:	00323f2a 	.word	0x00323f2a
  34ff5c:	000033a4 	.word	0x000033a4
