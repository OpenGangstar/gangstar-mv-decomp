/* _ZN3NPC4LoadERKN7Structs3NPCE
 * NPC::Load(Structs::NPC const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47760
 * Address: 0x003265a5  Size: 0x1a8
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: NPC.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47760
 * Status: analysis listing
 */

003265a4 <_ZN3NPC4LoadERKN7Structs3NPCE>:
  3265a4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3265a6:	4647      	mov	r7, r8
  3265a8:	b480      	push	{r7}
  3265aa:	1c0d      	adds	r5, r1, #0
  3265ac:	b082      	sub	sp, #8
  3265ae:	2200      	movs	r2, #0
  3265b0:	1c04      	adds	r4, r0, #0
  3265b2:	f7eb febf 	bl	312334 <_ZN9Character4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE>
  3265b6:	6c2a      	ldr	r2, [r5, #64]
  3265b8:	4b53      	ldr	r3, [pc, #332]	(326708 <_ZN3NPC4LoadERKN7Structs3NPCE+0x164>)
  3265ba:	4f54      	ldr	r7, [pc, #336]	(32670c <_ZN3NPC4LoadERKN7Structs3NPCE+0x168>)
  3265bc:	4e54      	ldr	r6, [pc, #336]	(326710 <_ZN3NPC4LoadERKN7Structs3NPCE+0x16c>)
  3265be:	50e2      	str	r2, [r4, r3]
  3265c0:	6cab      	ldr	r3, [r5, #72]
  3265c2:	447e      	add	r6, pc
  3265c4:	51e3      	str	r3, [r4, r7]
  3265c6:	239d      	movs	r3, #157
  3265c8:	00db      	lsls	r3, r3, #3
  3265ca:	58e3      	ldr	r3, [r4, r3]
  3265cc:	4698      	mov	r8, r3
  3265ce:	f7a2 fd2f 	bl	2c9030 <_ZN15BehaviorManager11getInstanceEv>
  3265d2:	59e1      	ldr	r1, [r4, r7]
  3265d4:	f7a2 fd36 	bl	2c9044 <_ZNK15BehaviorManager11getBehaviorEi>
  3265d8:	1c01      	adds	r1, r0, #0
  3265da:	4640      	mov	r0, r8
  3265dc:	f7a1 fdc6 	bl	2c816c <_ZN12AIController11setBehaviorEPK8Behavior>
  3265e0:	2380      	movs	r3, #128
  3265e2:	58ea      	ldr	r2, [r5, r3]
  3265e4:	4b4b      	ldr	r3, [pc, #300]	(326714 <_ZN3NPC4LoadERKN7Structs3NPCE+0x170>)
  3265e6:	27b8      	movs	r7, #184
  3265e8:	00bf      	lsls	r7, r7, #2
  3265ea:	50e2      	str	r2, [r4, r3]
  3265ec:	23af      	movs	r3, #175
  3265ee:	00db      	lsls	r3, r3, #3
  3265f0:	50e2      	str	r2, [r4, r3]
  3265f2:	6eea      	ldr	r2, [r5, #108]
  3265f4:	23b1      	movs	r3, #177
  3265f6:	00db      	lsls	r3, r3, #3
  3265f8:	50e2      	str	r2, [r4, r3]
  3265fa:	23a4      	movs	r3, #164
  3265fc:	58ea      	ldr	r2, [r5, r3]
  3265fe:	4b46      	ldr	r3, [pc, #280]	(326718 <_ZN3NPC4LoadERKN7Structs3NPCE+0x174>)
  326600:	50e2      	str	r2, [r4, r3]
  326602:	23d7      	movs	r3, #215
  326604:	00db      	lsls	r3, r3, #3
  326606:	50e2      	str	r2, [r4, r3]
  326608:	6eaa      	ldr	r2, [r5, #104]
  32660a:	4b44      	ldr	r3, [pc, #272]	(32671c <_ZN3NPC4LoadERKN7Structs3NPCE+0x178>)
  32660c:	50e2      	str	r2, [r4, r3]
  32660e:	6cea      	ldr	r2, [r5, #76]
  326610:	3b08      	subs	r3, #8
  326612:	50e2      	str	r2, [r4, r3]
  326614:	6d2a      	ldr	r2, [r5, #80]
  326616:	23d8      	movs	r3, #216
  326618:	00db      	lsls	r3, r3, #3
  32661a:	50e2      	str	r2, [r4, r3]
  32661c:	6fea      	ldr	r2, [r5, #124]
  32661e:	23d9      	movs	r3, #217
  326620:	00db      	lsls	r3, r3, #3
  326622:	50e2      	str	r2, [r4, r3]
  326624:	6e2a      	ldr	r2, [r5, #96]
  326626:	4b3e      	ldr	r3, [pc, #248]	(326720 <_ZN3NPC4LoadERKN7Structs3NPCE+0x17c>)
  326628:	50e2      	str	r2, [r4, r3]
  32662a:	2290      	movs	r2, #144
  32662c:	58aa      	ldr	r2, [r5, r2]
  32662e:	23da      	movs	r3, #218
  326630:	00db      	lsls	r3, r3, #3
  326632:	50e2      	str	r2, [r4, r3]
  326634:	2388      	movs	r3, #136
  326636:	58ea      	ldr	r2, [r5, r3]
  326638:	4b3a      	ldr	r3, [pc, #232]	(326724 <_ZN3NPC4LoadERKN7Structs3NPCE+0x180>)
  32663a:	50e2      	str	r2, [r4, r3]
  32663c:	23db      	movs	r3, #219
  32663e:	00db      	lsls	r3, r3, #3
  326640:	2200      	movs	r2, #0
  326642:	50e2      	str	r2, [r4, r3]
  326644:	6d6a      	ldr	r2, [r5, #84]
  326646:	23e0      	movs	r3, #224
  326648:	00db      	lsls	r3, r3, #3
  32664a:	50e2      	str	r2, [r4, r3]
  32664c:	6e6a      	ldr	r2, [r5, #100]
  32664e:	23b3      	movs	r3, #179
  326650:	00db      	lsls	r3, r3, #3
  326652:	50e2      	str	r2, [r4, r3]
  326654:	22a0      	movs	r2, #160
  326656:	58aa      	ldr	r2, [r5, r2]
  326658:	23bb      	movs	r3, #187
  32665a:	00db      	lsls	r3, r3, #3
  32665c:	50e2      	str	r2, [r4, r3]
  32665e:	6dea      	ldr	r2, [r5, #92]
  326660:	4b31      	ldr	r3, [pc, #196]	(326728 <_ZN3NPC4LoadERKN7Structs3NPCE+0x184>)
  326662:	50e2      	str	r2, [r4, r3]
  326664:	2398      	movs	r3, #152
  326666:	58ea      	ldr	r2, [r5, r3]
  326668:	4b30      	ldr	r3, [pc, #192]	(32672c <_ZN3NPC4LoadERKN7Structs3NPCE+0x188>)
  32666a:	50e2      	str	r2, [r4, r3]
  32666c:	6c6b      	ldr	r3, [r5, #68]
  32666e:	51e3      	str	r3, [r4, r7]
  326670:	f778 fdec 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  326674:	59e1      	ldr	r1, [r4, r7]
  326676:	f009 fbb5 	bl	32fde4 <_ZNK16AnimationManager15getAnimationSetEi>
  32667a:	1c01      	adds	r1, r0, #0
  32667c:	1c20      	adds	r0, r4, #0
  32667e:	302c      	adds	r0, #44
  326680:	f7fe fdfc 	bl	32527c <_ZN4Data12AnimationSetaSERKS0_>
  326684:	6faa      	ldr	r2, [r5, #120]
  326686:	4b2a      	ldr	r3, [pc, #168]	(326730 <_ZN3NPC4LoadERKN7Structs3NPCE+0x18c>)
  326688:	50e2      	str	r2, [r4, r3]
  32668a:	6f6a      	ldr	r2, [r5, #116]
  32668c:	23c8      	movs	r3, #200
  32668e:	00db      	lsls	r3, r3, #3
  326690:	50e2      	str	r2, [r4, r3]
  326692:	6f2a      	ldr	r2, [r5, #112]
  326694:	4b27      	ldr	r3, [pc, #156]	(326734 <_ZN3NPC4LoadERKN7Structs3NPCE+0x190>)
  326696:	50e2      	str	r2, [r4, r3]
  326698:	2394      	movs	r3, #148
  32669a:	58ea      	ldr	r2, [r5, r3]
  32669c:	4b26      	ldr	r3, [pc, #152]	(326738 <_ZN3NPC4LoadERKN7Structs3NPCE+0x194>)
  32669e:	50e2      	str	r2, [r4, r3]
  3266a0:	4b26      	ldr	r3, [pc, #152]	(32673c <_ZN3NPC4LoadERKN7Structs3NPCE+0x198>)
  3266a2:	58f2      	ldr	r2, [r6, r3]
  3266a4:	2324      	movs	r3, #36
  3266a6:	5ce3      	ldrb	r3, [r4, r3]
  3266a8:	5cd3      	ldrb	r3, [r2, r3]
  3266aa:	2bff      	cmp	r3, #255
  3266ac:	d007      	beq.n	3266be <_ZN3NPC4LoadERKN7Structs3NPCE+0x11a>
  3266ae:	6c69      	ldr	r1, [r5, #68]
  3266b0:	1c20      	adds	r0, r4, #0
  3266b2:	f7e5 ff49 	bl	30c548 <_ZN9Character16loadAnimationSetEi>
  3266b6:	b002      	add	sp, #8
  3266b8:	bc04      	pop	{r2}
  3266ba:	4690      	mov	r8, r2
  3266bc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3266be:	23ba      	movs	r3, #186
  3266c0:	009b      	lsls	r3, r3, #2
  3266c2:	18e1      	adds	r1, r4, r3
  3266c4:	2200      	movs	r2, #0
  3266c6:	1c20      	adds	r0, r4, #0
  3266c8:	2301      	movs	r3, #1
  3266ca:	f7ea fd33 	bl	311134 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb>
  3266ce:	491c      	ldr	r1, [pc, #112]	(326740 <_ZN3NPC4LoadERKN7Structs3NPCE+0x19c>)
  3266d0:	6920      	ldr	r0, [r4, #16]
  3266d2:	1871      	adds	r1, r6, r1
  3266d4:	f0c4 f80e 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  3266d8:	4b1a      	ldr	r3, [pc, #104]	(326744 <_ZN3NPC4LoadERKN7Structs3NPCE+0x1a0>)
  3266da:	491b      	ldr	r1, [pc, #108]	(326748 <_ZN3NPC4LoadERKN7Structs3NPCE+0x1a4>)
  3266dc:	50e0      	str	r0, [r4, r3]
  3266de:	1871      	adds	r1, r6, r1
  3266e0:	6920      	ldr	r0, [r4, #16]
  3266e2:	f0c4 f807 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  3266e6:	23df      	movs	r3, #223
  3266e8:	00db      	lsls	r3, r3, #3
  3266ea:	50e0      	str	r0, [r4, r3]
  3266ec:	223f      	movs	r2, #63
  3266ee:	ab01      	add	r3, sp, #4
  3266f0:	6920      	ldr	r0, [r4, #16]
  3266f2:	701a      	strb	r2, [r3, #0]
  3266f4:	705a      	strb	r2, [r3, #1]
  3266f6:	709a      	strb	r2, [r3, #2]
  3266f8:	2201      	movs	r2, #1
  3266fa:	4252      	negs	r2, r2
  3266fc:	70da      	strb	r2, [r3, #3]
  3266fe:	9901      	ldr	r1, [sp, #4]
  326700:	2203      	movs	r2, #3
  326702:	f768 f8bd 	bl	28e880 <_ZN9GS3DStuff8SetColorEPN6glitch5scene10ISceneNodeENS0_5video6SColorENS_10eColorTypeE>
  326706:	e7d2      	b.n	3266ae <_ZN3NPC4LoadERKN7Structs3NPCE+0x10a>
  326708:	00000704 	.word	0x00000704
  32670c:	000004ec 	.word	0x000004ec
  326710:	0034d5c2 	.word	0x0034d5c2
  326714:	00000574 	.word	0x00000574
  326718:	000006b4 	.word	0x000006b4
  32671c:	000006c4 	.word	0x000006c4
  326720:	000006cc 	.word	0x000006cc
  326724:	000006d4 	.word	0x000006d4
  326728:	00000594 	.word	0x00000594
  32672c:	00000464 	.word	0x00000464
  326730:	0000063c 	.word	0x0000063c
  326734:	00000644 	.word	0x00000644
  326738:	000005bc 	.word	0x000005bc
  32673c:	00001e74 	.word	0x00001e74
  326740:	fff46bdc 	.word	0xfff46bdc
  326744:	000006f4 	.word	0x000006f4
  326748:	fff46bec 	.word	0xfff46bec
