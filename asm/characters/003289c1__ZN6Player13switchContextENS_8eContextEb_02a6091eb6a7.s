/* _ZN6Player13switchContextENS_8eContextEb
 * Player::switchContext(Player::eContext, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70007
 * Address: 0x003289c1  Size: 0x244
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70007
 * Status: analysis listing
 */

003289c0 <_ZN6Player13switchContextENS_8eContextEb>:
  3289c0:	b5f0      	push	{r4, r5, r6, r7, lr}
  3289c2:	465f      	mov	r7, fp
  3289c4:	4656      	mov	r6, sl
  3289c6:	464d      	mov	r5, r9
  3289c8:	4644      	mov	r4, r8
  3289ca:	b4f0      	push	{r4, r5, r6, r7}
  3289cc:	4e86      	ldr	r6, [pc, #536]	(328be8 <_ZN6Player13switchContextENS_8eContextEb+0x228>)
  3289ce:	1c04      	adds	r4, r0, #0
  3289d0:	4d86      	ldr	r5, [pc, #536]	(328bec <_ZN6Player13switchContextENS_8eContextEb+0x22c>)
  3289d2:	5980      	ldr	r0, [r0, r6]
  3289d4:	b097      	sub	sp, #92
  3289d6:	447d      	add	r5, pc
  3289d8:	4681      	mov	r9, r0
  3289da:	1c0f      	adds	r7, r1, #0
  3289dc:	4693      	mov	fp, r2
  3289de:	4589      	cmp	r9, r1
  3289e0:	d100      	bne.n	3289e4 <_ZN6Player13switchContextENS_8eContextEb+0x24>
  3289e2:	e0d0      	b.n	328b86 <_ZN6Player13switchContextENS_8eContextEb+0x1c6>
  3289e4:	f7a5 f9b8 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  3289e8:	6840      	ldr	r0, [r0, #4]
  3289ea:	f7bc f9b1 	bl	2e4d50 <_ZNK7Mission8getStateEv>
  3289ee:	2804      	cmp	r0, #4
  3289f0:	d00c      	beq.n	328a0c <_ZN6Player13switchContextENS_8eContextEb+0x4c>
  3289f2:	f7e0 f9c9 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  3289f6:	2301      	movs	r3, #1
  3289f8:	59a2      	ldr	r2, [r4, r6]
  3289fa:	2100      	movs	r1, #0
  3289fc:	425b      	negs	r3, r3
  3289fe:	f7df f87b 	bl	307af8 <_ZN13ScriptManager20freezeRunningScriptsEPK6ScriptN6Player8eContextEi>
  328a02:	51a7      	str	r7, [r4, r6]
  328a04:	f7e0 f9c0 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  328a08:	f7de ff12 	bl	307830 <_ZN13ScriptManager19unlockFrozenScriptsEv>
  328a0c:	4b76      	ldr	r3, [pc, #472]	(328be8 <_ZN6Player13switchContextENS_8eContextEb+0x228>)
  328a0e:	50e7      	str	r7, [r4, r3]
  328a10:	f759 fcfa 	bl	282408 <_ZN11Application11GetInstanceEv>
  328a14:	4669      	mov	r1, sp
  328a16:	466a      	mov	r2, sp
  328a18:	2300      	movs	r3, #0
  328a1a:	3234      	adds	r2, #52
  328a1c:	3144      	adds	r1, #68
  328a1e:	9311      	str	r3, [sp, #68]
  328a20:	604b      	str	r3, [r1, #4]
  328a22:	608b      	str	r3, [r1, #8]
  328a24:	930d      	str	r3, [sp, #52]
  328a26:	6053      	str	r3, [r2, #4]
  328a28:	6093      	str	r3, [r2, #8]
  328a2a:	23fe      	movs	r3, #254
  328a2c:	059b      	lsls	r3, r3, #22
  328a2e:	900a      	str	r0, [sp, #40]
  328a30:	9109      	str	r1, [sp, #36]
  328a32:	9207      	str	r2, [sp, #28]
  328a34:	60d3      	str	r3, [r2, #12]
  328a36:	6960      	ldr	r0, [r4, #20]
  328a38:	2800      	cmp	r0, #0
  328a3a:	d018      	beq.n	328a6e <_ZN6Player13switchContextENS_8eContextEb+0xae>
  328a3c:	6802      	ldr	r2, [r0, #0]
  328a3e:	23a0      	movs	r3, #160
  328a40:	58d3      	ldr	r3, [r2, r3]
  328a42:	4798      	blx	r3
  328a44:	6803      	ldr	r3, [r0, #0]
  328a46:	9e09      	ldr	r6, [sp, #36]
  328a48:	9311      	str	r3, [sp, #68]
  328a4a:	6843      	ldr	r3, [r0, #4]
  328a4c:	6073      	str	r3, [r6, #4]
  328a4e:	6883      	ldr	r3, [r0, #8]
  328a50:	60b3      	str	r3, [r6, #8]
  328a52:	6960      	ldr	r0, [r4, #20]
  328a54:	2398      	movs	r3, #152
  328a56:	6802      	ldr	r2, [r0, #0]
  328a58:	58d3      	ldr	r3, [r2, r3]
  328a5a:	4798      	blx	r3
  328a5c:	6803      	ldr	r3, [r0, #0]
  328a5e:	9f07      	ldr	r7, [sp, #28]
  328a60:	930d      	str	r3, [sp, #52]
  328a62:	6843      	ldr	r3, [r0, #4]
  328a64:	607b      	str	r3, [r7, #4]
  328a66:	6883      	ldr	r3, [r0, #8]
  328a68:	60bb      	str	r3, [r7, #8]
  328a6a:	68c3      	ldr	r3, [r0, #12]
  328a6c:	60fb      	str	r3, [r7, #12]
  328a6e:	f75f fdd5 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  328a72:	f7a1 fa19 	bl	2c9ea8 <_ZN18WantedLevelManager16resetWantedLevelEv>
  328a76:	485c      	ldr	r0, [pc, #368]	(328be8 <_ZN6Player13switchContextENS_8eContextEb+0x228>)
  328a78:	21eb      	movs	r1, #235
  328a7a:	0049      	lsls	r1, r1, #1
  328a7c:	5823      	ldr	r3, [r4, r0]
  328a7e:	4682      	mov	sl, r0
  328a80:	185a      	adds	r2, r3, r1
  328a82:	0092      	lsls	r2, r2, #2
  328a84:	5910      	ldr	r0, [r2, r4]
  328a86:	2800      	cmp	r0, #0
  328a88:	d100      	bne.n	328a8c <_ZN6Player13switchContextENS_8eContextEb+0xcc>
  328a8a:	e083      	b.n	328b94 <_ZN6Player13switchContextENS_8eContextEb+0x1d4>
  328a8c:	00da      	lsls	r2, r3, #3
  328a8e:	1ad2      	subs	r2, r2, r3
  328a90:	0092      	lsls	r2, r2, #2
  328a92:	23ec      	movs	r3, #236
  328a94:	26bb      	movs	r6, #187
  328a96:	18a2      	adds	r2, r4, r2
  328a98:	00db      	lsls	r3, r3, #3
  328a9a:	00b6      	lsls	r6, r6, #2
  328a9c:	6160      	str	r0, [r4, #20]
  328a9e:	189b      	adds	r3, r3, r2
  328aa0:	1936      	adds	r6, r6, r4
  328aa2:	cb86      	ldmia	r3!, {r1, r2, r7}
  328aa4:	c686      	stmia	r6!, {r1, r2, r7}
  328aa6:	cb86      	ldmia	r3!, {r1, r2, r7}
  328aa8:	c686      	stmia	r6!, {r1, r2, r7}
  328aaa:	681a      	ldr	r2, [r3, #0]
  328aac:	1d23      	adds	r3, r4, #4
  328aae:	4698      	mov	r8, r3
  328ab0:	6032      	str	r2, [r6, #0]
  328ab2:	6802      	ldr	r2, [r0, #0]
  328ab4:	239c      	movs	r3, #156
  328ab6:	9907      	ldr	r1, [sp, #28]
  328ab8:	58d3      	ldr	r3, [r2, r3]
  328aba:	4798      	blx	r3
  328abc:	6960      	ldr	r0, [r4, #20]
  328abe:	4f4c      	ldr	r7, [pc, #304]	(328bf0 <_ZN6Player13switchContextENS_8eContextEb+0x230>)
  328ac0:	23a4      	movs	r3, #164
  328ac2:	6802      	ldr	r2, [r0, #0]
  328ac4:	9909      	ldr	r1, [sp, #36]
  328ac6:	58d3      	ldr	r3, [r2, r3]
  328ac8:	4798      	blx	r3
  328aca:	59e6      	ldr	r6, [r4, r7]
  328acc:	2390      	movs	r3, #144
  328ace:	58f0      	ldr	r0, [r6, r3]
  328ad0:	2800      	cmp	r0, #0
  328ad2:	d002      	beq.n	328ada <_ZN6Player13switchContextENS_8eContextEb+0x11a>
  328ad4:	f758 fca6 	bl	281424 <_ZdlPv>
  328ad8:	59e6      	ldr	r6, [r4, r7]
  328ada:	4946      	ldr	r1, [pc, #280]	(328bf4 <_ZN6Player13switchContextENS_8eContextEb+0x234>)
  328adc:	4a46      	ldr	r2, [pc, #280]	(328bf8 <_ZN6Player13switchContextENS_8eContextEb+0x238>)
  328ade:	2300      	movs	r3, #0
  328ae0:	1869      	adds	r1, r5, r1
  328ae2:	2024      	movs	r0, #36
  328ae4:	f758 fd1c 	bl	281520 <_Z11CustomAllocjPKcii>
  328ae8:	2300      	movs	r3, #0
  328aea:	2201      	movs	r2, #1
  328aec:	9300      	str	r3, [sp, #0]
  328aee:	9301      	str	r3, [sp, #4]
  328af0:	4252      	negs	r2, r2
  328af2:	2300      	movs	r3, #0
  328af4:	9203      	str	r2, [sp, #12]
  328af6:	4641      	mov	r1, r8
  328af8:	1c1a      	adds	r2, r3, #0
  328afa:	469a      	mov	sl, r3
  328afc:	1c07      	adds	r7, r0, #0
  328afe:	9302      	str	r3, [sp, #8]
  328b00:	9304      	str	r3, [sp, #16]
  328b02:	9305      	str	r3, [sp, #20]
  328b04:	f765 fe5a 	bl	28e7bc <_ZN13Box2DUserInfoC1EP11LevelObjectffffbPvff>
  328b08:	2390      	movs	r3, #144
  328b0a:	50f7      	str	r7, [r6, r3]
  328b0c:	6862      	ldr	r2, [r4, #4]
  328b0e:	2106      	movs	r1, #6
  328b10:	9100      	str	r1, [sp, #0]
  328b12:	4656      	mov	r6, sl
  328b14:	217d      	movs	r1, #125
  328b16:	23c4      	movs	r3, #196
  328b18:	9101      	str	r1, [sp, #4]
  328b1a:	005b      	lsls	r3, r3, #1
  328b1c:	9602      	str	r6, [sp, #8]
  328b1e:	58d6      	ldr	r6, [r2, r3]
  328b20:	22fe      	movs	r2, #254
  328b22:	2153      	movs	r1, #83
  328b24:	0592      	lsls	r2, r2, #22
  328b26:	2300      	movs	r3, #0
  328b28:	4640      	mov	r0, r8
  328b2a:	47b0      	blx	r6
  328b2c:	4640      	mov	r0, r8
  328b2e:	f7e7 ffc9 	bl	310ac4 <_ZN9Character15resetCollisionsEv>
  328b32:	4b32      	ldr	r3, [pc, #200]	(328bfc <_ZN6Player13switchContextENS_8eContextEb+0x23c>)
  328b34:	58eb      	ldr	r3, [r5, r3]
  328b36:	4d2c      	ldr	r5, [pc, #176]	(328be8 <_ZN6Player13switchContextENS_8eContextEb+0x228>)
  328b38:	6818      	ldr	r0, [r3, #0]
  328b3a:	5961      	ldr	r1, [r4, r5]
  328b3c:	424b      	negs	r3, r1
  328b3e:	4159      	adcs	r1, r3
  328b40:	f78d f8d6 	bl	2b5cf0 <_ZN11CHudManager8showCashEb>
  328b44:	5963      	ldr	r3, [r4, r5]
  328b46:	2b01      	cmp	r3, #1
  328b48:	d001      	beq.n	328b4e <_ZN6Player13switchContextENS_8eContextEb+0x18e>
  328b4a:	f765 ffd5 	bl	28eaf8 <_ZN9GS3DStuff16getSkyBoxTextureEv>
  328b4e:	f792 fa6f 	bl	2bb030 <_ZN3Map11getInstanceEv>
  328b52:	4b25      	ldr	r3, [pc, #148]	(328be8 <_ZN6Player13switchContextENS_8eContextEb+0x228>)
  328b54:	465f      	mov	r7, fp
  328b56:	58e1      	ldr	r1, [r4, r3]
  328b58:	3901      	subs	r1, #1
  328b5a:	424b      	negs	r3, r1
  328b5c:	4159      	adcs	r1, r3
  328b5e:	f792 fb5b 	bl	2bb218 <_ZN3Map6setMapENS_8eMapTypeE>
  328b62:	2f00      	cmp	r7, #0
  328b64:	d00f      	beq.n	328b86 <_ZN6Player13switchContextENS_8eContextEb+0x1c6>
  328b66:	4648      	mov	r0, r9
  328b68:	3001      	adds	r0, #1
  328b6a:	d00c      	beq.n	328b86 <_ZN6Player13switchContextENS_8eContextEb+0x1c6>
  328b6c:	ac14      	add	r4, sp, #80
  328b6e:	1c20      	adds	r0, r4, #0
  328b70:	f7a3 f96a 	bl	2cbe48 <_ZN8SaveGameC1Ev>
  328b74:	f7a2 fb42 	bl	2cb1fc <_ZN8SaveGame18GetDefaultFilenameEv>
  328b78:	1c01      	adds	r1, r0, #0
  328b7a:	1c20      	adds	r0, r4, #0
  328b7c:	f7a2 fdd2 	bl	2cb724 <_ZN8SaveGame13SampleAndSaveEPKc>
  328b80:	1c20      	adds	r0, r4, #0
  328b82:	f7a3 f937 	bl	2cbdf4 <_ZN8SaveGameD1Ev>
  328b86:	b017      	add	sp, #92
  328b88:	bc3c      	pop	{r2, r3, r4, r5}
  328b8a:	4690      	mov	r8, r2
  328b8c:	4699      	mov	r9, r3
  328b8e:	46a2      	mov	sl, r4
  328b90:	46ab      	mov	fp, r5
  328b92:	bdf0      	pop	{r4, r5, r6, r7, pc}
  328b94:	6963      	ldr	r3, [r4, #20]
  328b96:	4656      	mov	r6, sl
  328b98:	27ec      	movs	r7, #236
  328b9a:	5113      	str	r3, [r2, r4]
  328b9c:	23bb      	movs	r3, #187
  328b9e:	009b      	lsls	r3, r3, #2
  328ba0:	1d22      	adds	r2, r4, #4
  328ba2:	18e3      	adds	r3, r4, r3
  328ba4:	1c10      	adds	r0, r2, #0
  328ba6:	1c19      	adds	r1, r3, #0
  328ba8:	930b      	str	r3, [sp, #44]
  328baa:	4690      	mov	r8, r2
  328bac:	2301      	movs	r3, #1
  328bae:	2200      	movs	r2, #0
  328bb0:	f7e8 fac0 	bl	311134 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb>
  328bb4:	59a3      	ldr	r3, [r4, r6]
  328bb6:	9a0b      	ldr	r2, [sp, #44]
  328bb8:	00ff      	lsls	r7, r7, #3
  328bba:	00d9      	lsls	r1, r3, #3
  328bbc:	1ac9      	subs	r1, r1, r3
  328bbe:	0089      	lsls	r1, r1, #2
  328bc0:	1861      	adds	r1, r4, r1
  328bc2:	187f      	adds	r7, r7, r1
  328bc4:	1c3b      	adds	r3, r7, #0
  328bc6:	ca43      	ldmia	r2!, {r0, r1, r6}
  328bc8:	c343      	stmia	r3!, {r0, r1, r6}
  328bca:	ca83      	ldmia	r2!, {r0, r1, r7}
  328bcc:	c383      	stmia	r3!, {r0, r1, r7}
  328bce:	6812      	ldr	r2, [r2, #0]
  328bd0:	601a      	str	r2, [r3, #0]
  328bd2:	9a0a      	ldr	r2, [sp, #40]
  328bd4:	4b0a      	ldr	r3, [pc, #40]	(328c00 <_ZN6Player13switchContextENS_8eContextEb+0x240>)
  328bd6:	6961      	ldr	r1, [r4, #20]
  328bd8:	58d3      	ldr	r3, [r2, r3]
  328bda:	69db      	ldr	r3, [r3, #28]
  328bdc:	6858      	ldr	r0, [r3, #4]
  328bde:	6803      	ldr	r3, [r0, #0]
  328be0:	6ddb      	ldr	r3, [r3, #92]
  328be2:	4798      	blx	r3
  328be4:	6960      	ldr	r0, [r4, #20]
  328be6:	e764      	b.n	328ab2 <_ZN6Player13switchContextENS_8eContextEb+0xf2>
  328be8:	00000754 	.word	0x00000754
  328bec:	0034b1ae 	.word	0x0034b1ae
  328bf0:	00000554 	.word	0x00000554
  328bf4:	fff4a3f4 	.word	0xfff4a3f4
  328bf8:	0000058a 	.word	0x0000058a
  328bfc:	000034a4 	.word	0x000034a4
  328c00:	000179bc 	.word	0x000179bc
