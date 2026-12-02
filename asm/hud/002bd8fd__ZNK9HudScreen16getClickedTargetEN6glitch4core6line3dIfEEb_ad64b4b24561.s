/* _ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb
 * HudScreen::getClickedTarget(glitch::core::line3d<float>, bool) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68959
 * Address: 0x002bd8fd  Size: 0x2d8
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudScreen; source-marker subsystem differs:ui
 * Source file candidate: Screen.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68959
 * Status: analysis listing
 */

002bd8fc <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb>:
  2bd8fc:	b5f0      	push	{r4, r5, r6, r7, lr}
  2bd8fe:	465f      	mov	r7, fp
  2bd900:	4656      	mov	r6, sl
  2bd902:	464d      	mov	r5, r9
  2bd904:	4644      	mov	r4, r8
  2bd906:	b4f0      	push	{r4, r5, r6, r7}
  2bd908:	4bad      	ldr	r3, [pc, #692]	(2bdbc0 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x2c4>)
  2bd90a:	b09f      	sub	sp, #124
  2bd90c:	9101      	str	r1, [sp, #4]
  2bd90e:	447b      	add	r3, pc
  2bd910:	9306      	str	r3, [sp, #24]
  2bd912:	9906      	ldr	r1, [sp, #24]
  2bd914:	4bab      	ldr	r3, [pc, #684]	(2bdbc4 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x2c8>)
  2bd916:	9208      	str	r2, [sp, #32]
  2bd918:	58cb      	ldr	r3, [r1, r3]
  2bd91a:	2100      	movs	r1, #0
  2bd91c:	6818      	ldr	r0, [r3, #0]
  2bd91e:	f7e0 f89f 	bl	29da60 <_ZN17GameObjectManager8GetFirstEi>
  2bd922:	1e04      	subs	r4, r0, #0
  2bd924:	d100      	bne.n	2bd928 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x2c>
  2bd926:	e11c      	b.n	2bdb62 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x266>
  2bd928:	4aa7      	ldr	r2, [pc, #668]	(2bdbc8 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x2cc>)
  2bd92a:	238e      	movs	r3, #142
  2bd92c:	005b      	lsls	r3, r3, #1
  2bd92e:	9207      	str	r2, [sp, #28]
  2bd930:	930b      	str	r3, [sp, #44]
  2bd932:	e00b      	b.n	2bd94c <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x50>
  2bd934:	9b06      	ldr	r3, [sp, #24]
  2bd936:	9907      	ldr	r1, [sp, #28]
  2bd938:	585a      	ldr	r2, [r3, r1]
  2bd93a:	2124      	movs	r1, #36
  2bd93c:	5c63      	ldrb	r3, [r4, r1]
  2bd93e:	56d3      	ldrsb	r3, [r2, r3]
  2bd940:	2b08      	cmp	r3, #8
  2bd942:	d006      	beq.n	2bd952 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x56>
  2bd944:	68e4      	ldr	r4, [r4, #12]
  2bd946:	2c00      	cmp	r4, #0
  2bd948:	d100      	bne.n	2bd94c <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x50>
  2bd94a:	e10a      	b.n	2bdb62 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x266>
  2bd94c:	9908      	ldr	r1, [sp, #32]
  2bd94e:	2900      	cmp	r1, #0
  2bd950:	d1f0      	bne.n	2bd934 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x38>
  2bd952:	1c20      	adds	r0, r4, #0
  2bd954:	f7e1 fee4 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  2bd958:	2800      	cmp	r0, #0
  2bd95a:	d0f3      	beq.n	2bd944 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x48>
  2bd95c:	6923      	ldr	r3, [r4, #16]
  2bd95e:	2b00      	cmp	r3, #0
  2bd960:	d0f0      	beq.n	2bd944 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x48>
  2bd962:	9a0b      	ldr	r2, [sp, #44]
  2bd964:	2101      	movs	r1, #1
  2bd966:	589b      	ldr	r3, [r3, r2]
  2bd968:	420b      	tst	r3, r1
  2bd96a:	d0eb      	beq.n	2bd944 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x48>
  2bd96c:	1c20      	adds	r0, r4, #0
  2bd96e:	f7e2 f8d7 	bl	29fb20 <_ZN11LevelObject17isVisibleOnScreenEv>
  2bd972:	2800      	cmp	r0, #0
  2bd974:	d0e6      	beq.n	2bd944 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x48>
  2bd976:	88a3      	ldrh	r3, [r4, #4]
  2bd978:	2204      	movs	r2, #4
  2bd97a:	4213      	tst	r3, r2
  2bd97c:	d0e2      	beq.n	2bd944 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x48>
  2bd97e:	6823      	ldr	r3, [r4, #0]
  2bd980:	2188      	movs	r1, #136
  2bd982:	1c20      	adds	r0, r4, #0
  2bd984:	585b      	ldr	r3, [r3, r1]
  2bd986:	4798      	blx	r3
  2bd988:	2800      	cmp	r0, #0
  2bd98a:	d1db      	bne.n	2bd944 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x48>
  2bd98c:	9b06      	ldr	r3, [sp, #24]
  2bd98e:	9907      	ldr	r1, [sp, #28]
  2bd990:	585a      	ldr	r2, [r3, r1]
  2bd992:	2124      	movs	r1, #36
  2bd994:	5c63      	ldrb	r3, [r4, r1]
  2bd996:	56d3      	ldrsb	r3, [r2, r3]
  2bd998:	2b08      	cmp	r3, #8
  2bd99a:	d100      	bne.n	2bd99e <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0xa2>
  2bd99c:	e109      	b.n	2bdbb2 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x2b6>
  2bd99e:	6822      	ldr	r2, [r4, #0]
  2bd9a0:	2398      	movs	r3, #152
  2bd9a2:	1c20      	adds	r0, r4, #0
  2bd9a4:	58d3      	ldr	r3, [r2, r3]
  2bd9a6:	4798      	blx	r3
  2bd9a8:	1e06      	subs	r6, r0, #0
  2bd9aa:	d0cb      	beq.n	2bd944 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x48>
  2bd9ac:	6823      	ldr	r3, [r4, #0]
  2bd9ae:	ad19      	add	r5, sp, #100
  2bd9b0:	1c28      	adds	r0, r5, #0
  2bd9b2:	6ddb      	ldr	r3, [r3, #92]
  2bd9b4:	1c21      	adds	r1, r4, #0
  2bd9b6:	4798      	blx	r3
  2bd9b8:	9a01      	ldr	r2, [sp, #4]
  2bd9ba:	9819      	ldr	r0, [sp, #100]
  2bd9bc:	6811      	ldr	r1, [r2, #0]
  2bd9be:	f7c0 ef72 	blx	27e8a4 <_stack+0x1fe8a4>
  2bd9c2:	9b01      	ldr	r3, [sp, #4]
  2bd9c4:	1c07      	adds	r7, r0, #0
  2bd9c6:	6868      	ldr	r0, [r5, #4]
  2bd9c8:	6859      	ldr	r1, [r3, #4]
  2bd9ca:	f7c0 ef6c 	blx	27e8a4 <_stack+0x1fe8a4>
  2bd9ce:	9a01      	ldr	r2, [sp, #4]
  2bd9d0:	4680      	mov	r8, r0
  2bd9d2:	68a8      	ldr	r0, [r5, #8]
  2bd9d4:	6891      	ldr	r1, [r2, #8]
  2bd9d6:	f7c0 ef66 	blx	27e8a4 <_stack+0x1fe8a4>
  2bd9da:	1c39      	adds	r1, r7, #0
  2bd9dc:	1c05      	adds	r5, r0, #0
  2bd9de:	1c38      	adds	r0, r7, #0
  2bd9e0:	f7c1 ebd4 	blx	27f18c <_stack+0x1ff18c>
  2bd9e4:	4641      	mov	r1, r8
  2bd9e6:	1c07      	adds	r7, r0, #0
  2bd9e8:	4640      	mov	r0, r8
  2bd9ea:	f7c1 ebd0 	blx	27f18c <_stack+0x1ff18c>
  2bd9ee:	1c01      	adds	r1, r0, #0
  2bd9f0:	1c38      	adds	r0, r7, #0
  2bd9f2:	f7c1 eaf4 	blx	27efdc <_stack+0x1fefdc>
  2bd9f6:	1c29      	adds	r1, r5, #0
  2bd9f8:	1c07      	adds	r7, r0, #0
  2bd9fa:	1c28      	adds	r0, r5, #0
  2bd9fc:	f7c1 ebc6 	blx	27f18c <_stack+0x1ff18c>
  2bda00:	1c01      	adds	r1, r0, #0
  2bda02:	1c38      	adds	r0, r7, #0
  2bda04:	f7c1 eaea 	blx	27efdc <_stack+0x1fefdc>
  2bda08:	4970      	ldr	r1, [pc, #448]	(2bdbcc <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x2d0>)
  2bda0a:	f7c1 eb54 	blx	27f0b4 <_stack+0x1ff0b4>
  2bda0e:	9b06      	ldr	r3, [sp, #24]
  2bda10:	9907      	ldr	r1, [sp, #28]
  2bda12:	1c05      	adds	r5, r0, #0
  2bda14:	585a      	ldr	r2, [r3, r1]
  2bda16:	2124      	movs	r1, #36
  2bda18:	5c63      	ldrb	r3, [r4, r1]
  2bda1a:	56d3      	ldrsb	r3, [r2, r3]
  2bda1c:	2b08      	cmp	r3, #8
  2bda1e:	d100      	bne.n	2bda22 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x126>
  2bda20:	e0b7      	b.n	2bdb92 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x296>
  2bda22:	1c20      	adds	r0, r4, #0
  2bda24:	f7df fea6 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2bda28:	2800      	cmp	r0, #0
  2bda2a:	d100      	bne.n	2bda2e <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x132>
  2bda2c:	e0a1      	b.n	2bdb72 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x276>
  2bda2e:	6833      	ldr	r3, [r6, #0]
  2bda30:	1c30      	adds	r0, r6, #0
  2bda32:	6b5b      	ldr	r3, [r3, #52]
  2bda34:	4798      	blx	r3
  2bda36:	6842      	ldr	r2, [r0, #4]
  2bda38:	6883      	ldr	r3, [r0, #8]
  2bda3a:	68c1      	ldr	r1, [r0, #12]
  2bda3c:	6807      	ldr	r7, [r0, #0]
  2bda3e:	4690      	mov	r8, r2
  2bda40:	6902      	ldr	r2, [r0, #16]
  2bda42:	6940      	ldr	r0, [r0, #20]
  2bda44:	469a      	mov	sl, r3
  2bda46:	4689      	mov	r9, r1
  2bda48:	4693      	mov	fp, r2
  2bda4a:	9002      	str	r0, [sp, #8]
  2bda4c:	1c38      	adds	r0, r7, #0
  2bda4e:	4649      	mov	r1, r9
  2bda50:	f7c1 eac4 	blx	27efdc <_stack+0x1fefdc>
  2bda54:	21fc      	movs	r1, #252
  2bda56:	0589      	lsls	r1, r1, #22
  2bda58:	f7c1 eb98 	blx	27f18c <_stack+0x1ff18c>
  2bda5c:	4659      	mov	r1, fp
  2bda5e:	9003      	str	r0, [sp, #12]
  2bda60:	4640      	mov	r0, r8
  2bda62:	f7c1 eabc 	blx	27efdc <_stack+0x1fefdc>
  2bda66:	21fc      	movs	r1, #252
  2bda68:	0589      	lsls	r1, r1, #22
  2bda6a:	f7c1 eb90 	blx	27f18c <_stack+0x1ff18c>
  2bda6e:	4651      	mov	r1, sl
  2bda70:	9004      	str	r0, [sp, #16]
  2bda72:	9802      	ldr	r0, [sp, #8]
  2bda74:	f7c1 eab2 	blx	27efdc <_stack+0x1fefdc>
  2bda78:	21fc      	movs	r1, #252
  2bda7a:	0589      	lsls	r1, r1, #22
  2bda7c:	f7c1 eb86 	blx	27f18c <_stack+0x1ff18c>
  2bda80:	9903      	ldr	r1, [sp, #12]
  2bda82:	9005      	str	r0, [sp, #20]
  2bda84:	1c38      	adds	r0, r7, #0
  2bda86:	f7c0 ef0e 	blx	27e8a4 <_stack+0x1fe8a4>
  2bda8a:	9904      	ldr	r1, [sp, #16]
  2bda8c:	9016      	str	r0, [sp, #88]
  2bda8e:	4640      	mov	r0, r8
  2bda90:	f7c0 ef08 	blx	27e8a4 <_stack+0x1fe8a4>
  2bda94:	ae16      	add	r6, sp, #88
  2bda96:	6070      	str	r0, [r6, #4]
  2bda98:	9905      	ldr	r1, [sp, #20]
  2bda9a:	4650      	mov	r0, sl
  2bda9c:	f7c0 ef02 	blx	27e8a4 <_stack+0x1fe8a4>
  2bdaa0:	60b0      	str	r0, [r6, #8]
  2bdaa2:	1c30      	adds	r0, r6, #0
  2bdaa4:	f7d2 f9e8 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2bdaa8:	1c06      	adds	r6, r0, #0
  2bdaaa:	6831      	ldr	r1, [r6, #0]
  2bdaac:	1c28      	adds	r0, r5, #0
  2bdaae:	f7c1 eb6e 	blx	27f18c <_stack+0x1ff18c>
  2bdab2:	1c01      	adds	r1, r0, #0
  2bdab4:	1c38      	adds	r0, r7, #0
  2bdab6:	f7c1 ea92 	blx	27efdc <_stack+0x1fefdc>
  2bdaba:	9009      	str	r0, [sp, #36]
  2bdabc:	6871      	ldr	r1, [r6, #4]
  2bdabe:	1c28      	adds	r0, r5, #0
  2bdac0:	f7c1 eb64 	blx	27f18c <_stack+0x1ff18c>
  2bdac4:	1c01      	adds	r1, r0, #0
  2bdac6:	4640      	mov	r0, r8
  2bdac8:	f7c1 ea88 	blx	27efdc <_stack+0x1fefdc>
  2bdacc:	900a      	str	r0, [sp, #40]
  2bdace:	68b1      	ldr	r1, [r6, #8]
  2bdad0:	1c28      	adds	r0, r5, #0
  2bdad2:	f7c1 eb5c 	blx	27f18c <_stack+0x1ff18c>
  2bdad6:	1c01      	adds	r1, r0, #0
  2bdad8:	4650      	mov	r0, sl
  2bdada:	f7c1 ea80 	blx	27efdc <_stack+0x1fefdc>
  2bdade:	9903      	ldr	r1, [sp, #12]
  2bdae0:	4682      	mov	sl, r0
  2bdae2:	4648      	mov	r0, r9
  2bdae4:	f7c0 eede 	blx	27e8a4 <_stack+0x1fe8a4>
  2bdae8:	9904      	ldr	r1, [sp, #16]
  2bdaea:	9013      	str	r0, [sp, #76]
  2bdaec:	4658      	mov	r0, fp
  2bdaee:	f7c0 eeda 	blx	27e8a4 <_stack+0x1fe8a4>
  2bdaf2:	ae13      	add	r6, sp, #76
  2bdaf4:	6070      	str	r0, [r6, #4]
  2bdaf6:	9905      	ldr	r1, [sp, #20]
  2bdaf8:	9802      	ldr	r0, [sp, #8]
  2bdafa:	f7c0 eed4 	blx	27e8a4 <_stack+0x1fe8a4>
  2bdafe:	60b0      	str	r0, [r6, #8]
  2bdb00:	1c30      	adds	r0, r6, #0
  2bdb02:	f7d2 f9b9 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2bdb06:	1c06      	adds	r6, r0, #0
  2bdb08:	6831      	ldr	r1, [r6, #0]
  2bdb0a:	1c28      	adds	r0, r5, #0
  2bdb0c:	f7c1 eb3e 	blx	27f18c <_stack+0x1ff18c>
  2bdb10:	4649      	mov	r1, r9
  2bdb12:	f7c1 ea64 	blx	27efdc <_stack+0x1fefdc>
  2bdb16:	6871      	ldr	r1, [r6, #4]
  2bdb18:	4680      	mov	r8, r0
  2bdb1a:	1c28      	adds	r0, r5, #0
  2bdb1c:	f7c1 eb36 	blx	27f18c <_stack+0x1ff18c>
  2bdb20:	1c01      	adds	r1, r0, #0
  2bdb22:	4658      	mov	r0, fp
  2bdb24:	f7c1 ea5a 	blx	27efdc <_stack+0x1fefdc>
  2bdb28:	68b1      	ldr	r1, [r6, #8]
  2bdb2a:	1c07      	adds	r7, r0, #0
  2bdb2c:	1c28      	adds	r0, r5, #0
  2bdb2e:	f7c1 eb2e 	blx	27f18c <_stack+0x1ff18c>
  2bdb32:	1c01      	adds	r1, r0, #0
  2bdb34:	9802      	ldr	r0, [sp, #8]
  2bdb36:	f7c1 ea52 	blx	27efdc <_stack+0x1fefdc>
  2bdb3a:	9909      	ldr	r1, [sp, #36]
  2bdb3c:	9a0a      	ldr	r2, [sp, #40]
  2bdb3e:	ab0d      	add	r3, sp, #52
  2bdb40:	910d      	str	r1, [sp, #52]
  2bdb42:	605a      	str	r2, [r3, #4]
  2bdb44:	4651      	mov	r1, sl
  2bdb46:	4642      	mov	r2, r8
  2bdb48:	6099      	str	r1, [r3, #8]
  2bdb4a:	60da      	str	r2, [r3, #12]
  2bdb4c:	6158      	str	r0, [r3, #20]
  2bdb4e:	611f      	str	r7, [r3, #16]
  2bdb50:	1c18      	adds	r0, r3, #0
  2bdb52:	9901      	ldr	r1, [sp, #4]
  2bdb54:	aa1d      	add	r2, sp, #116
  2bdb56:	ab1c      	add	r3, sp, #112
  2bdb58:	f7e6 fd5c 	bl	2a4614 <_ZNK6glitch4core8aabbox3dIfE21intersectsWithSegmentERKNS0_6line3dIfEERfS7_>
  2bdb5c:	2800      	cmp	r0, #0
  2bdb5e:	d100      	bne.n	2bdb62 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x266>
  2bdb60:	e6f0      	b.n	2bd944 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x48>
  2bdb62:	b01f      	add	sp, #124
  2bdb64:	1c20      	adds	r0, r4, #0
  2bdb66:	bc3c      	pop	{r2, r3, r4, r5}
  2bdb68:	4690      	mov	r8, r2
  2bdb6a:	4699      	mov	r9, r3
  2bdb6c:	46a2      	mov	sl, r4
  2bdb6e:	46ab      	mov	fp, r5
  2bdb70:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2bdb72:	6833      	ldr	r3, [r6, #0]
  2bdb74:	1c30      	adds	r0, r6, #0
  2bdb76:	6b1b      	ldr	r3, [r3, #48]
  2bdb78:	4798      	blx	r3
  2bdb7a:	6843      	ldr	r3, [r0, #4]
  2bdb7c:	6881      	ldr	r1, [r0, #8]
  2bdb7e:	68c2      	ldr	r2, [r0, #12]
  2bdb80:	6807      	ldr	r7, [r0, #0]
  2bdb82:	4698      	mov	r8, r3
  2bdb84:	6903      	ldr	r3, [r0, #16]
  2bdb86:	6940      	ldr	r0, [r0, #20]
  2bdb88:	468a      	mov	sl, r1
  2bdb8a:	4691      	mov	r9, r2
  2bdb8c:	469b      	mov	fp, r3
  2bdb8e:	9002      	str	r0, [sp, #8]
  2bdb90:	e75c      	b.n	2bda4c <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x150>
  2bdb92:	9a06      	ldr	r2, [sp, #24]
  2bdb94:	4b0e      	ldr	r3, [pc, #56]	(2bdbd0 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x2d4>)
  2bdb96:	2101      	movs	r1, #1
  2bdb98:	58d3      	ldr	r3, [r2, r3]
  2bdb9a:	681a      	ldr	r2, [r3, #0]
  2bdb9c:	23b1      	movs	r3, #177
  2bdb9e:	00db      	lsls	r3, r3, #3
  2bdba0:	58d3      	ldr	r3, [r2, r3]
  2bdba2:	420b      	tst	r3, r1
  2bdba4:	d100      	bne.n	2bdba8 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x2ac>
  2bdba6:	e73c      	b.n	2bda22 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x126>
  2bdba8:	1c29      	adds	r1, r5, #0
  2bdbaa:	f7c1 ea18 	blx	27efdc <_stack+0x1fefdc>
  2bdbae:	1c05      	adds	r5, r0, #0
  2bdbb0:	e737      	b.n	2bda22 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x126>
  2bdbb2:	1c20      	adds	r0, r4, #0
  2bdbb4:	f7d0 fdcc 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  2bdbb8:	2800      	cmp	r0, #0
  2bdbba:	d100      	bne.n	2bdbbe <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x2c2>
  2bdbbc:	e6ef      	b.n	2bd99e <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0xa2>
  2bdbbe:	e6c1      	b.n	2bd944 <_ZNK9HudScreen16getClickedTargetEN6glitch4core6line3dIfEEb+0x48>
  2bdbc0:	003b6276 	.word	0x003b6276
  2bdbc4:	000021ac 	.word	0x000021ac
  2bdbc8:	000005a4 	.word	0x000005a4
  2bdbcc:	471c4000 	.word	0x471c4000
  2bdbd0:	00002844 	.word	0x00002844
