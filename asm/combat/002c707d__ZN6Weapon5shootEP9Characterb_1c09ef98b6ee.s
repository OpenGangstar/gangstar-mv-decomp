/* _ZN6Weapon5shootEP9Characterb
 * Weapon::shoot(Character*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60237
 * Address: 0x002c707d  Size: 0x2f0
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60237
 * Status: analysis listing
 */

002c707c <_ZN6Weapon5shootEP9Characterb>:
  2c707c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c707e:	465f      	mov	r7, fp
  2c7080:	4656      	mov	r6, sl
  2c7082:	464d      	mov	r5, r9
  2c7084:	4644      	mov	r4, r8
  2c7086:	b4f0      	push	{r4, r5, r6, r7}
  2c7088:	4bb4      	ldr	r3, [pc, #720]	(2c735c <_ZN6Weapon5shootEP9Characterb+0x2e0>)
  2c708a:	4db5      	ldr	r5, [pc, #724]	(2c7360 <_ZN6Weapon5shootEP9Characterb+0x2e4>)
  2c708c:	1c0e      	adds	r6, r1, #0
  2c708e:	b0bd      	sub	sp, #244
  2c7090:	58c9      	ldr	r1, [r1, r3]
  2c7092:	447d      	add	r5, pc
  2c7094:	1c04      	adds	r4, r0, #0
  2c7096:	1c17      	adds	r7, r2, #0
  2c7098:	f7fe fb3c 	bl	2c5714 <_ZN6Weapon7isReadyEf>
  2c709c:	2800      	cmp	r0, #0
  2c709e:	d107      	bne.n	2c70b0 <_ZN6Weapon5shootEP9Characterb+0x34>
  2c70a0:	2000      	movs	r0, #0
  2c70a2:	b03d      	add	sp, #244
  2c70a4:	bc3c      	pop	{r2, r3, r4, r5}
  2c70a6:	4690      	mov	r8, r2
  2c70a8:	4699      	mov	r9, r3
  2c70aa:	46a2      	mov	sl, r4
  2c70ac:	46ab      	mov	fp, r5
  2c70ae:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c70b0:	1c20      	adds	r0, r4, #0
  2c70b2:	f7fe fa3f 	bl	2c5534 <_ZNK6Weapon7getClipEv>
  2c70b6:	2800      	cmp	r0, #0
  2c70b8:	dd50      	ble.n	2c715c <_ZN6Weapon5shootEP9Characterb+0xe0>
  2c70ba:	6ba3      	ldr	r3, [r4, #56]
  2c70bc:	2b05      	cmp	r3, #5
  2c70be:	d034      	beq.n	2c712a <_ZN6Weapon5shootEP9Characterb+0xae>
  2c70c0:	2b08      	cmp	r3, #8
  2c70c2:	d100      	bne.n	2c70c6 <_ZN6Weapon5shootEP9Characterb+0x4a>
  2c70c4:	e0ef      	b.n	2c72a6 <_ZN6Weapon5shootEP9Characterb+0x22a>
  2c70c6:	2b0b      	cmp	r3, #11
  2c70c8:	d100      	bne.n	2c70cc <_ZN6Weapon5shootEP9Characterb+0x50>
  2c70ca:	e123      	b.n	2c7314 <_ZN6Weapon5shootEP9Characterb+0x298>
  2c70cc:	1c1a      	adds	r2, r3, #0
  2c70ce:	3a0c      	subs	r2, #12
  2c70d0:	2a01      	cmp	r2, #1
  2c70d2:	d96c      	bls.n	2c71ae <_ZN6Weapon5shootEP9Characterb+0x132>
  2c70d4:	2b0f      	cmp	r3, #15
  2c70d6:	d05c      	beq.n	2c7192 <_ZN6Weapon5shootEP9Characterb+0x116>
  2c70d8:	6832      	ldr	r2, [r6, #0]
  2c70da:	23ba      	movs	r3, #186
  2c70dc:	005b      	lsls	r3, r3, #1
  2c70de:	58d3      	ldr	r3, [r2, r3]
  2c70e0:	1c30      	adds	r0, r6, #0
  2c70e2:	4798      	blx	r3
  2c70e4:	2800      	cmp	r0, #0
  2c70e6:	d106      	bne.n	2c70f6 <_ZN6Weapon5shootEP9Characterb+0x7a>
  2c70e8:	238c      	movs	r3, #140
  2c70ea:	58e1      	ldr	r1, [r4, r3]
  2c70ec:	2390      	movs	r3, #144
  2c70ee:	58e2      	ldr	r2, [r4, r3]
  2c70f0:	1c20      	adds	r0, r4, #0
  2c70f2:	f7ff ff2f 	bl	2c6f54 <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene10ISceneNodeEPNS1_19ITimelineControllerE>
  2c70f6:	6e62      	ldr	r2, [r4, #100]
  2c70f8:	2302      	movs	r3, #2
  2c70fa:	ad0b      	add	r5, sp, #44
  2c70fc:	4313      	orrs	r3, r2
  2c70fe:	6663      	str	r3, [r4, #100]
  2c7100:	6823      	ldr	r3, [r4, #0]
  2c7102:	1c28      	adds	r0, r5, #0
  2c7104:	1c21      	adds	r1, r4, #0
  2c7106:	6ddb      	ldr	r3, [r3, #92]
  2c7108:	4798      	blx	r3
  2c710a:	af08      	add	r7, sp, #32
  2c710c:	6823      	ldr	r3, [r4, #0]
  2c710e:	1c38      	adds	r0, r7, #0
  2c7110:	1c21      	adds	r1, r4, #0
  2c7112:	6e9b      	ldr	r3, [r3, #104]
  2c7114:	4798      	blx	r3
  2c7116:	2300      	movs	r3, #0
  2c7118:	9300      	str	r3, [sp, #0]
  2c711a:	1c20      	adds	r0, r4, #0
  2c711c:	1c31      	adds	r1, r6, #0
  2c711e:	1c2a      	adds	r2, r5, #0
  2c7120:	1c3b      	adds	r3, r7, #0
  2c7122:	f7ff fa8d 	bl	2c6640 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b>
  2c7126:	2001      	movs	r0, #1
  2c7128:	e7bb      	b.n	2c70a2 <_ZN6Weapon5shootEP9Characterb+0x26>
  2c712a:	6e63      	ldr	r3, [r4, #100]
  2c712c:	2502      	movs	r5, #2
  2c712e:	422b      	tst	r3, r5
  2c7130:	d0d2      	beq.n	2c70d8 <_ZN6Weapon5shootEP9Characterb+0x5c>
  2c7132:	2398      	movs	r3, #152
  2c7134:	58e1      	ldr	r1, [r4, r3]
  2c7136:	239c      	movs	r3, #156
  2c7138:	58e2      	ldr	r2, [r4, r3]
  2c713a:	1c20      	adds	r0, r4, #0
  2c713c:	f7ff ff0a 	bl	2c6f54 <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene10ISceneNodeEPNS1_19ITimelineControllerE>
  2c7140:	6e63      	ldr	r3, [r4, #100]
  2c7142:	1c21      	adds	r1, r4, #0
  2c7144:	af32      	add	r7, sp, #200
  2c7146:	43ab      	bics	r3, r5
  2c7148:	ad35      	add	r5, sp, #212
  2c714a:	1c28      	adds	r0, r5, #0
  2c714c:	6663      	str	r3, [r4, #100]
  2c714e:	f7fe fcf5 	bl	2c5b3c <_ZNK6Weapon23getSecondWeaponPositionEv>
  2c7152:	1c38      	adds	r0, r7, #0
  2c7154:	1c21      	adds	r1, r4, #0
  2c7156:	f7fe f9cb 	bl	2c54f0 <_ZNK6Weapon20getSecondWeaponFrontEv>
  2c715a:	e7dc      	b.n	2c7116 <_ZN6Weapon5shootEP9Characterb+0x9a>
  2c715c:	1c30      	adds	r0, r6, #0
  2c715e:	f045 f977 	bl	30c450 <_ZNK9Character8isPlayerEv>
  2c7162:	2800      	cmp	r0, #0
  2c7164:	d0a9      	beq.n	2c70ba <_ZN6Weapon5shootEP9Characterb+0x3e>
  2c7166:	f7bb f94f 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c716a:	4b7e      	ldr	r3, [pc, #504]	(2c7364 <_ZN6Weapon5shootEP9Characterb+0x2e8>)
  2c716c:	58c3      	ldr	r3, [r0, r3]
  2c716e:	6a18      	ldr	r0, [r3, #32]
  2c7170:	6803      	ldr	r3, [r0, #0]
  2c7172:	691b      	ldr	r3, [r3, #16]
  2c7174:	4798      	blx	r3
  2c7176:	66a0      	str	r0, [r4, #104]
  2c7178:	25a3      	movs	r5, #163
  2c717a:	5d63      	ldrb	r3, [r4, r5]
  2c717c:	2b00      	cmp	r3, #0
  2c717e:	d100      	bne.n	2c7182 <_ZN6Weapon5shootEP9Characterb+0x106>
  2c7180:	e78e      	b.n	2c70a0 <_ZN6Weapon5shootEP9Characterb+0x24>
  2c7182:	1c20      	adds	r0, r4, #0
  2c7184:	1c31      	adds	r1, r6, #0
  2c7186:	f7ff fdfb 	bl	2c6d80 <_ZN6Weapon12playDrySoundEP9Character>
  2c718a:	2300      	movs	r3, #0
  2c718c:	5563      	strb	r3, [r4, r5]
  2c718e:	2000      	movs	r0, #0
  2c7190:	e787      	b.n	2c70a2 <_ZN6Weapon5shootEP9Characterb+0x26>
  2c7192:	4b75      	ldr	r3, [pc, #468]	(2c7368 <_ZN6Weapon5shootEP9Characterb+0x2ec>)
  2c7194:	2101      	movs	r1, #1
  2c7196:	1c20      	adds	r0, r4, #0
  2c7198:	58eb      	ldr	r3, [r5, r3]
  2c719a:	681a      	ldr	r2, [r3, #0]
  2c719c:	2384      	movs	r3, #132
  2c719e:	58d2      	ldr	r2, [r2, r3]
  2c71a0:	2358      	movs	r3, #88
  2c71a2:	54d1      	strb	r1, [r2, r3]
  2c71a4:	1c31      	adds	r1, r6, #0
  2c71a6:	f7ff f8b9 	bl	2c631c <_ZN6Weapon5photoEP9Character>
  2c71aa:	2001      	movs	r0, #1
  2c71ac:	e779      	b.n	2c70a2 <_ZN6Weapon5shootEP9Characterb+0x26>
  2c71ae:	f7bb f92b 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c71b2:	4d6c      	ldr	r5, [pc, #432]	(2c7364 <_ZN6Weapon5shootEP9Characterb+0x2e8>)
  2c71b4:	5943      	ldr	r3, [r0, r5]
  2c71b6:	6a18      	ldr	r0, [r3, #32]
  2c71b8:	6803      	ldr	r3, [r0, #0]
  2c71ba:	691b      	ldr	r3, [r3, #16]
  2c71bc:	4798      	blx	r3
  2c71be:	6fa3      	ldr	r3, [r4, #120]
  2c71c0:	1ac0      	subs	r0, r0, r3
  2c71c2:	6f63      	ldr	r3, [r4, #116]
  2c71c4:	4298      	cmp	r0, r3
  2c71c6:	d9d7      	bls.n	2c7178 <_ZN6Weapon5shootEP9Characterb+0xfc>
  2c71c8:	238c      	movs	r3, #140
  2c71ca:	58e1      	ldr	r1, [r4, r3]
  2c71cc:	2390      	movs	r3, #144
  2c71ce:	1c20      	adds	r0, r4, #0
  2c71d0:	58e2      	ldr	r2, [r4, r3]
  2c71d2:	f7ff febf 	bl	2c6f54 <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene10ISceneNodeEPNS1_19ITimelineControllerE>
  2c71d6:	1c30      	adds	r0, r6, #0
  2c71d8:	f045 f94a 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  2c71dc:	2800      	cmp	r0, #0
  2c71de:	d100      	bne.n	2c71e2 <_ZN6Weapon5shootEP9Characterb+0x166>
  2c71e0:	e0a7      	b.n	2c7332 <_ZN6Weapon5shootEP9Characterb+0x2b6>
  2c71e2:	aa3a      	add	r2, sp, #232
  2c71e4:	2300      	movs	r3, #0
  2c71e6:	4690      	mov	r8, r2
  2c71e8:	6053      	str	r3, [r2, #4]
  2c71ea:	933a      	str	r3, [sp, #232]
  2c71ec:	f7bb f90c 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c71f0:	4641      	mov	r1, r8
  2c71f2:	f7bc fa95 	bl	283720 <_ZNK11Application15getScreenCenterERN6glitch4core10position2dIiEE>
  2c71f6:	f7bb f907 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c71fa:	5943      	ldr	r3, [r0, r5]
  2c71fc:	4642      	mov	r2, r8
  2c71fe:	69db      	ldr	r3, [r3, #28]
  2c7200:	6add      	ldr	r5, [r3, #44]
  2c7202:	682b      	ldr	r3, [r5, #0]
  2c7204:	695b      	ldr	r3, [r3, #20]
  2c7206:	4699      	mov	r9, r3
  2c7208:	ab38      	add	r3, sp, #224
  2c720a:	469a      	mov	sl, r3
  2c720c:	9b3a      	ldr	r3, [sp, #232]
  2c720e:	9338      	str	r3, [sp, #224]
  2c7210:	6853      	ldr	r3, [r2, #4]
  2c7212:	4652      	mov	r2, sl
  2c7214:	6053      	str	r3, [r2, #4]
  2c7216:	f089 fe29 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2c721a:	ab02      	add	r3, sp, #8
  2c721c:	4698      	mov	r8, r3
  2c721e:	1c29      	adds	r1, r5, #0
  2c7220:	6803      	ldr	r3, [r0, #0]
  2c7222:	4652      	mov	r2, sl
  2c7224:	4640      	mov	r0, r8
  2c7226:	47c8      	blx	r9
  2c7228:	6823      	ldr	r3, [r4, #0]
  2c722a:	aa1d      	add	r2, sp, #116
  2c722c:	1c10      	adds	r0, r2, #0
  2c722e:	6ddb      	ldr	r3, [r3, #92]
  2c7230:	1c21      	adds	r1, r4, #0
  2c7232:	4692      	mov	sl, r2
  2c7234:	4798      	blx	r3
  2c7236:	6833      	ldr	r3, [r6, #0]
  2c7238:	ad1a      	add	r5, sp, #104
  2c723a:	1c28      	adds	r0, r5, #0
  2c723c:	6ddb      	ldr	r3, [r3, #92]
  2c723e:	1c31      	adds	r1, r6, #0
  2c7240:	4798      	blx	r3
  2c7242:	4643      	mov	r3, r8
  2c7244:	6918      	ldr	r0, [r3, #16]
  2c7246:	6869      	ldr	r1, [r5, #4]
  2c7248:	f7b7 eb2c 	blx	27e8a4 <_stack+0x1fe8a4>
  2c724c:	4642      	mov	r2, r8
  2c724e:	68a9      	ldr	r1, [r5, #8]
  2c7250:	4683      	mov	fp, r0
  2c7252:	6950      	ldr	r0, [r2, #20]
  2c7254:	f7b7 eb26 	blx	27e8a4 <_stack+0x1fe8a4>
  2c7258:	4643      	mov	r3, r8
  2c725a:	991a      	ldr	r1, [sp, #104]
  2c725c:	4681      	mov	r9, r0
  2c725e:	68d8      	ldr	r0, [r3, #12]
  2c7260:	f7b7 eb20 	blx	27e8a4 <_stack+0x1fe8a4>
  2c7264:	ad17      	add	r5, sp, #92
  2c7266:	465a      	mov	r2, fp
  2c7268:	464b      	mov	r3, r9
  2c726a:	9017      	str	r0, [sp, #92]
  2c726c:	606a      	str	r2, [r5, #4]
  2c726e:	60ab      	str	r3, [r5, #8]
  2c7270:	1c28      	adds	r0, r5, #0
  2c7272:	f7c8 fe01 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2c7276:	6802      	ldr	r2, [r0, #0]
  2c7278:	ab14      	add	r3, sp, #80
  2c727a:	1c31      	adds	r1, r6, #0
  2c727c:	9214      	str	r2, [sp, #80]
  2c727e:	6842      	ldr	r2, [r0, #4]
  2c7280:	605a      	str	r2, [r3, #4]
  2c7282:	6882      	ldr	r2, [r0, #8]
  2c7284:	1c20      	adds	r0, r4, #0
  2c7286:	609a      	str	r2, [r3, #8]
  2c7288:	4652      	mov	r2, sl
  2c728a:	9700      	str	r7, [sp, #0]
  2c728c:	f7ff f9d8 	bl	2c6640 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b>
  2c7290:	f7bb f8ba 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c7294:	4b33      	ldr	r3, [pc, #204]	(2c7364 <_ZN6Weapon5shootEP9Characterb+0x2e8>)
  2c7296:	58c3      	ldr	r3, [r0, r3]
  2c7298:	6a18      	ldr	r0, [r3, #32]
  2c729a:	6803      	ldr	r3, [r0, #0]
  2c729c:	691b      	ldr	r3, [r3, #16]
  2c729e:	4798      	blx	r3
  2c72a0:	67a0      	str	r0, [r4, #120]
  2c72a2:	2001      	movs	r0, #1
  2c72a4:	e6fd      	b.n	2c70a2 <_ZN6Weapon5shootEP9Characterb+0x26>
  2c72a6:	238c      	movs	r3, #140
  2c72a8:	58e1      	ldr	r1, [r4, r3]
  2c72aa:	2390      	movs	r3, #144
  2c72ac:	58e2      	ldr	r2, [r4, r3]
  2c72ae:	1c20      	adds	r0, r4, #0
  2c72b0:	f7ff fe50 	bl	2c6f54 <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene10ISceneNodeEPNS1_19ITimelineControllerE>
  2c72b4:	6823      	ldr	r3, [r4, #0]
  2c72b6:	ad2f      	add	r5, sp, #188
  2c72b8:	1c28      	adds	r0, r5, #0
  2c72ba:	6ddb      	ldr	r3, [r3, #92]
  2c72bc:	1c21      	adds	r1, r4, #0
  2c72be:	4798      	blx	r3
  2c72c0:	6823      	ldr	r3, [r4, #0]
  2c72c2:	af2c      	add	r7, sp, #176
  2c72c4:	1c38      	adds	r0, r7, #0
  2c72c6:	6e9b      	ldr	r3, [r3, #104]
  2c72c8:	1c21      	adds	r1, r4, #0
  2c72ca:	4798      	blx	r3
  2c72cc:	2200      	movs	r2, #0
  2c72ce:	1c3b      	adds	r3, r7, #0
  2c72d0:	4690      	mov	r8, r2
  2c72d2:	9200      	str	r2, [sp, #0]
  2c72d4:	1c20      	adds	r0, r4, #0
  2c72d6:	1c2a      	adds	r2, r5, #0
  2c72d8:	1c31      	adds	r1, r6, #0
  2c72da:	f7ff f9b1 	bl	2c6640 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b>
  2c72de:	2398      	movs	r3, #152
  2c72e0:	58e1      	ldr	r1, [r4, r3]
  2c72e2:	239c      	movs	r3, #156
  2c72e4:	58e2      	ldr	r2, [r4, r3]
  2c72e6:	1c20      	adds	r0, r4, #0
  2c72e8:	af29      	add	r7, sp, #164
  2c72ea:	f7ff fe33 	bl	2c6f54 <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene10ISceneNodeEPNS1_19ITimelineControllerE>
  2c72ee:	ad26      	add	r5, sp, #152
  2c72f0:	1c38      	adds	r0, r7, #0
  2c72f2:	1c21      	adds	r1, r4, #0
  2c72f4:	f7fe fc22 	bl	2c5b3c <_ZNK6Weapon23getSecondWeaponPositionEv>
  2c72f8:	1c28      	adds	r0, r5, #0
  2c72fa:	1c21      	adds	r1, r4, #0
  2c72fc:	f7fe f8f8 	bl	2c54f0 <_ZNK6Weapon20getSecondWeaponFrontEv>
  2c7300:	4643      	mov	r3, r8
  2c7302:	9300      	str	r3, [sp, #0]
  2c7304:	1c20      	adds	r0, r4, #0
  2c7306:	1c31      	adds	r1, r6, #0
  2c7308:	1c3a      	adds	r2, r7, #0
  2c730a:	1c2b      	adds	r3, r5, #0
  2c730c:	f7ff f998 	bl	2c6640 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b>
  2c7310:	2001      	movs	r0, #1
  2c7312:	e6c6      	b.n	2c70a2 <_ZN6Weapon5shootEP9Characterb+0x26>
  2c7314:	238c      	movs	r3, #140
  2c7316:	58e1      	ldr	r1, [r4, r3]
  2c7318:	2390      	movs	r3, #144
  2c731a:	58e2      	ldr	r2, [r4, r3]
  2c731c:	1c20      	adds	r0, r4, #0
  2c731e:	f7ff fe19 	bl	2c6f54 <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene10ISceneNodeEPNS1_19ITimelineControllerE>
  2c7322:	6823      	ldr	r3, [r4, #0]
  2c7324:	ad23      	add	r5, sp, #140
  2c7326:	1c28      	adds	r0, r5, #0
  2c7328:	6ddb      	ldr	r3, [r3, #92]
  2c732a:	1c21      	adds	r1, r4, #0
  2c732c:	4798      	blx	r3
  2c732e:	af20      	add	r7, sp, #128
  2c7330:	e6ec      	b.n	2c710c <_ZN6Weapon5shootEP9Characterb+0x90>
  2c7332:	6823      	ldr	r3, [r4, #0]
  2c7334:	ad11      	add	r5, sp, #68
  2c7336:	1c28      	adds	r0, r5, #0
  2c7338:	1c21      	adds	r1, r4, #0
  2c733a:	6ddb      	ldr	r3, [r3, #92]
  2c733c:	4798      	blx	r3
  2c733e:	6833      	ldr	r3, [r6, #0]
  2c7340:	aa0e      	add	r2, sp, #56
  2c7342:	4690      	mov	r8, r2
  2c7344:	1c10      	adds	r0, r2, #0
  2c7346:	1c31      	adds	r1, r6, #0
  2c7348:	6e9b      	ldr	r3, [r3, #104]
  2c734a:	4798      	blx	r3
  2c734c:	1c20      	adds	r0, r4, #0
  2c734e:	1c31      	adds	r1, r6, #0
  2c7350:	1c2a      	adds	r2, r5, #0
  2c7352:	4643      	mov	r3, r8
  2c7354:	9700      	str	r7, [sp, #0]
  2c7356:	f7ff f973 	bl	2c6640 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b>
  2c735a:	e799      	b.n	2c7290 <_ZN6Weapon5shootEP9Characterb+0x214>
  2c735c:	000006c4 	.word	0x000006c4
  2c7360:	003acaf2 	.word	0x003acaf2
  2c7364:	000179bc 	.word	0x000179bc
  2c7368:	000034a4 	.word	0x000034a4
