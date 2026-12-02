/* _ZN7Vehicle13grabSceneNodeEiPPPv
 * Vehicle::grabSceneNode(int, void***)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55697
 * Address: 0x0034bcad  Size: 0x24c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55697
 * Status: analysis listing
 */

0034bcac <_ZN7Vehicle13grabSceneNodeEiPPPv>:
  34bcac:	b5f0      	push	{r4, r5, r6, r7, lr}
  34bcae:	465f      	mov	r7, fp
  34bcb0:	4656      	mov	r6, sl
  34bcb2:	464d      	mov	r5, r9
  34bcb4:	4644      	mov	r4, r8
  34bcb6:	b4f0      	push	{r4, r5, r6, r7}
  34bcb8:	4e8c      	ldr	r6, [pc, #560]	(34beec <_ZN7Vehicle13grabSceneNodeEiPPPv+0x240>)
  34bcba:	b08f      	sub	sp, #60
  34bcbc:	1c04      	adds	r4, r0, #0
  34bcbe:	447e      	add	r6, pc
  34bcc0:	1c15      	adds	r5, r2, #0
  34bcc2:	2900      	cmp	r1, #0
  34bcc4:	d100      	bne.n	34bcc8 <_ZN7Vehicle13grabSceneNodeEiPPPv+0x1c>
  34bcc6:	2111      	movs	r1, #17
  34bcc8:	1c2a      	adds	r2, r5, #0
  34bcca:	1c20      	adds	r0, r4, #0
  34bccc:	f755 ff04 	bl	2a1ad8 <_ZN11LevelObject13grabSceneNodeEiPPPv>
  34bcd0:	4681      	mov	r9, r0
  34bcd2:	f736 fb99 	bl	282408 <_ZN11Application11GetInstanceEv>
  34bcd6:	682d      	ldr	r5, [r5, #0]
  34bcd8:	4b85      	ldr	r3, [pc, #532]	(34bef0 <_ZN7Vehicle13grabSceneNodeEiPPPv+0x244>)
  34bcda:	6aea      	ldr	r2, [r5, #44]
  34bcdc:	58c7      	ldr	r7, [r0, r3]
  34bcde:	239e      	movs	r3, #158
  34bce0:	009b      	lsls	r3, r3, #2
  34bce2:	50e2      	str	r2, [r4, r3]
  34bce4:	682a      	ldr	r2, [r5, #0]
  34bce6:	23e3      	movs	r3, #227
  34bce8:	009b      	lsls	r3, r3, #2
  34bcea:	50e2      	str	r2, [r4, r3]
  34bcec:	686a      	ldr	r2, [r5, #4]
  34bcee:	23a3      	movs	r3, #163
  34bcf0:	009b      	lsls	r3, r3, #2
  34bcf2:	50e2      	str	r2, [r4, r3]
  34bcf4:	68aa      	ldr	r2, [r5, #8]
  34bcf6:	23a4      	movs	r3, #164
  34bcf8:	009b      	lsls	r3, r3, #2
  34bcfa:	50e2      	str	r2, [r4, r3]
  34bcfc:	68ea      	ldr	r2, [r5, #12]
  34bcfe:	23a8      	movs	r3, #168
  34bd00:	005b      	lsls	r3, r3, #1
  34bd02:	50e2      	str	r2, [r4, r3]
  34bd04:	692a      	ldr	r2, [r5, #16]
  34bd06:	23aa      	movs	r3, #170
  34bd08:	005b      	lsls	r3, r3, #1
  34bd0a:	50e2      	str	r2, [r4, r3]
  34bd0c:	696a      	ldr	r2, [r5, #20]
  34bd0e:	23ac      	movs	r3, #172
  34bd10:	005b      	lsls	r3, r3, #1
  34bd12:	50e2      	str	r2, [r4, r3]
  34bd14:	69aa      	ldr	r2, [r5, #24]
  34bd16:	23ae      	movs	r3, #174
  34bd18:	005b      	lsls	r3, r3, #1
  34bd1a:	50e2      	str	r2, [r4, r3]
  34bd1c:	69ea      	ldr	r2, [r5, #28]
  34bd1e:	2a00      	cmp	r2, #0
  34bd20:	d002      	beq.n	34bd28 <_ZN7Vehicle13grabSceneNodeEiPPPv+0x7c>
  34bd22:	6853      	ldr	r3, [r2, #4]
  34bd24:	3301      	adds	r3, #1
  34bd26:	6053      	str	r3, [r2, #4]
  34bd28:	23de      	movs	r3, #222
  34bd2a:	005b      	lsls	r3, r3, #1
  34bd2c:	58e0      	ldr	r0, [r4, r3]
  34bd2e:	50e2      	str	r2, [r4, r3]
  34bd30:	2800      	cmp	r0, #0
  34bd32:	d001      	beq.n	34bd38 <_ZN7Vehicle13grabSceneNodeEiPPPv+0x8c>
  34bd34:	f736 f9da 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  34bd38:	6a2a      	ldr	r2, [r5, #32]
  34bd3a:	2a00      	cmp	r2, #0
  34bd3c:	d002      	beq.n	34bd44 <_ZN7Vehicle13grabSceneNodeEiPPPv+0x98>
  34bd3e:	6853      	ldr	r3, [r2, #4]
  34bd40:	3301      	adds	r3, #1
  34bd42:	6053      	str	r3, [r2, #4]
  34bd44:	23e0      	movs	r3, #224
  34bd46:	005b      	lsls	r3, r3, #1
  34bd48:	58e0      	ldr	r0, [r4, r3]
  34bd4a:	50e2      	str	r2, [r4, r3]
  34bd4c:	2800      	cmp	r0, #0
  34bd4e:	d001      	beq.n	34bd54 <_ZN7Vehicle13grabSceneNodeEiPPPv+0xa8>
  34bd50:	f736 f9cc 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  34bd54:	6a6a      	ldr	r2, [r5, #36]
  34bd56:	23e2      	movs	r3, #226
  34bd58:	005b      	lsls	r3, r3, #1
  34bd5a:	50e2      	str	r2, [r4, r3]
  34bd5c:	6aa9      	ldr	r1, [r5, #40]
  34bd5e:	239c      	movs	r3, #156
  34bd60:	009b      	lsls	r3, r3, #2
  34bd62:	50e1      	str	r1, [r4, r3]
  34bd64:	2900      	cmp	r1, #0
  34bd66:	d004      	beq.n	34bd72 <_ZN7Vehicle13grabSceneNodeEiPPPv+0xc6>
  34bd68:	69fb      	ldr	r3, [r7, #28]
  34bd6a:	6858      	ldr	r0, [r3, #4]
  34bd6c:	6803      	ldr	r3, [r0, #0]
  34bd6e:	6ddb      	ldr	r3, [r3, #92]
  34bd70:	4798      	blx	r3
  34bd72:	23fb      	movs	r3, #251
  34bd74:	009b      	lsls	r3, r3, #2
  34bd76:	2201      	movs	r2, #1
  34bd78:	54e2      	strb	r2, [r4, r3]
  34bd7a:	6b2b      	ldr	r3, [r5, #48]
  34bd7c:	2b00      	cmp	r3, #0
  34bd7e:	d078      	beq.n	34be72 <_ZN7Vehicle13grabSceneNodeEiPPPv+0x1c6>
  34bd80:	6b6b      	ldr	r3, [r5, #52]
  34bd82:	27ae      	movs	r7, #174
  34bd84:	00bf      	lsls	r7, r7, #2
  34bd86:	51e3      	str	r3, [r4, r7]
  34bd88:	6bab      	ldr	r3, [r5, #56]
  34bd8a:	20b1      	movs	r0, #177
  34bd8c:	0081      	lsls	r1, r0, #2
  34bd8e:	5063      	str	r3, [r4, r1]
  34bd90:	4688      	mov	r8, r1
  34bd92:	f767 fdc9 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  34bd96:	59e1      	ldr	r1, [r4, r7]
  34bd98:	2200      	movs	r2, #0
  34bd9a:	2700      	movs	r7, #0
  34bd9c:	2300      	movs	r3, #0
  34bd9e:	4682      	mov	sl, r0
  34bda0:	9700      	str	r7, [sp, #0]
  34bda2:	f768 f8dd 	bl	2b3f60 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv>
  34bda6:	23af      	movs	r3, #175
  34bda8:	4642      	mov	r2, r8
  34bdaa:	009b      	lsls	r3, r3, #2
  34bdac:	58a1      	ldr	r1, [r4, r2]
  34bdae:	50e0      	str	r0, [r4, r3]
  34bdb0:	2200      	movs	r2, #0
  34bdb2:	2300      	movs	r3, #0
  34bdb4:	4650      	mov	r0, sl
  34bdb6:	9700      	str	r7, [sp, #0]
  34bdb8:	f768 f8d2 	bl	2b3f60 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv>
  34bdbc:	23b2      	movs	r3, #178
  34bdbe:	009b      	lsls	r3, r3, #2
  34bdc0:	50e0      	str	r0, [r4, r3]
  34bdc2:	4b4c      	ldr	r3, [pc, #304]	(34bef4 <_ZN7Vehicle13grabSceneNodeEiPPPv+0x248>)
  34bdc4:	af02      	add	r7, sp, #8
  34bdc6:	18f6      	adds	r6, r6, r3
  34bdc8:	1c3b      	adds	r3, r7, #0
  34bdca:	ce07      	ldmia	r6!, {r0, r1, r2}
  34bdcc:	c307      	stmia	r3!, {r0, r1, r2}
  34bdce:	ce07      	ldmia	r6!, {r0, r1, r2}
  34bdd0:	c307      	stmia	r3!, {r0, r1, r2}
  34bdd2:	ce07      	ldmia	r6!, {r0, r1, r2}
  34bdd4:	c307      	stmia	r3!, {r0, r1, r2}
  34bdd6:	ce07      	ldmia	r6!, {r0, r1, r2}
  34bdd8:	c307      	stmia	r3!, {r0, r1, r2}
  34bdda:	23b3      	movs	r3, #179
  34bddc:	009b      	lsls	r3, r3, #2
  34bdde:	a80e      	add	r0, sp, #56
  34bde0:	18e6      	adds	r6, r4, r3
  34bde2:	4680      	mov	r8, r0
  34bde4:	6833      	ldr	r3, [r6, #0]
  34bde6:	2b00      	cmp	r3, #0
  34bde8:	db4b      	blt.n	34be82 <_ZN7Vehicle13grabSceneNodeEiPPPv+0x1d6>
  34bdea:	3710      	adds	r7, #16
  34bdec:	3624      	adds	r6, #36
  34bdee:	4547      	cmp	r7, r8
  34bdf0:	d1f8      	bne.n	34bde4 <_ZN7Vehicle13grabSceneNodeEiPPPv+0x138>
  34bdf2:	26af      	movs	r6, #175
  34bdf4:	1c20      	adds	r0, r4, #0
  34bdf6:	00b6      	lsls	r6, r6, #2
  34bdf8:	f7fa fe04 	bl	346a04 <_ZN7Vehicle12_resetLightsEv>
  34bdfc:	59a0      	ldr	r0, [r4, r6]
  34bdfe:	2100      	movs	r1, #0
  34be00:	6803      	ldr	r3, [r0, #0]
  34be02:	6c9b      	ldr	r3, [r3, #72]
  34be04:	4798      	blx	r3
  34be06:	23b2      	movs	r3, #178
  34be08:	009b      	lsls	r3, r3, #2
  34be0a:	58e0      	ldr	r0, [r4, r3]
  34be0c:	2100      	movs	r1, #0
  34be0e:	6803      	ldr	r3, [r0, #0]
  34be10:	6c9b      	ldr	r3, [r3, #72]
  34be12:	4798      	blx	r3
  34be14:	59a0      	ldr	r0, [r4, r6]
  34be16:	f09d fb6d 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  34be1a:	6803      	ldr	r3, [r0, #0]
  34be1c:	6898      	ldr	r0, [r3, #8]
  34be1e:	6803      	ldr	r3, [r0, #0]
  34be20:	6c5b      	ldr	r3, [r3, #68]
  34be22:	4798      	blx	r3
  34be24:	2800      	cmp	r0, #0
  34be26:	d003      	beq.n	34be30 <_ZN7Vehicle13grabSceneNodeEiPPPv+0x184>
  34be28:	6803      	ldr	r3, [r0, #0]
  34be2a:	2100      	movs	r1, #0
  34be2c:	6c1b      	ldr	r3, [r3, #64]
  34be2e:	4798      	blx	r3
  34be30:	23b2      	movs	r3, #178
  34be32:	009b      	lsls	r3, r3, #2
  34be34:	58e0      	ldr	r0, [r4, r3]
  34be36:	f09d fb5d 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  34be3a:	6803      	ldr	r3, [r0, #0]
  34be3c:	6898      	ldr	r0, [r3, #8]
  34be3e:	6803      	ldr	r3, [r0, #0]
  34be40:	6c5b      	ldr	r3, [r3, #68]
  34be42:	4798      	blx	r3
  34be44:	2800      	cmp	r0, #0
  34be46:	d003      	beq.n	34be50 <_ZN7Vehicle13grabSceneNodeEiPPPv+0x1a4>
  34be48:	6803      	ldr	r3, [r0, #0]
  34be4a:	2100      	movs	r1, #0
  34be4c:	6c1b      	ldr	r3, [r3, #64]
  34be4e:	4798      	blx	r3
  34be50:	6b28      	ldr	r0, [r5, #48]
  34be52:	25b0      	movs	r5, #176
  34be54:	00ad      	lsls	r5, r5, #2
  34be56:	5160      	str	r0, [r4, r5]
  34be58:	6802      	ldr	r2, [r0, #0]
  34be5a:	23af      	movs	r3, #175
  34be5c:	009b      	lsls	r3, r3, #2
  34be5e:	58e1      	ldr	r1, [r4, r3]
  34be60:	6dd3      	ldr	r3, [r2, #92]
  34be62:	4798      	blx	r3
  34be64:	5960      	ldr	r0, [r4, r5]
  34be66:	23b2      	movs	r3, #178
  34be68:	009b      	lsls	r3, r3, #2
  34be6a:	6802      	ldr	r2, [r0, #0]
  34be6c:	58e1      	ldr	r1, [r4, r3]
  34be6e:	6dd3      	ldr	r3, [r2, #92]
  34be70:	4798      	blx	r3
  34be72:	b00f      	add	sp, #60
  34be74:	4648      	mov	r0, r9
  34be76:	bc3c      	pop	{r2, r3, r4, r5}
  34be78:	4690      	mov	r8, r2
  34be7a:	4699      	mov	r9, r3
  34be7c:	46a2      	mov	sl, r4
  34be7e:	46ab      	mov	fp, r5
  34be80:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34be82:	6839      	ldr	r1, [r7, #0]
  34be84:	687a      	ldr	r2, [r7, #4]
  34be86:	2300      	movs	r3, #0
  34be88:	4650      	mov	r0, sl
  34be8a:	f768 f9e5 	bl	2b4258 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  34be8e:	2100      	movs	r1, #0
  34be90:	4683      	mov	fp, r0
  34be92:	6030      	str	r0, [r6, #0]
  34be94:	2200      	movs	r2, #0
  34be96:	9100      	str	r1, [sp, #0]
  34be98:	2300      	movs	r3, #0
  34be9a:	4659      	mov	r1, fp
  34be9c:	4650      	mov	r0, sl
  34be9e:	f768 f85f 	bl	2b3f60 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv>
  34bea2:	2200      	movs	r2, #0
  34bea4:	6070      	str	r0, [r6, #4]
  34bea6:	2300      	movs	r3, #0
  34bea8:	4659      	mov	r1, fp
  34beaa:	4650      	mov	r0, sl
  34beac:	9200      	str	r2, [sp, #0]
  34beae:	f768 f857 	bl	2b3f60 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv>
  34beb2:	60b0      	str	r0, [r6, #8]
  34beb4:	68f9      	ldr	r1, [r7, #12]
  34beb6:	6920      	ldr	r0, [r4, #16]
  34beb8:	f09e fc1c 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  34bebc:	60f0      	str	r0, [r6, #12]
  34bebe:	6920      	ldr	r0, [r4, #16]
  34bec0:	68b9      	ldr	r1, [r7, #8]
  34bec2:	f09e fc17 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  34bec6:	68f2      	ldr	r2, [r6, #12]
  34bec8:	6130      	str	r0, [r6, #16]
  34beca:	2a00      	cmp	r2, #0
  34becc:	d005      	beq.n	34beda <_ZN7Vehicle13grabSceneNodeEiPPPv+0x22e>
  34bece:	6813      	ldr	r3, [r2, #0]
  34bed0:	1c10      	adds	r0, r2, #0
  34bed2:	6871      	ldr	r1, [r6, #4]
  34bed4:	6ddb      	ldr	r3, [r3, #92]
  34bed6:	4798      	blx	r3
  34bed8:	6930      	ldr	r0, [r6, #16]
  34beda:	2800      	cmp	r0, #0
  34bedc:	d100      	bne.n	34bee0 <_ZN7Vehicle13grabSceneNodeEiPPPv+0x234>
  34bede:	e784      	b.n	34bdea <_ZN7Vehicle13grabSceneNodeEiPPPv+0x13e>
  34bee0:	6803      	ldr	r3, [r0, #0]
  34bee2:	68b1      	ldr	r1, [r6, #8]
  34bee4:	6ddb      	ldr	r3, [r3, #92]
  34bee6:	4798      	blx	r3
  34bee8:	e77f      	b.n	34bdea <_ZN7Vehicle13grabSceneNodeEiPPPv+0x13e>
  34beea:	46c0      	nop			(mov r8, r8)
  34beec:	00327ec6 	.word	0x00327ec6
  34bef0:	000179bc 	.word	0x000179bc
  34bef4:	fffc97a0 	.word	0xfffc97a0
