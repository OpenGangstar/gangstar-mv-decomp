/* _ZN9HudScreen19processTouchReleaseEv
 * HudScreen::processTouchRelease()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47165
 * Address: 0x002bdcbd  Size: 0x1dc
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudScreen; source-marker subsystem differs:ui
 * Source file candidate: Screen.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47165
 * Status: analysis listing
 */

002bdcbc <_ZN9HudScreen19processTouchReleaseEv>:
  2bdcbc:	b5f0      	push	{r4, r5, r6, r7, lr}
  2bdcbe:	4d70      	ldr	r5, [pc, #448]	(2bde80 <_ZN9HudScreen19processTouchReleaseEv+0x1c4>)
  2bdcc0:	6dc3      	ldr	r3, [r0, #92]
  2bdcc2:	b085      	sub	sp, #20
  2bdcc4:	447d      	add	r5, pc
  2bdcc6:	1c04      	adds	r4, r0, #0
  2bdcc8:	2b00      	cmp	r3, #0
  2bdcca:	d104      	bne.n	2bdcd6 <_ZN9HudScreen19processTouchReleaseEv+0x1a>
  2bdccc:	2200      	movs	r2, #0
  2bdcce:	2359      	movs	r3, #89
  2bdcd0:	b005      	add	sp, #20
  2bdcd2:	54e2      	strb	r2, [r4, r3]
  2bdcd4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2bdcd6:	f7c4 fb97 	bl	282408 <_ZN11Application11GetInstanceEv>
  2bdcda:	4e6a      	ldr	r6, [pc, #424]	(2bde84 <_ZN9HudScreen19processTouchReleaseEv+0x1c8>)
  2bdcdc:	4f6a      	ldr	r7, [pc, #424]	(2bde88 <_ZN9HudScreen19processTouchReleaseEv+0x1cc>)
  2bdcde:	5983      	ldr	r3, [r0, r6]
  2bdce0:	6a18      	ldr	r0, [r3, #32]
  2bdce2:	6803      	ldr	r3, [r0, #0]
  2bdce4:	68db      	ldr	r3, [r3, #12]
  2bdce6:	4798      	blx	r3
  2bdce8:	6de3      	ldr	r3, [r4, #92]
  2bdcea:	1ac0      	subs	r0, r0, r3
  2bdcec:	42b8      	cmp	r0, r7
  2bdcee:	d805      	bhi.n	2bdcfc <_ZN9HudScreen19processTouchReleaseEv+0x40>
  2bdcf0:	6ee3      	ldr	r3, [r4, #108]
  2bdcf2:	17da      	asrs	r2, r3, #31
  2bdcf4:	189b      	adds	r3, r3, r2
  2bdcf6:	4053      	eors	r3, r2
  2bdcf8:	2b09      	cmp	r3, #9
  2bdcfa:	dd0a      	ble.n	2bdd12 <_ZN9HudScreen19processTouchReleaseEv+0x56>
  2bdcfc:	f093 f8b6 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2bdd00:	2201      	movs	r2, #1
  2bdd02:	2324      	movs	r3, #36
  2bdd04:	54c2      	strb	r2, [r0, r3]
  2bdd06:	2200      	movs	r2, #0
  2bdd08:	235a      	movs	r3, #90
  2bdd0a:	54e2      	strb	r2, [r4, r3]
  2bdd0c:	2300      	movs	r3, #0
  2bdd0e:	65e3      	str	r3, [r4, #92]
  2bdd10:	e7dc      	b.n	2bdccc <_ZN9HudScreen19processTouchReleaseEv+0x10>
  2bdd12:	6f23      	ldr	r3, [r4, #112]
  2bdd14:	17da      	asrs	r2, r3, #31
  2bdd16:	189b      	adds	r3, r3, r2
  2bdd18:	4053      	eors	r3, r2
  2bdd1a:	2b09      	cmp	r3, #9
  2bdd1c:	dcee      	bgt.n	2bdcfc <_ZN9HudScreen19processTouchReleaseEv+0x40>
  2bdd1e:	2200      	movs	r2, #0
  2bdd20:	235a      	movs	r3, #90
  2bdd22:	54e2      	strb	r2, [r4, r3]
  2bdd24:	f7c4 fb70 	bl	282408 <_ZN11Application11GetInstanceEv>
  2bdd28:	5983      	ldr	r3, [r0, r6]
  2bdd2a:	6a18      	ldr	r0, [r3, #32]
  2bdd2c:	6803      	ldr	r3, [r0, #0]
  2bdd2e:	68db      	ldr	r3, [r3, #12]
  2bdd30:	4798      	blx	r3
  2bdd32:	6e23      	ldr	r3, [r4, #96]
  2bdd34:	1c06      	adds	r6, r0, #0
  2bdd36:	1ac3      	subs	r3, r0, r3
  2bdd38:	42bb      	cmp	r3, r7
  2bdd3a:	d833      	bhi.n	2bdda4 <_ZN9HudScreen19processTouchReleaseEv+0xe8>
  2bdd3c:	f093 f896 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2bdd40:	6843      	ldr	r3, [r0, #4]
  2bdd42:	2b01      	cmp	r3, #1
  2bdd44:	d04d      	beq.n	2bdde2 <_ZN9HudScreen19processTouchReleaseEv+0x126>
  2bdd46:	f093 f891 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2bdd4a:	6843      	ldr	r3, [r0, #4]
  2bdd4c:	2b02      	cmp	r3, #2
  2bdd4e:	d048      	beq.n	2bdde2 <_ZN9HudScreen19processTouchReleaseEv+0x126>
  2bdd50:	f093 f88c 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2bdd54:	2100      	movs	r1, #0
  2bdd56:	f092 faa9 	bl	3502ac <_ZNK13CameraManager14isActiveCameraEi>
  2bdd5a:	2800      	cmp	r0, #0
  2bdd5c:	d020      	beq.n	2bdda0 <_ZN9HudScreen19processTouchReleaseEv+0xe4>
  2bdd5e:	4b4b      	ldr	r3, [pc, #300]	(2bde8c <_ZN9HudScreen19processTouchReleaseEv+0x1d0>)
  2bdd60:	58ed      	ldr	r5, [r5, r3]
  2bdd62:	23b1      	movs	r3, #177
  2bdd64:	00db      	lsls	r3, r3, #3
  2bdd66:	682a      	ldr	r2, [r5, #0]
  2bdd68:	58d3      	ldr	r3, [r2, r3]
  2bdd6a:	07da      	lsls	r2, r3, #31
  2bdd6c:	d418      	bmi.n	2bdda0 <_ZN9HudScreen19processTouchReleaseEv+0xe4>
  2bdd6e:	f093 f87d 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2bdd72:	1c07      	adds	r7, r0, #0
  2bdd74:	6828      	ldr	r0, [r5, #0]
  2bdd76:	1c03      	adds	r3, r0, #0
  2bdd78:	1e5a      	subs	r2, r3, #1
  2bdd7a:	4193      	sbcs	r3, r2
  2bdd7c:	6802      	ldr	r2, [r0, #0]
  2bdd7e:	1d05      	adds	r5, r0, #4
  2bdd80:	425b      	negs	r3, r3
  2bdd82:	401d      	ands	r5, r3
  2bdd84:	2388      	movs	r3, #136
  2bdd86:	58d3      	ldr	r3, [r2, r3]
  2bdd88:	4798      	blx	r3
  2bdd8a:	1c03      	adds	r3, r0, #0
  2bdd8c:	1e5a      	subs	r2, r3, #1
  2bdd8e:	4193      	sbcs	r3, r2
  2bdd90:	009b      	lsls	r3, r3, #2
  2bdd92:	9300      	str	r3, [sp, #0]
  2bdd94:	1c38      	adds	r0, r7, #0
  2bdd96:	2100      	movs	r1, #0
  2bdd98:	1c2a      	adds	r2, r5, #0
  2bdd9a:	4b3d      	ldr	r3, [pc, #244]	(2bde90 <_ZN9HudScreen19processTouchReleaseEv+0x1d4>)
  2bdd9c:	f092 fe04 	bl	3509a8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  2bdda0:	6626      	str	r6, [r4, #96]
  2bdda2:	e7b3      	b.n	2bdd0c <_ZN9HudScreen19processTouchReleaseEv+0x50>
  2bdda4:	4b39      	ldr	r3, [pc, #228]	(2bde8c <_ZN9HudScreen19processTouchReleaseEv+0x1d0>)
  2bdda6:	58ed      	ldr	r5, [r5, r3]
  2bdda8:	6828      	ldr	r0, [r5, #0]
  2bddaa:	6803      	ldr	r3, [r0, #0]
  2bddac:	695b      	ldr	r3, [r3, #20]
  2bddae:	4798      	blx	r3
  2bddb0:	2800      	cmp	r0, #0
  2bddb2:	d1f5      	bne.n	2bdda0 <_ZN9HudScreen19processTouchReleaseEv+0xe4>
  2bddb4:	f093 f85a 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2bddb8:	6880      	ldr	r0, [r0, #8]
  2bddba:	f092 f8ed 	bl	34ff98 <_ZNK6Camera11getPositionEv>
  2bddbe:	1c21      	adds	r1, r4, #0
  2bddc0:	1c02      	adds	r2, r0, #0
  2bddc2:	3164      	adds	r1, #100
  2bddc4:	1c20      	adds	r0, r4, #0
  2bddc6:	f7ff ff05 	bl	2bdbd4 <_ZNK9HudScreen12tappedTargetERKN6glitch4core10position2dIiEERKNS1_8vector3dIfEE>
  2bddca:	1e01      	subs	r1, r0, #0
  2bddcc:	d04c      	beq.n	2bde68 <_ZN9HudScreen19processTouchReleaseEv+0x1ac>
  2bddce:	6828      	ldr	r0, [r5, #0]
  2bddd0:	4b30      	ldr	r3, [pc, #192]	(2bde94 <_ZN9HudScreen19processTouchReleaseEv+0x1d8>)
  2bddd2:	5cc3      	ldrb	r3, [r0, r3]
  2bddd4:	2b00      	cmp	r3, #0
  2bddd6:	d132      	bne.n	2bde3e <_ZN9HudScreen19processTouchReleaseEv+0x182>
  2bddd8:	2201      	movs	r2, #1
  2bddda:	f06c fd17 	bl	32a80c <_ZN6Player10lockTargetEP11LevelObjectb>
  2bddde:	6626      	str	r6, [r4, #96]
  2bdde0:	e794      	b.n	2bdd0c <_ZN9HudScreen19processTouchReleaseEv+0x50>
  2bdde2:	f065 fc0f 	bl	323604 <_ZN4Lock11getInstanceEv>
  2bdde6:	2100      	movs	r1, #0
  2bdde8:	f065 f9a8 	bl	32313c <_ZN4Lock9setTargetEP11LevelObject>
  2bddec:	4b27      	ldr	r3, [pc, #156]	(2bde8c <_ZN9HudScreen19processTouchReleaseEv+0x1d0>)
  2bddee:	58ed      	ldr	r5, [r5, r3]
  2bddf0:	6828      	ldr	r0, [r5, #0]
  2bddf2:	6803      	ldr	r3, [r0, #0]
  2bddf4:	6c5b      	ldr	r3, [r3, #68]
  2bddf6:	4798      	blx	r3
  2bddf8:	2800      	cmp	r0, #0
  2bddfa:	d0d1      	beq.n	2bdda0 <_ZN9HudScreen19processTouchReleaseEv+0xe4>
  2bddfc:	6828      	ldr	r0, [r5, #0]
  2bddfe:	6803      	ldr	r3, [r0, #0]
  2bde00:	6c5b      	ldr	r3, [r3, #68]
  2bde02:	4798      	blx	r3
  2bde04:	f08f f930 	bl	34d068 <_ZN7Vehicle11getVelDirecEv>
  2bde08:	1e07      	subs	r7, r0, #0
  2bde0a:	d1c9      	bne.n	2bdda0 <_ZN9HudScreen19processTouchReleaseEv+0xe4>
  2bde0c:	6828      	ldr	r0, [r5, #0]
  2bde0e:	6803      	ldr	r3, [r0, #0]
  2bde10:	6c5b      	ldr	r3, [r3, #68]
  2bde12:	4798      	blx	r3
  2bde14:	f7e0 fb6a 	bl	29e4ec <_ZN17GameObjectManager12isHelicopterEP11LevelObject>
  2bde18:	9003      	str	r0, [sp, #12]
  2bde1a:	2800      	cmp	r0, #0
  2bde1c:	d013      	beq.n	2bde46 <_ZN9HudScreen19processTouchReleaseEv+0x18a>
  2bde1e:	f093 f825 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2bde22:	9003      	str	r0, [sp, #12]
  2bde24:	6828      	ldr	r0, [r5, #0]
  2bde26:	6803      	ldr	r3, [r0, #0]
  2bde28:	6c5b      	ldr	r3, [r3, #68]
  2bde2a:	4798      	blx	r3
  2bde2c:	2102      	movs	r1, #2
  2bde2e:	1c02      	adds	r2, r0, #0
  2bde30:	4b17      	ldr	r3, [pc, #92]	(2bde90 <_ZN9HudScreen19processTouchReleaseEv+0x1d4>)
  2bde32:	9803      	ldr	r0, [sp, #12]
  2bde34:	9700      	str	r7, [sp, #0]
  2bde36:	f092 fdb7 	bl	3509a8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  2bde3a:	6626      	str	r6, [r4, #96]
  2bde3c:	e766      	b.n	2bdd0c <_ZN9HudScreen19processTouchReleaseEv+0x50>
  2bde3e:	f06c fd25 	bl	32a88c <_ZN6Player12delockTargetEv>
  2bde42:	6626      	str	r6, [r4, #96]
  2bde44:	e762      	b.n	2bdd0c <_ZN9HudScreen19processTouchReleaseEv+0x50>
  2bde46:	f093 f811 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2bde4a:	1c07      	adds	r7, r0, #0
  2bde4c:	6828      	ldr	r0, [r5, #0]
  2bde4e:	6803      	ldr	r3, [r0, #0]
  2bde50:	6c5b      	ldr	r3, [r3, #68]
  2bde52:	4798      	blx	r3
  2bde54:	9b03      	ldr	r3, [sp, #12]
  2bde56:	1c02      	adds	r2, r0, #0
  2bde58:	2101      	movs	r1, #1
  2bde5a:	9300      	str	r3, [sp, #0]
  2bde5c:	1c38      	adds	r0, r7, #0
  2bde5e:	4b0c      	ldr	r3, [pc, #48]	(2bde90 <_ZN9HudScreen19processTouchReleaseEv+0x1d4>)
  2bde60:	f092 fda2 	bl	3509a8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  2bde64:	6626      	str	r6, [r4, #96]
  2bde66:	e751      	b.n	2bdd0c <_ZN9HudScreen19processTouchReleaseEv+0x50>
  2bde68:	6828      	ldr	r0, [r5, #0]
  2bde6a:	f069 fbc5 	bl	3275f8 <_ZN6Player10_GetTargetEv>
  2bde6e:	2800      	cmp	r0, #0
  2bde70:	d096      	beq.n	2bdda0 <_ZN9HudScreen19processTouchReleaseEv+0xe4>
  2bde72:	6828      	ldr	r0, [r5, #0]
  2bde74:	2100      	movs	r1, #0
  2bde76:	2201      	movs	r2, #1
  2bde78:	f06b fdda 	bl	329a30 <_ZN6Player10_SetTargetEP11LevelObjectb>
  2bde7c:	6626      	str	r6, [r4, #96]
  2bde7e:	e745      	b.n	2bdd0c <_ZN9HudScreen19processTouchReleaseEv+0x50>
  2bde80:	003b5ec0 	.word	0x003b5ec0
  2bde84:	000179bc 	.word	0x000179bc
  2bde88:	000001f3 	.word	0x000001f3
  2bde8c:	00002844 	.word	0x00002844
  2bde90:	3e99999a 	.word	0x3e99999a
  2bde94:	0000067a 	.word	0x0000067a
