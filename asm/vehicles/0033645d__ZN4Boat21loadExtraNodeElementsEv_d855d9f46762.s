/* _ZN4Boat21loadExtraNodeElementsEv
 * Boat::loadExtraNodeElements()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67554
 * Address: 0x0033645d  Size: 0x1d4
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67554
 * Status: analysis listing
 */

0033645c <_ZN4Boat21loadExtraNodeElementsEv>:
  33645c:	b5f0      	push	{r4, r5, r6, r7, lr}
  33645e:	4647      	mov	r7, r8
  336460:	b480      	push	{r7}
  336462:	b082      	sub	sp, #8
  336464:	4d63      	ldr	r5, [pc, #396]	(3365f4 <_ZN4Boat21loadExtraNodeElementsEv+0x198>)
  336466:	1c04      	adds	r4, r0, #0
  336468:	f74b ffce 	bl	282408 <_ZN11Application11GetInstanceEv>
  33646c:	4962      	ldr	r1, [pc, #392]	(3365f8 <_ZN4Boat21loadExtraNodeElementsEv+0x19c>)
  33646e:	447d      	add	r5, pc
  336470:	2788      	movs	r7, #136
  336472:	1869      	adds	r1, r5, r1
  336474:	6920      	ldr	r0, [r4, #16]
  336476:	59e6      	ldr	r6, [r4, r7]
  336478:	f0b4 f93c 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  33647c:	495f      	ldr	r1, [pc, #380]	(3365fc <_ZN4Boat21loadExtraNodeElementsEv+0x1a0>)
  33647e:	6030      	str	r0, [r6, #0]
  336480:	6920      	ldr	r0, [r4, #16]
  336482:	1869      	adds	r1, r5, r1
  336484:	59e6      	ldr	r6, [r4, r7]
  336486:	f0b4 f935 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  33648a:	495d      	ldr	r1, [pc, #372]	(336600 <_ZN4Boat21loadExtraNodeElementsEv+0x1a4>)
  33648c:	3690      	adds	r6, #144
  33648e:	6030      	str	r0, [r6, #0]
  336490:	1869      	adds	r1, r5, r1
  336492:	6920      	ldr	r0, [r4, #16]
  336494:	f0b4 f92e 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  336498:	495a      	ldr	r1, [pc, #360]	(336604 <_ZN4Boat21loadExtraNodeElementsEv+0x1a8>)
  33649a:	239e      	movs	r3, #158
  33649c:	009b      	lsls	r3, r3, #2
  33649e:	50e0      	str	r0, [r4, r3]
  3364a0:	1869      	adds	r1, r5, r1
  3364a2:	6920      	ldr	r0, [r4, #16]
  3364a4:	f0b4 f926 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  3364a8:	4b57      	ldr	r3, [pc, #348]	(336608 <_ZN4Boat21loadExtraNodeElementsEv+0x1ac>)
  3364aa:	4958      	ldr	r1, [pc, #352]	(33660c <_ZN4Boat21loadExtraNodeElementsEv+0x1b0>)
  3364ac:	2685      	movs	r6, #133
  3364ae:	50e0      	str	r0, [r4, r3]
  3364b0:	1869      	adds	r1, r5, r1
  3364b2:	6920      	ldr	r0, [r4, #16]
  3364b4:	f0b4 f91e 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  3364b8:	4b55      	ldr	r3, [pc, #340]	(336610 <_ZN4Boat21loadExtraNodeElementsEv+0x1b4>)
  3364ba:	4956      	ldr	r1, [pc, #344]	(336614 <_ZN4Boat21loadExtraNodeElementsEv+0x1b8>)
  3364bc:	00f6      	lsls	r6, r6, #3
  3364be:	50e0      	str	r0, [r4, r3]
  3364c0:	1869      	adds	r1, r5, r1
  3364c2:	6920      	ldr	r0, [r4, #16]
  3364c4:	f0b4 f916 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  3364c8:	4953      	ldr	r1, [pc, #332]	(336618 <_ZN4Boat21loadExtraNodeElementsEv+0x1bc>)
  3364ca:	2384      	movs	r3, #132
  3364cc:	00db      	lsls	r3, r3, #3
  3364ce:	50e0      	str	r0, [r4, r3]
  3364d0:	1869      	adds	r1, r5, r1
  3364d2:	6920      	ldr	r0, [r4, #16]
  3364d4:	f0b4 f90e 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  3364d8:	4950      	ldr	r1, [pc, #320]	(33661c <_ZN4Boat21loadExtraNodeElementsEv+0x1c0>)
  3364da:	51a0      	str	r0, [r4, r6]
  3364dc:	6920      	ldr	r0, [r4, #16]
  3364de:	1869      	adds	r1, r5, r1
  3364e0:	f0b4 f908 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  3364e4:	4f4e      	ldr	r7, [pc, #312]	(336620 <_ZN4Boat21loadExtraNodeElementsEv+0x1c4>)
  3364e6:	51e0      	str	r0, [r4, r7]
  3364e8:	f77d fa1e 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  3364ec:	59a3      	ldr	r3, [r4, r6]
  3364ee:	4680      	mov	r8, r0
  3364f0:	2b00      	cmp	r3, #0
  3364f2:	d100      	bne.n	3364f6 <_ZN4Boat21loadExtraNodeElementsEv+0x9a>
  3364f4:	e079      	b.n	3365ea <_ZN4Boat21loadExtraNodeElementsEv+0x18e>
  3364f6:	f77d fa17 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  3364fa:	494a      	ldr	r1, [pc, #296]	(336624 <_ZN4Boat21loadExtraNodeElementsEv+0x1c8>)
  3364fc:	2300      	movs	r3, #0
  3364fe:	2208      	movs	r2, #8
  336500:	1869      	adds	r1, r5, r1
  336502:	f77d fea9 	bl	2b4258 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  336506:	2387      	movs	r3, #135
  336508:	00db      	lsls	r3, r3, #3
  33650a:	50e0      	str	r0, [r4, r3]
  33650c:	2385      	movs	r3, #133
  33650e:	00db      	lsls	r3, r3, #3
  336510:	58e3      	ldr	r3, [r4, r3]
  336512:	1c01      	adds	r1, r0, #0
  336514:	2b00      	cmp	r3, #0
  336516:	d023      	beq.n	336560 <_ZN4Boat21loadExtraNodeElementsEv+0x104>
  336518:	2300      	movs	r3, #0
  33651a:	2200      	movs	r2, #0
  33651c:	4640      	mov	r0, r8
  33651e:	9300      	str	r3, [sp, #0]
  336520:	f77d fd1e 	bl	2b3f60 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv>
  336524:	2686      	movs	r6, #134
  336526:	00f6      	lsls	r6, r6, #3
  336528:	51a0      	str	r0, [r4, r6]
  33652a:	6803      	ldr	r3, [r0, #0]
  33652c:	2100      	movs	r1, #0
  33652e:	6c9b      	ldr	r3, [r3, #72]
  336530:	4798      	blx	r3
  336532:	59a0      	ldr	r0, [r4, r6]
  336534:	f0b2 ffde 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  336538:	6803      	ldr	r3, [r0, #0]
  33653a:	6898      	ldr	r0, [r3, #8]
  33653c:	6803      	ldr	r3, [r0, #0]
  33653e:	6c5b      	ldr	r3, [r3, #68]
  336540:	4798      	blx	r3
  336542:	2800      	cmp	r0, #0
  336544:	d003      	beq.n	33654e <_ZN4Boat21loadExtraNodeElementsEv+0xf2>
  336546:	6803      	ldr	r3, [r0, #0]
  336548:	2100      	movs	r1, #0
  33654a:	6c1b      	ldr	r3, [r3, #64]
  33654c:	4798      	blx	r3
  33654e:	2385      	movs	r3, #133
  336550:	00db      	lsls	r3, r3, #3
  336552:	58e0      	ldr	r0, [r4, r3]
  336554:	2386      	movs	r3, #134
  336556:	00db      	lsls	r3, r3, #3
  336558:	6802      	ldr	r2, [r0, #0]
  33655a:	58e1      	ldr	r1, [r4, r3]
  33655c:	6dd3      	ldr	r3, [r2, #92]
  33655e:	4798      	blx	r3
  336560:	4b2f      	ldr	r3, [pc, #188]	(336620 <_ZN4Boat21loadExtraNodeElementsEv+0x1c4>)
  336562:	58e3      	ldr	r3, [r4, r3]
  336564:	2b00      	cmp	r3, #0
  336566:	d023      	beq.n	3365b0 <_ZN4Boat21loadExtraNodeElementsEv+0x154>
  336568:	2387      	movs	r3, #135
  33656a:	00db      	lsls	r3, r3, #3
  33656c:	58e1      	ldr	r1, [r4, r3]
  33656e:	2200      	movs	r2, #0
  336570:	2300      	movs	r3, #0
  336572:	4640      	mov	r0, r8
  336574:	9300      	str	r3, [sp, #0]
  336576:	f77d fcf3 	bl	2b3f60 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv>
  33657a:	4e2b      	ldr	r6, [pc, #172]	(336628 <_ZN4Boat21loadExtraNodeElementsEv+0x1cc>)
  33657c:	2100      	movs	r1, #0
  33657e:	51a0      	str	r0, [r4, r6]
  336580:	6803      	ldr	r3, [r0, #0]
  336582:	6c9b      	ldr	r3, [r3, #72]
  336584:	4798      	blx	r3
  336586:	59a0      	ldr	r0, [r4, r6]
  336588:	f0b2 ffb4 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  33658c:	6803      	ldr	r3, [r0, #0]
  33658e:	6898      	ldr	r0, [r3, #8]
  336590:	6803      	ldr	r3, [r0, #0]
  336592:	6c5b      	ldr	r3, [r3, #68]
  336594:	4798      	blx	r3
  336596:	2800      	cmp	r0, #0
  336598:	d003      	beq.n	3365a2 <_ZN4Boat21loadExtraNodeElementsEv+0x146>
  33659a:	6803      	ldr	r3, [r0, #0]
  33659c:	2100      	movs	r1, #0
  33659e:	6c1b      	ldr	r3, [r3, #64]
  3365a0:	4798      	blx	r3
  3365a2:	4b1f      	ldr	r3, [pc, #124]	(336620 <_ZN4Boat21loadExtraNodeElementsEv+0x1c4>)
  3365a4:	4a20      	ldr	r2, [pc, #128]	(336628 <_ZN4Boat21loadExtraNodeElementsEv+0x1cc>)
  3365a6:	58e0      	ldr	r0, [r4, r3]
  3365a8:	58a1      	ldr	r1, [r4, r2]
  3365aa:	6803      	ldr	r3, [r0, #0]
  3365ac:	6ddb      	ldr	r3, [r3, #92]
  3365ae:	4798      	blx	r3
  3365b0:	481e      	ldr	r0, [pc, #120]	(33662c <_ZN4Boat21loadExtraNodeElementsEv+0x1d0>)
  3365b2:	2116      	movs	r1, #22
  3365b4:	1828      	adds	r0, r5, r0
  3365b6:	f761 f899 	bl	2976ec <_ZN9GS3DStuff22CreateMaterialRendererEPKc22E_CUSTOM_MATERIAL_TYPE>
  3365ba:	2584      	movs	r5, #132
  3365bc:	00ed      	lsls	r5, r5, #3
  3365be:	1c02      	adds	r2, r0, #0
  3365c0:	2100      	movs	r1, #0
  3365c2:	5960      	ldr	r0, [r4, r5]
  3365c4:	f75a fa4e 	bl	290a64 <_ZN9GS3DStuff18ChangeMaterialTypeEPN6glitch7collada14CMeshSceneNodeEij>
  3365c8:	5960      	ldr	r0, [r4, r5]
  3365ca:	25d4      	movs	r5, #212
  3365cc:	2191      	movs	r1, #145
  3365ce:	6803      	ldr	r3, [r0, #0]
  3365d0:	595b      	ldr	r3, [r3, r5]
  3365d2:	4798      	blx	r3
  3365d4:	239e      	movs	r3, #158
  3365d6:	009b      	lsls	r3, r3, #2
  3365d8:	58e0      	ldr	r0, [r4, r3]
  3365da:	21c8      	movs	r1, #200
  3365dc:	6803      	ldr	r3, [r0, #0]
  3365de:	595b      	ldr	r3, [r3, r5]
  3365e0:	4798      	blx	r3
  3365e2:	b002      	add	sp, #8
  3365e4:	bc04      	pop	{r2}
  3365e6:	4690      	mov	r8, r2
  3365e8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3365ea:	59e3      	ldr	r3, [r4, r7]
  3365ec:	2b00      	cmp	r3, #0
  3365ee:	d000      	beq.n	3365f2 <_ZN4Boat21loadExtraNodeElementsEv+0x196>
  3365f0:	e781      	b.n	3364f6 <_ZN4Boat21loadExtraNodeElementsEv+0x9a>
  3365f2:	e7dd      	b.n	3365b0 <_ZN4Boat21loadExtraNodeElementsEv+0x154>
  3365f4:	0033d716 	.word	0x0033d716
  3365f8:	fff4df98 	.word	0xfff4df98
  3365fc:	fff4dfac 	.word	0xfff4dfac
  336600:	fff4dfbc 	.word	0xfff4dfbc
  336604:	fff4dfd4 	.word	0xfff4dfd4
  336608:	0000041c 	.word	0x0000041c
  33660c:	fff4dfe4 	.word	0xfff4dfe4
  336610:	00000424 	.word	0x00000424
  336614:	fff4dff4 	.word	0xfff4dff4
  336618:	fff4e008 	.word	0xfff4e008
  33661c:	fff4e024 	.word	0xfff4e024
  336620:	0000042c 	.word	0x0000042c
  336624:	fff4e040 	.word	0xfff4e040
  336628:	00000434 	.word	0x00000434
  33662c:	fff4e058 	.word	0xfff4e058
