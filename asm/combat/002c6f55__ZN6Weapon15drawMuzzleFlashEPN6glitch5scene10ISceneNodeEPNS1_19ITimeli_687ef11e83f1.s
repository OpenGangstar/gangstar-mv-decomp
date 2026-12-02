/* _ZN6Weapon15drawMuzzleFlashEPN6glitch5scene10ISceneNodeEPNS1_19ITimelineControllerE
 * Weapon::drawMuzzleFlash(glitch::scene::ISceneNode*, glitch::scene::ITimelineController*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54097
 * Address: 0x002c6f55  Size: 0x128
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54097
 * Status: analysis listing
 */

002c6f54 <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene10ISceneNodeEPNS1_19ITimelineControllerE>:
  2c6f54:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2c6f56:	4c40      	ldr	r4, [pc, #256]	(2c7058 <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene10ISceneNodeEPNS1_19ITimelineControllerE+0x104>)
  2c6f58:	4b40      	ldr	r3, [pc, #256]	(2c705c <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene10ISceneNodeEPNS1_19ITimelineControllerE+0x108>)
  2c6f5a:	1c15      	adds	r5, r2, #0
  2c6f5c:	447c      	add	r4, pc
  2c6f5e:	58e3      	ldr	r3, [r4, r3]
  2c6f60:	1c06      	adds	r6, r0, #0
  2c6f62:	1c0f      	adds	r7, r1, #0
  2c6f64:	781a      	ldrb	r2, [r3, #0]
  2c6f66:	2a00      	cmp	r2, #0
  2c6f68:	d002      	beq.n	2c6f70 <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene10ISceneNodeEPNS1_19ITimelineControllerE+0x1c>
  2c6f6a:	6b82      	ldr	r2, [r0, #56]
  2c6f6c:	2a04      	cmp	r2, #4
  2c6f6e:	d021      	beq.n	2c6fb4 <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene10ISceneNodeEPNS1_19ITimelineControllerE+0x60>
  2c6f70:	2f00      	cmp	r7, #0
  2c6f72:	d021      	beq.n	2c6fb8 <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene10ISceneNodeEPNS1_19ITimelineControllerE+0x64>
  2c6f74:	683b      	ldr	r3, [r7, #0]
  2c6f76:	1c38      	adds	r0, r7, #0
  2c6f78:	2101      	movs	r1, #1
  2c6f7a:	6c9b      	ldr	r3, [r3, #72]
  2c6f7c:	4798      	blx	r3
  2c6f7e:	2d00      	cmp	r5, #0
  2c6f80:	d017      	beq.n	2c6fb2 <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene10ISceneNodeEPNS1_19ITimelineControllerE+0x5e>
  2c6f82:	682b      	ldr	r3, [r5, #0]
  2c6f84:	1c28      	adds	r0, r5, #0
  2c6f86:	2100      	movs	r1, #0
  2c6f88:	6c1b      	ldr	r3, [r3, #64]
  2c6f8a:	4798      	blx	r3
  2c6f8c:	1c30      	adds	r0, r6, #0
  2c6f8e:	f7fe fac9 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c6f92:	280a      	cmp	r0, #10
  2c6f94:	d004      	beq.n	2c6fa0 <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene10ISceneNodeEPNS1_19ITimelineControllerE+0x4c>
  2c6f96:	682b      	ldr	r3, [r5, #0]
  2c6f98:	6929      	ldr	r1, [r5, #16]
  2c6f9a:	1c28      	adds	r0, r5, #0
  2c6f9c:	68db      	ldr	r3, [r3, #12]
  2c6f9e:	4798      	blx	r3
  2c6fa0:	1c30      	adds	r0, r6, #0
  2c6fa2:	f7fe fabf 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c6fa6:	280a      	cmp	r0, #10
  2c6fa8:	d051      	beq.n	2c704e <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene10ISceneNodeEPNS1_19ITimelineControllerE+0xfa>
  2c6faa:	4b2d      	ldr	r3, [pc, #180]	(2c7060 <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene10ISceneNodeEPNS1_19ITimelineControllerE+0x10c>)
  2c6fac:	60ef      	str	r7, [r5, #12]
  2c6fae:	58e3      	ldr	r3, [r4, r3]
  2c6fb0:	60ab      	str	r3, [r5, #8]
  2c6fb2:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2c6fb4:	2200      	movs	r2, #0
  2c6fb6:	701a      	strb	r2, [r3, #0]
  2c6fb8:	6bb3      	ldr	r3, [r6, #56]
  2c6fba:	2b04      	cmp	r3, #4
  2c6fbc:	d1f9      	bne.n	2c6fb2 <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene10ISceneNodeEPNS1_19ITimelineControllerE+0x5e>
  2c6fbe:	f7bb fa23 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c6fc2:	4b28      	ldr	r3, [pc, #160]	(2c7064 <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene10ISceneNodeEPNS1_19ITimelineControllerE+0x110>)
  2c6fc4:	4928      	ldr	r1, [pc, #160]	(2c7068 <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene10ISceneNodeEPNS1_19ITimelineControllerE+0x114>)
  2c6fc6:	2201      	movs	r2, #1
  2c6fc8:	58c3      	ldr	r3, [r0, r3]
  2c6fca:	1861      	adds	r1, r4, r1
  2c6fcc:	278c      	movs	r7, #140
  2c6fce:	6918      	ldr	r0, [r3, #16]
  2c6fd0:	4b26      	ldr	r3, [pc, #152]	(2c706c <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene10ISceneNodeEPNS1_19ITimelineControllerE+0x118>)
  2c6fd2:	58e3      	ldr	r3, [r4, r3]
  2c6fd4:	f1ae fd3a 	bl	475a4c <_ZN6glitch7collada16CColladaDatabase14constructSceneEPNS_5video12IVideoDriverEPKcbPNS0_15CColladaFactoryE>
  2c6fd8:	51f0      	str	r0, [r6, r7]
  2c6fda:	2800      	cmp	r0, #0
  2c6fdc:	d0e9      	beq.n	2c6fb2 <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene10ISceneNodeEPNS1_19ITimelineControllerE+0x5e>
  2c6fde:	4b24      	ldr	r3, [pc, #144]	(2c7070 <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene10ISceneNodeEPNS1_19ITimelineControllerE+0x11c>)
  2c6fe0:	58e5      	ldr	r5, [r4, r3]
  2c6fe2:	6828      	ldr	r0, [r5, #0]
  2c6fe4:	6803      	ldr	r3, [r0, #0]
  2c6fe6:	6c5b      	ldr	r3, [r3, #68]
  2c6fe8:	4798      	blx	r3
  2c6fea:	6900      	ldr	r0, [r0, #16]
  2c6fec:	2101      	movs	r1, #1
  2c6fee:	6803      	ldr	r3, [r0, #0]
  2c6ff0:	6c9b      	ldr	r3, [r3, #72]
  2c6ff2:	4798      	blx	r3
  2c6ff4:	6828      	ldr	r0, [r5, #0]
  2c6ff6:	6803      	ldr	r3, [r0, #0]
  2c6ff8:	6c5b      	ldr	r3, [r3, #68]
  2c6ffa:	4798      	blx	r3
  2c6ffc:	491d      	ldr	r1, [pc, #116]	(2c7074 <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene10ISceneNodeEPNS1_19ITimelineControllerE+0x120>)
  2c6ffe:	6900      	ldr	r0, [r0, #16]
  2c7000:	1861      	adds	r1, r4, r1
  2c7002:	f123 fb77 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  2c7006:	2800      	cmp	r0, #0
  2c7008:	d00f      	beq.n	2c702a <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene10ISceneNodeEPNS1_19ITimelineControllerE+0xd6>
  2c700a:	6803      	ldr	r3, [r0, #0]
  2c700c:	59f1      	ldr	r1, [r6, r7]
  2c700e:	6ddb      	ldr	r3, [r3, #92]
  2c7010:	4798      	blx	r3
  2c7012:	59f3      	ldr	r3, [r6, r7]
  2c7014:	681a      	ldr	r2, [r3, #0]
  2c7016:	3a0c      	subs	r2, #12
  2c7018:	6810      	ldr	r0, [r2, #0]
  2c701a:	1818      	adds	r0, r3, r0
  2c701c:	f7bb f866 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2c7020:	59f0      	ldr	r0, [r6, r7]
  2c7022:	2100      	movs	r1, #0
  2c7024:	6803      	ldr	r3, [r0, #0]
  2c7026:	6c9b      	ldr	r3, [r3, #72]
  2c7028:	4798      	blx	r3
  2c702a:	238c      	movs	r3, #140
  2c702c:	58f0      	ldr	r0, [r6, r3]
  2c702e:	f122 fa61 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  2c7032:	6802      	ldr	r2, [r0, #0]
  2c7034:	4282      	cmp	r2, r0
  2c7036:	d0bc      	beq.n	2c6fb2 <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene10ISceneNodeEPNS1_19ITimelineControllerE+0x5e>
  2c7038:	1c13      	adds	r3, r2, #0
  2c703a:	681b      	ldr	r3, [r3, #0]
  2c703c:	4298      	cmp	r0, r3
  2c703e:	d1fc      	bne.n	2c703a <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene10ISceneNodeEPNS1_19ITimelineControllerE+0xe6>
  2c7040:	6890      	ldr	r0, [r2, #8]
  2c7042:	6803      	ldr	r3, [r0, #0]
  2c7044:	6c5b      	ldr	r3, [r3, #68]
  2c7046:	4798      	blx	r3
  2c7048:	2390      	movs	r3, #144
  2c704a:	50f0      	str	r0, [r6, r3]
  2c704c:	e7b1      	b.n	2c6fb2 <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene10ISceneNodeEPNS1_19ITimelineControllerE+0x5e>
  2c704e:	4b0a      	ldr	r3, [pc, #40]	(2c7078 <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene10ISceneNodeEPNS1_19ITimelineControllerE+0x124>)
  2c7050:	60ee      	str	r6, [r5, #12]
  2c7052:	58e3      	ldr	r3, [r4, r3]
  2c7054:	60ab      	str	r3, [r5, #8]
  2c7056:	e7ac      	b.n	2c6fb2 <_ZN6Weapon15drawMuzzleFlashEPN6glitch5scene10ISceneNodeEPNS1_19ITimelineControllerE+0x5e>
  2c7058:	003acc28 	.word	0x003acc28
  2c705c:	0000084c 	.word	0x0000084c
  2c7060:	000010a0 	.word	0x000010a0
  2c7064:	000179bc 	.word	0x000179bc
  2c7068:	fff46a58 	.word	0xfff46a58
  2c706c:	00003310 	.word	0x00003310
  2c7070:	00002844 	.word	0x00002844
  2c7074:	fff46a0c 	.word	0xfff46a0c
  2c7078:	00002f34 	.word	0x00002f34
