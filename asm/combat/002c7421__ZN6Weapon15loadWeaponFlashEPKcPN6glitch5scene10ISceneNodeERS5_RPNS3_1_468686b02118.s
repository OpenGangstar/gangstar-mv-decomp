/* _ZN6Weapon15loadWeaponFlashEPKcPN6glitch5scene10ISceneNodeERS5_RPNS3_19ITimelineControllerE
 * Weapon::loadWeaponFlash(char const*, glitch::scene::ISceneNode*, glitch::scene::ISceneNode*&, glitch::scene::ITimelineController*&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71698
 * Address: 0x002c7421  Size: 0x9c
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71698
 * Status: analysis listing
 */

002c7420 <_ZN6Weapon15loadWeaponFlashEPKcPN6glitch5scene10ISceneNodeERS5_RPNS3_19ITimelineControllerE>:
  2c7420:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2c7422:	4c22      	ldr	r4, [pc, #136]	(2c74ac <_ZN6Weapon15loadWeaponFlashEPKcPN6glitch5scene10ISceneNodeERS5_RPNS3_19ITimelineControllerE+0x8c>)
  2c7424:	1c1e      	adds	r6, r3, #0
  2c7426:	2300      	movs	r3, #0
  2c7428:	56cb      	ldrsb	r3, [r1, r3]
  2c742a:	447c      	add	r4, pc
  2c742c:	1c0d      	adds	r5, r1, #0
  2c742e:	1c17      	adds	r7, r2, #0
  2c7430:	2b00      	cmp	r3, #0
  2c7432:	d100      	bne.n	2c7436 <_ZN6Weapon15loadWeaponFlashEPKcPN6glitch5scene10ISceneNodeERS5_RPNS3_19ITimelineControllerE+0x16>
  2c7434:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2c7436:	f7ba ffe7 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c743a:	4b1d      	ldr	r3, [pc, #116]	(2c74b0 <_ZN6Weapon15loadWeaponFlashEPKcPN6glitch5scene10ISceneNodeERS5_RPNS3_19ITimelineControllerE+0x90>)
  2c743c:	1c29      	adds	r1, r5, #0
  2c743e:	2201      	movs	r2, #1
  2c7440:	58c3      	ldr	r3, [r0, r3]
  2c7442:	6918      	ldr	r0, [r3, #16]
  2c7444:	4b1b      	ldr	r3, [pc, #108]	(2c74b4 <_ZN6Weapon15loadWeaponFlashEPKcPN6glitch5scene10ISceneNodeERS5_RPNS3_19ITimelineControllerE+0x94>)
  2c7446:	58e3      	ldr	r3, [r4, r3]
  2c7448:	f1ae fb00 	bl	475a4c <_ZN6glitch7collada16CColladaDatabase14constructSceneEPNS_5video12IVideoDriverEPKcbPNS0_15CColladaFactoryE>
  2c744c:	6030      	str	r0, [r6, #0]
  2c744e:	2800      	cmp	r0, #0
  2c7450:	d0f0      	beq.n	2c7434 <_ZN6Weapon15loadWeaponFlashEPKcPN6glitch5scene10ISceneNodeERS5_RPNS3_19ITimelineControllerE+0x14>
  2c7452:	683b      	ldr	r3, [r7, #0]
  2c7454:	1c38      	adds	r0, r7, #0
  2c7456:	2101      	movs	r1, #1
  2c7458:	6c9b      	ldr	r3, [r3, #72]
  2c745a:	4798      	blx	r3
  2c745c:	4916      	ldr	r1, [pc, #88]	(2c74b8 <_ZN6Weapon15loadWeaponFlashEPKcPN6glitch5scene10ISceneNodeERS5_RPNS3_19ITimelineControllerE+0x98>)
  2c745e:	1c38      	adds	r0, r7, #0
  2c7460:	1861      	adds	r1, r4, r1
  2c7462:	f123 f947 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  2c7466:	2800      	cmp	r0, #0
  2c7468:	d00f      	beq.n	2c748a <_ZN6Weapon15loadWeaponFlashEPKcPN6glitch5scene10ISceneNodeERS5_RPNS3_19ITimelineControllerE+0x6a>
  2c746a:	6803      	ldr	r3, [r0, #0]
  2c746c:	6831      	ldr	r1, [r6, #0]
  2c746e:	6ddb      	ldr	r3, [r3, #92]
  2c7470:	4798      	blx	r3
  2c7472:	6833      	ldr	r3, [r6, #0]
  2c7474:	681a      	ldr	r2, [r3, #0]
  2c7476:	3a0c      	subs	r2, #12
  2c7478:	6810      	ldr	r0, [r2, #0]
  2c747a:	1818      	adds	r0, r3, r0
  2c747c:	f7ba fe36 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2c7480:	6830      	ldr	r0, [r6, #0]
  2c7482:	2100      	movs	r1, #0
  2c7484:	6803      	ldr	r3, [r0, #0]
  2c7486:	6c9b      	ldr	r3, [r3, #72]
  2c7488:	4798      	blx	r3
  2c748a:	6830      	ldr	r0, [r6, #0]
  2c748c:	f122 f832 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  2c7490:	6802      	ldr	r2, [r0, #0]
  2c7492:	4282      	cmp	r2, r0
  2c7494:	d0ce      	beq.n	2c7434 <_ZN6Weapon15loadWeaponFlashEPKcPN6glitch5scene10ISceneNodeERS5_RPNS3_19ITimelineControllerE+0x14>
  2c7496:	1c13      	adds	r3, r2, #0
  2c7498:	681b      	ldr	r3, [r3, #0]
  2c749a:	4298      	cmp	r0, r3
  2c749c:	d1fc      	bne.n	2c7498 <_ZN6Weapon15loadWeaponFlashEPKcPN6glitch5scene10ISceneNodeERS5_RPNS3_19ITimelineControllerE+0x78>
  2c749e:	6890      	ldr	r0, [r2, #8]
  2c74a0:	6803      	ldr	r3, [r0, #0]
  2c74a2:	6c5b      	ldr	r3, [r3, #68]
  2c74a4:	4798      	blx	r3
  2c74a6:	9b06      	ldr	r3, [sp, #24]
  2c74a8:	6018      	str	r0, [r3, #0]
  2c74aa:	e7c3      	b.n	2c7434 <_ZN6Weapon15loadWeaponFlashEPKcPN6glitch5scene10ISceneNodeERS5_RPNS3_19ITimelineControllerE+0x14>
  2c74ac:	003ac75a 	.word	0x003ac75a
  2c74b0:	000179bc 	.word	0x000179bc
  2c74b4:	00003310 	.word	0x00003310
  2c74b8:	fff46a0c 	.word	0xfff46a0c
