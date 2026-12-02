/* _ZN6Weapon16loadGatlingFlashEPKcPN6glitch5scene10ISceneNodeERS5_RPNS3_19ITimelineControllerE
 * Weapon::loadGatlingFlash(char const*, glitch::scene::ISceneNode*, glitch::scene::ISceneNode*&, glitch::scene::ITimelineController*&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70060
 * Address: 0x002c736d  Size: 0xb4
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70060
 * Status: analysis listing
 */

002c736c <_ZN6Weapon16loadGatlingFlashEPKcPN6glitch5scene10ISceneNodeERS5_RPNS3_19ITimelineControllerE>:
  2c736c:	b570      	push	{r4, r5, r6, lr}
  2c736e:	4c27      	ldr	r4, [pc, #156]	(2c740c <_ZN6Weapon16loadGatlingFlashEPKcPN6glitch5scene10ISceneNodeERS5_RPNS3_19ITimelineControllerE+0xa0>)
  2c7370:	1c1e      	adds	r6, r3, #0
  2c7372:	2300      	movs	r3, #0
  2c7374:	56cb      	ldrsb	r3, [r1, r3]
  2c7376:	447c      	add	r4, pc
  2c7378:	1c0d      	adds	r5, r1, #0
  2c737a:	2b00      	cmp	r3, #0
  2c737c:	d100      	bne.n	2c7380 <_ZN6Weapon16loadGatlingFlashEPKcPN6glitch5scene10ISceneNodeERS5_RPNS3_19ITimelineControllerE+0x14>
  2c737e:	bd70      	pop	{r4, r5, r6, pc}
  2c7380:	f7bb f842 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c7384:	4b22      	ldr	r3, [pc, #136]	(2c7410 <_ZN6Weapon16loadGatlingFlashEPKcPN6glitch5scene10ISceneNodeERS5_RPNS3_19ITimelineControllerE+0xa4>)
  2c7386:	1c29      	adds	r1, r5, #0
  2c7388:	2201      	movs	r2, #1
  2c738a:	58c3      	ldr	r3, [r0, r3]
  2c738c:	6918      	ldr	r0, [r3, #16]
  2c738e:	4b21      	ldr	r3, [pc, #132]	(2c7414 <_ZN6Weapon16loadGatlingFlashEPKcPN6glitch5scene10ISceneNodeERS5_RPNS3_19ITimelineControllerE+0xa8>)
  2c7390:	58e3      	ldr	r3, [r4, r3]
  2c7392:	f1ae fb5b 	bl	475a4c <_ZN6glitch7collada16CColladaDatabase14constructSceneEPNS_5video12IVideoDriverEPKcbPNS0_15CColladaFactoryE>
  2c7396:	6030      	str	r0, [r6, #0]
  2c7398:	2800      	cmp	r0, #0
  2c739a:	d0f0      	beq.n	2c737e <_ZN6Weapon16loadGatlingFlashEPKcPN6glitch5scene10ISceneNodeERS5_RPNS3_19ITimelineControllerE+0x12>
  2c739c:	4b1e      	ldr	r3, [pc, #120]	(2c7418 <_ZN6Weapon16loadGatlingFlashEPKcPN6glitch5scene10ISceneNodeERS5_RPNS3_19ITimelineControllerE+0xac>)
  2c739e:	58e5      	ldr	r5, [r4, r3]
  2c73a0:	6828      	ldr	r0, [r5, #0]
  2c73a2:	6803      	ldr	r3, [r0, #0]
  2c73a4:	6c5b      	ldr	r3, [r3, #68]
  2c73a6:	4798      	blx	r3
  2c73a8:	6900      	ldr	r0, [r0, #16]
  2c73aa:	2101      	movs	r1, #1
  2c73ac:	6803      	ldr	r3, [r0, #0]
  2c73ae:	6c9b      	ldr	r3, [r3, #72]
  2c73b0:	4798      	blx	r3
  2c73b2:	6828      	ldr	r0, [r5, #0]
  2c73b4:	6803      	ldr	r3, [r0, #0]
  2c73b6:	6c5b      	ldr	r3, [r3, #68]
  2c73b8:	4798      	blx	r3
  2c73ba:	4918      	ldr	r1, [pc, #96]	(2c741c <_ZN6Weapon16loadGatlingFlashEPKcPN6glitch5scene10ISceneNodeERS5_RPNS3_19ITimelineControllerE+0xb0>)
  2c73bc:	6900      	ldr	r0, [r0, #16]
  2c73be:	1861      	adds	r1, r4, r1
  2c73c0:	f123 f998 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  2c73c4:	2800      	cmp	r0, #0
  2c73c6:	d00f      	beq.n	2c73e8 <_ZN6Weapon16loadGatlingFlashEPKcPN6glitch5scene10ISceneNodeERS5_RPNS3_19ITimelineControllerE+0x7c>
  2c73c8:	6803      	ldr	r3, [r0, #0]
  2c73ca:	6831      	ldr	r1, [r6, #0]
  2c73cc:	6ddb      	ldr	r3, [r3, #92]
  2c73ce:	4798      	blx	r3
  2c73d0:	6833      	ldr	r3, [r6, #0]
  2c73d2:	681a      	ldr	r2, [r3, #0]
  2c73d4:	3a0c      	subs	r2, #12
  2c73d6:	6810      	ldr	r0, [r2, #0]
  2c73d8:	1818      	adds	r0, r3, r0
  2c73da:	f7ba fe87 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2c73de:	6830      	ldr	r0, [r6, #0]
  2c73e0:	2100      	movs	r1, #0
  2c73e2:	6803      	ldr	r3, [r0, #0]
  2c73e4:	6c9b      	ldr	r3, [r3, #72]
  2c73e6:	4798      	blx	r3
  2c73e8:	6830      	ldr	r0, [r6, #0]
  2c73ea:	f122 f883 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  2c73ee:	6802      	ldr	r2, [r0, #0]
  2c73f0:	4282      	cmp	r2, r0
  2c73f2:	d0c4      	beq.n	2c737e <_ZN6Weapon16loadGatlingFlashEPKcPN6glitch5scene10ISceneNodeERS5_RPNS3_19ITimelineControllerE+0x12>
  2c73f4:	1c13      	adds	r3, r2, #0
  2c73f6:	681b      	ldr	r3, [r3, #0]
  2c73f8:	4298      	cmp	r0, r3
  2c73fa:	d1fc      	bne.n	2c73f6 <_ZN6Weapon16loadGatlingFlashEPKcPN6glitch5scene10ISceneNodeERS5_RPNS3_19ITimelineControllerE+0x8a>
  2c73fc:	6890      	ldr	r0, [r2, #8]
  2c73fe:	6803      	ldr	r3, [r0, #0]
  2c7400:	6c5b      	ldr	r3, [r3, #68]
  2c7402:	4798      	blx	r3
  2c7404:	9b04      	ldr	r3, [sp, #16]
  2c7406:	6018      	str	r0, [r3, #0]
  2c7408:	e7b9      	b.n	2c737e <_ZN6Weapon16loadGatlingFlashEPKcPN6glitch5scene10ISceneNodeERS5_RPNS3_19ITimelineControllerE+0x12>
  2c740a:	46c0      	nop			(mov r8, r8)
  2c740c:	003ac80e 	.word	0x003ac80e
  2c7410:	000179bc 	.word	0x000179bc
  2c7414:	00003310 	.word	0x00003310
  2c7418:	00002844 	.word	0x00002844
  2c741c:	fff46a0c 	.word	0xfff46a0c
