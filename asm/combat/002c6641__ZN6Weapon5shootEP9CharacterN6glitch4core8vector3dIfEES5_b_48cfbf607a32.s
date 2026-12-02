/* _ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b
 * Weapon::shoot(Character*, glitch::core::vector3d<float>, glitch::core::vector3d<float>, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57153
 * Address: 0x002c6641  Size: 0x718
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57153
 * Status: analysis listing
 */

002c6640 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b>:
  2c6640:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c6642:	465f      	mov	r7, fp
  2c6644:	4656      	mov	r6, sl
  2c6646:	464d      	mov	r5, r9
  2c6648:	4644      	mov	r4, r8
  2c664a:	b4f0      	push	{r4, r5, r6, r7}
  2c664c:	b0d7      	sub	sp, #348
  2c664e:	1c1f      	adds	r7, r3, #0
  2c6650:	ab60      	add	r3, sp, #384
  2c6652:	4cdd      	ldr	r4, [pc, #884]	(2c69c8 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x388>)
  2c6654:	781b      	ldrb	r3, [r3, #0]
  2c6656:	1c05      	adds	r5, r0, #0
  2c6658:	1c08      	adds	r0, r1, #0
  2c665a:	447c      	add	r4, pc
  2c665c:	1c0e      	adds	r6, r1, #0
  2c665e:	4692      	mov	sl, r2
  2c6660:	9311      	str	r3, [sp, #68]
  2c6662:	f7c8 f875 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  2c6666:	2800      	cmp	r0, #0
  2c6668:	d000      	beq.n	2c666c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x2c>
  2c666a:	e2cf      	b.n	2c6c0c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x5cc>
  2c666c:	1c28      	adds	r0, r5, #0
  2c666e:	f7fe ff59 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c6672:	280f      	cmp	r0, #15
  2c6674:	d009      	beq.n	2c668a <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x4a>
  2c6676:	1c28      	adds	r0, r5, #0
  2c6678:	f7fe ff54 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c667c:	2804      	cmp	r0, #4
  2c667e:	d004      	beq.n	2c668a <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x4a>
  2c6680:	6c6b      	ldr	r3, [r5, #68]
  2c6682:	2b00      	cmp	r3, #0
  2c6684:	db01      	blt.n	2c668a <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x4a>
  2c6686:	3b01      	subs	r3, #1
  2c6688:	646b      	str	r3, [r5, #68]
  2c668a:	6d2b      	ldr	r3, [r5, #80]
  2c668c:	2b00      	cmp	r3, #0
  2c668e:	dc00      	bgt.n	2c6692 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x52>
  2c6690:	e185      	b.n	2c699e <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x35e>
  2c6692:	2100      	movs	r1, #0
  2c6694:	2200      	movs	r2, #0
  2c6696:	4689      	mov	r9, r1
  2c6698:	4690      	mov	r8, r2
  2c669a:	23ba      	movs	r3, #186
  2c669c:	2188      	movs	r1, #136
  2c669e:	22d9      	movs	r2, #217
  2c66a0:	005b      	lsls	r3, r3, #1
  2c66a2:	0049      	lsls	r1, r1, #1
  2c66a4:	00d2      	lsls	r2, r2, #3
  2c66a6:	ac43      	add	r4, sp, #268
  2c66a8:	930e      	str	r3, [sp, #56]
  2c66aa:	910f      	str	r1, [sp, #60]
  2c66ac:	9210      	str	r2, [sp, #64]
  2c66ae:	9707      	str	r7, [sp, #28]
  2c66b0:	e0b1      	b.n	2c6816 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x1d6>
  2c66b2:	4ac6      	ldr	r2, [pc, #792]	(2c69cc <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x38c>)
  2c66b4:	58b2      	ldr	r2, [r6, r2]
  2c66b6:	4693      	mov	fp, r2
  2c66b8:	4659      	mov	r1, fp
  2c66ba:	980a      	ldr	r0, [sp, #40]
  2c66bc:	f7b8 ed66 	blx	27f18c <_stack+0x1ff18c>
  2c66c0:	9a07      	ldr	r2, [sp, #28]
  2c66c2:	6851      	ldr	r1, [r2, #4]
  2c66c4:	f7b8 ec8a 	blx	27efdc <_stack+0x1fefdc>
  2c66c8:	4659      	mov	r1, fp
  2c66ca:	6060      	str	r0, [r4, #4]
  2c66cc:	1c38      	adds	r0, r7, #0
  2c66ce:	f7b8 ed5e 	blx	27f18c <_stack+0x1ff18c>
  2c66d2:	9b07      	ldr	r3, [sp, #28]
  2c66d4:	6899      	ldr	r1, [r3, #8]
  2c66d6:	f7b8 ec82 	blx	27efdc <_stack+0x1fefdc>
  2c66da:	4659      	mov	r1, fp
  2c66dc:	1c07      	adds	r7, r0, #0
  2c66de:	980b      	ldr	r0, [sp, #44]
  2c66e0:	f7b8 ed54 	blx	27f18c <_stack+0x1ff18c>
  2c66e4:	9a07      	ldr	r2, [sp, #28]
  2c66e6:	6811      	ldr	r1, [r2, #0]
  2c66e8:	f7b8 ec78 	blx	27efdc <_stack+0x1fefdc>
  2c66ec:	60a7      	str	r7, [r4, #8]
  2c66ee:	6020      	str	r0, [r4, #0]
  2c66f0:	6bab      	ldr	r3, [r5, #56]
  2c66f2:	2b0b      	cmp	r3, #11
  2c66f4:	d100      	bne.n	2c66f8 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0xb8>
  2c66f6:	e13c      	b.n	2c6972 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x332>
  2c66f8:	2b0c      	cmp	r3, #12
  2c66fa:	d100      	bne.n	2c66fe <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0xbe>
  2c66fc:	e17f      	b.n	2c69fe <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x3be>
  2c66fe:	2b0d      	cmp	r3, #13
  2c6700:	d100      	bne.n	2c6704 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0xc4>
  2c6702:	e1e5      	b.n	2c6ad0 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x490>
  2c6704:	2b0a      	cmp	r3, #10
  2c6706:	d100      	bne.n	2c670a <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0xca>
  2c6708:	e241      	b.n	2c6b8e <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x54e>
  2c670a:	466b      	mov	r3, sp
  2c670c:	4642      	mov	r2, r8
  2c670e:	3358      	adds	r3, #88
  2c6710:	a919      	add	r1, sp, #100
  2c6712:	604a      	str	r2, [r1, #4]
  2c6714:	608a      	str	r2, [r1, #8]
  2c6716:	605a      	str	r2, [r3, #4]
  2c6718:	609a      	str	r2, [r3, #8]
  2c671a:	1c20      	adds	r0, r4, #0
  2c671c:	9219      	str	r2, [sp, #100]
  2c671e:	9309      	str	r3, [sp, #36]
  2c6720:	9216      	str	r2, [sp, #88]
  2c6722:	468b      	mov	fp, r1
  2c6724:	2700      	movs	r7, #0
  2c6726:	f7c9 fba7 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2c672a:	1c28      	adds	r0, r5, #0
  2c672c:	9755      	str	r7, [sp, #340]
  2c672e:	f7fe ff03 	bl	2c5538 <_ZNK6Weapon8getRangeEv>
  2c6732:	f7b8 eb2e 	blx	27ed90 <_stack+0x1fed90>
  2c6736:	6861      	ldr	r1, [r4, #4]
  2c6738:	1c07      	adds	r7, r0, #0
  2c673a:	f7b8 ed28 	blx	27f18c <_stack+0x1ff18c>
  2c673e:	68a1      	ldr	r1, [r4, #8]
  2c6740:	900c      	str	r0, [sp, #48]
  2c6742:	1c38      	adds	r0, r7, #0
  2c6744:	f7b8 ed22 	blx	27f18c <_stack+0x1ff18c>
  2c6748:	4669      	mov	r1, sp
  2c674a:	314c      	adds	r1, #76
  2c674c:	900d      	str	r0, [sp, #52]
  2c674e:	910b      	str	r1, [sp, #44]
  2c6750:	1c38      	adds	r0, r7, #0
  2c6752:	6821      	ldr	r1, [r4, #0]
  2c6754:	f7b8 ed1a 	blx	27f18c <_stack+0x1ff18c>
  2c6758:	9b0c      	ldr	r3, [sp, #48]
  2c675a:	9a0b      	ldr	r2, [sp, #44]
  2c675c:	2100      	movs	r1, #0
  2c675e:	9013      	str	r0, [sp, #76]
  2c6760:	6053      	str	r3, [r2, #4]
  2c6762:	9f0d      	ldr	r7, [sp, #52]
  2c6764:	2301      	movs	r3, #1
  2c6766:	1c30      	adds	r0, r6, #0
  2c6768:	6097      	str	r7, [r2, #8]
  2c676a:	9300      	str	r3, [sp, #0]
  2c676c:	9b09      	ldr	r3, [sp, #36]
  2c676e:	465a      	mov	r2, fp
  2c6770:	9101      	str	r1, [sp, #4]
  2c6772:	9303      	str	r3, [sp, #12]
  2c6774:	ab55      	add	r3, sp, #340
  2c6776:	9202      	str	r2, [sp, #8]
  2c6778:	9304      	str	r3, [sp, #16]
  2c677a:	9105      	str	r1, [sp, #20]
  2c677c:	2301      	movs	r3, #1
  2c677e:	4651      	mov	r1, sl
  2c6780:	9a0b      	ldr	r2, [sp, #44]
  2c6782:	f7d9 fa37 	bl	29fbf4 <_ZN11LevelObject7TestRayERKN6glitch4core8vector3dIfEES5_bbbPS3_S6_PP7b2ShapeS6_>
  2c6786:	2301      	movs	r3, #1
  2c6788:	4043      	eors	r3, r0
  2c678a:	061b      	lsls	r3, r3, #24
  2c678c:	0e1b      	lsrs	r3, r3, #24
  2c678e:	930b      	str	r3, [sp, #44]
  2c6790:	9b55      	ldr	r3, [sp, #340]
  2c6792:	2b00      	cmp	r3, #0
  2c6794:	d100      	bne.n	2c6798 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x158>
  2c6796:	e1eb      	b.n	2c6b70 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x530>
  2c6798:	68da      	ldr	r2, [r3, #12]
  2c679a:	2390      	movs	r3, #144
  2c679c:	58d3      	ldr	r3, [r2, r3]
  2c679e:	2b00      	cmp	r3, #0
  2c67a0:	d100      	bne.n	2c67a4 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x164>
  2c67a2:	e1e5      	b.n	2c6b70 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x530>
  2c67a4:	681b      	ldr	r3, [r3, #0]
  2c67a6:	930a      	str	r3, [sp, #40]
  2c67a8:	990b      	ldr	r1, [sp, #44]
  2c67aa:	2900      	cmp	r1, #0
  2c67ac:	d100      	bne.n	2c67b0 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x170>
  2c67ae:	e172      	b.n	2c6a96 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x456>
  2c67b0:	465a      	mov	r2, fp
  2c67b2:	6813      	ldr	r3, [r2, #0]
  2c67b4:	6023      	str	r3, [r4, #0]
  2c67b6:	6853      	ldr	r3, [r2, #4]
  2c67b8:	6063      	str	r3, [r4, #4]
  2c67ba:	6893      	ldr	r3, [r2, #8]
  2c67bc:	60a3      	str	r3, [r4, #8]
  2c67be:	f7c8 f833 	bl	28e828 <_ZN9GS3DStuff16GetBulletManagerEv>
  2c67c2:	9b09      	ldr	r3, [sp, #36]
  2c67c4:	4651      	mov	r1, sl
  2c67c6:	1c22      	adds	r2, r4, #0
  2c67c8:	9300      	str	r3, [sp, #0]
  2c67ca:	9b0b      	ldr	r3, [sp, #44]
  2c67cc:	f044 fa68 	bl	30aca0 <_ZN18BulletTraceManager15PlayBulletTraceERKN6glitch4core8vector3dIfEES5_bS5_>
  2c67d0:	9f0a      	ldr	r7, [sp, #40]
  2c67d2:	2f00      	cmp	r7, #0
  2c67d4:	d019      	beq.n	2c680a <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x1ca>
  2c67d6:	683a      	ldr	r2, [r7, #0]
  2c67d8:	23b8      	movs	r3, #184
  2c67da:	1c28      	adds	r0, r5, #0
  2c67dc:	58d3      	ldr	r3, [r2, r3]
  2c67de:	930b      	str	r3, [sp, #44]
  2c67e0:	f7fe feb2 	bl	2c5548 <_ZNK6Weapon9getDamageEv>
  2c67e4:	9f0b      	ldr	r7, [sp, #44]
  2c67e6:	1c01      	adds	r1, r0, #0
  2c67e8:	2200      	movs	r2, #0
  2c67ea:	980a      	ldr	r0, [sp, #40]
  2c67ec:	1c33      	adds	r3, r6, #0
  2c67ee:	47b8      	blx	r7
  2c67f0:	1c07      	adds	r7, r0, #0
  2c67f2:	980a      	ldr	r0, [sp, #40]
  2c67f4:	f7d7 f824 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2c67f8:	2800      	cmp	r0, #0
  2c67fa:	d006      	beq.n	2c680a <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x1ca>
  2c67fc:	2f00      	cmp	r7, #0
  2c67fe:	d004      	beq.n	2c680a <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x1ca>
  2c6800:	980a      	ldr	r0, [sp, #40]
  2c6802:	4659      	mov	r1, fp
  2c6804:	9a09      	ldr	r2, [sp, #36]
  2c6806:	f049 faa9 	bl	30fd5c <_ZN9Character15showBloodSplashERKN6glitch4core8vector3dIfEES5_>
  2c680a:	6d2b      	ldr	r3, [r5, #80]
  2c680c:	2101      	movs	r1, #1
  2c680e:	4489      	add	r9, r1
  2c6810:	454b      	cmp	r3, r9
  2c6812:	dc00      	bgt.n	2c6816 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x1d6>
  2c6814:	e0c3      	b.n	2c699e <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x35e>
  2c6816:	4643      	mov	r3, r8
  2c6818:	6023      	str	r3, [r4, #0]
  2c681a:	6063      	str	r3, [r4, #4]
  2c681c:	60a3      	str	r3, [r4, #8]
  2c681e:	6833      	ldr	r3, [r6, #0]
  2c6820:	9f0e      	ldr	r7, [sp, #56]
  2c6822:	1c30      	adds	r0, r6, #0
  2c6824:	59db      	ldr	r3, [r3, r7]
  2c6826:	4798      	blx	r3
  2c6828:	2800      	cmp	r0, #0
  2c682a:	d177      	bne.n	2c691c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x2dc>
  2c682c:	4968      	ldr	r1, [pc, #416]	(2c69d0 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x390>)
  2c682e:	5870      	ldr	r0, [r6, r1]
  2c6830:	2800      	cmp	r0, #0
  2c6832:	d037      	beq.n	2c68a4 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x264>
  2c6834:	f7d7 f804 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2c6838:	2800      	cmp	r0, #0
  2c683a:	d100      	bne.n	2c683e <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x1fe>
  2c683c:	e0ce      	b.n	2c69dc <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x39c>
  2c683e:	4a64      	ldr	r2, [pc, #400]	(2c69d0 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x390>)
  2c6840:	58b0      	ldr	r0, [r6, r2]
  2c6842:	f7c7 ff85 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  2c6846:	2800      	cmp	r0, #0
  2c6848:	d100      	bne.n	2c684c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x20c>
  2c684a:	e17d      	b.n	2c6b48 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x508>
  2c684c:	4b60      	ldr	r3, [pc, #384]	(2c69d0 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x390>)
  2c684e:	2780      	movs	r7, #128
  2c6850:	007f      	lsls	r7, r7, #1
  2c6852:	58f0      	ldr	r0, [r6, r3]
  2c6854:	2386      	movs	r3, #134
  2c6856:	005b      	lsls	r3, r3, #1
  2c6858:	6802      	ldr	r2, [r0, #0]
  2c685a:	446f      	add	r7, sp
  2c685c:	58d3      	ldr	r3, [r2, r3]
  2c685e:	4798      	blx	r3
  2c6860:	6803      	ldr	r3, [r0, #0]
  2c6862:	1c01      	adds	r1, r0, #0
  2c6864:	1c38      	adds	r0, r7, #0
  2c6866:	6ddb      	ldr	r3, [r3, #92]
  2c6868:	4798      	blx	r3
  2c686a:	9907      	ldr	r1, [sp, #28]
  2c686c:	687b      	ldr	r3, [r7, #4]
  2c686e:	9840      	ldr	r0, [sp, #256]
  2c6870:	604b      	str	r3, [r1, #4]
  2c6872:	68bb      	ldr	r3, [r7, #8]
  2c6874:	6008      	str	r0, [r1, #0]
  2c6876:	608b      	str	r3, [r1, #8]
  2c6878:	4652      	mov	r2, sl
  2c687a:	6811      	ldr	r1, [r2, #0]
  2c687c:	f7b8 e812 	blx	27e8a4 <_stack+0x1fe8a4>
  2c6880:	9b07      	ldr	r3, [sp, #28]
  2c6882:	4657      	mov	r7, sl
  2c6884:	6879      	ldr	r1, [r7, #4]
  2c6886:	6018      	str	r0, [r3, #0]
  2c6888:	6858      	ldr	r0, [r3, #4]
  2c688a:	f7b8 e80c 	blx	27e8a4 <_stack+0x1fe8a4>
  2c688e:	9907      	ldr	r1, [sp, #28]
  2c6890:	6048      	str	r0, [r1, #4]
  2c6892:	6888      	ldr	r0, [r1, #8]
  2c6894:	68b9      	ldr	r1, [r7, #8]
  2c6896:	f7b8 e806 	blx	27e8a4 <_stack+0x1fe8a4>
  2c689a:	9a07      	ldr	r2, [sp, #28]
  2c689c:	6090      	str	r0, [r2, #8]
  2c689e:	9807      	ldr	r0, [sp, #28]
  2c68a0:	f7c9 faea 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2c68a4:	f7b8 ec90 	blx	27f1c8 <_stack+0x1ff1c8>
  2c68a8:	21c9      	movs	r1, #201
  2c68aa:	f7b8 ea42 	blx	27ed30 <_stack+0x1fed30>
  2c68ae:	1c08      	adds	r0, r1, #0
  2c68b0:	3864      	subs	r0, #100
  2c68b2:	f7b8 ea6e 	blx	27ed90 <_stack+0x1fed90>
  2c68b6:	4947      	ldr	r1, [pc, #284]	(2c69d4 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x394>)
  2c68b8:	f7b8 ec68 	blx	27f18c <_stack+0x1ff18c>
  2c68bc:	6ce9      	ldr	r1, [r5, #76]
  2c68be:	f7b8 ec66 	blx	27f18c <_stack+0x1ff18c>
  2c68c2:	900b      	str	r0, [sp, #44]
  2c68c4:	f7b8 ec80 	blx	27f1c8 <_stack+0x1ff1c8>
  2c68c8:	21c9      	movs	r1, #201
  2c68ca:	f7b8 ea32 	blx	27ed30 <_stack+0x1fed30>
  2c68ce:	1c08      	adds	r0, r1, #0
  2c68d0:	3864      	subs	r0, #100
  2c68d2:	f7b8 ea5e 	blx	27ed90 <_stack+0x1fed90>
  2c68d6:	493f      	ldr	r1, [pc, #252]	(2c69d4 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x394>)
  2c68d8:	f7b8 ec58 	blx	27f18c <_stack+0x1ff18c>
  2c68dc:	6ce9      	ldr	r1, [r5, #76]
  2c68de:	f7b8 ec56 	blx	27f18c <_stack+0x1ff18c>
  2c68e2:	900a      	str	r0, [sp, #40]
  2c68e4:	f7b8 ec70 	blx	27f1c8 <_stack+0x1ff1c8>
  2c68e8:	21c9      	movs	r1, #201
  2c68ea:	f7b8 ea22 	blx	27ed30 <_stack+0x1fed30>
  2c68ee:	1c08      	adds	r0, r1, #0
  2c68f0:	3864      	subs	r0, #100
  2c68f2:	f7b8 ea4e 	blx	27ed90 <_stack+0x1fed90>
  2c68f6:	4937      	ldr	r1, [pc, #220]	(2c69d4 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x394>)
  2c68f8:	f7b8 ec48 	blx	27f18c <_stack+0x1ff18c>
  2c68fc:	6ce9      	ldr	r1, [r5, #76]
  2c68fe:	f7b8 ec46 	blx	27f18c <_stack+0x1ff18c>
  2c6902:	6833      	ldr	r3, [r6, #0]
  2c6904:	990f      	ldr	r1, [sp, #60]
  2c6906:	1c07      	adds	r7, r0, #0
  2c6908:	1c30      	adds	r0, r6, #0
  2c690a:	585b      	ldr	r3, [r3, r1]
  2c690c:	4798      	blx	r3
  2c690e:	2800      	cmp	r0, #0
  2c6910:	d000      	beq.n	2c6914 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x2d4>
  2c6912:	e6ce      	b.n	2c66b2 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x72>
  2c6914:	9b10      	ldr	r3, [sp, #64]
  2c6916:	58f3      	ldr	r3, [r6, r3]
  2c6918:	469b      	mov	fp, r3
  2c691a:	e6cd      	b.n	2c66b8 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x78>
  2c691c:	f08a faa6 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2c6920:	f089 ffe2 	bl	3508e8 <_ZNK13CameraManager9getLookAtEv>
  2c6924:	4683      	mov	fp, r0
  2c6926:	f08a faa1 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2c692a:	f089 ff6f 	bl	35080c <_ZNK13CameraManager11getPositionEv>
  2c692e:	4659      	mov	r1, fp
  2c6930:	1c07      	adds	r7, r0, #0
  2c6932:	6848      	ldr	r0, [r1, #4]
  2c6934:	6879      	ldr	r1, [r7, #4]
  2c6936:	f7b7 efb6 	blx	27e8a4 <_stack+0x1fe8a4>
  2c693a:	465a      	mov	r2, fp
  2c693c:	68b9      	ldr	r1, [r7, #8]
  2c693e:	6060      	str	r0, [r4, #4]
  2c6940:	6890      	ldr	r0, [r2, #8]
  2c6942:	f7b7 efb0 	blx	27e8a4 <_stack+0x1fe8a4>
  2c6946:	465b      	mov	r3, fp
  2c6948:	6839      	ldr	r1, [r7, #0]
  2c694a:	60a0      	str	r0, [r4, #8]
  2c694c:	6818      	ldr	r0, [r3, #0]
  2c694e:	f7b7 efaa 	blx	27e8a4 <_stack+0x1fe8a4>
  2c6952:	6020      	str	r0, [r4, #0]
  2c6954:	f08a fa8a 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2c6958:	f089 ff58 	bl	35080c <_ZNK13CameraManager11getPositionEv>
  2c695c:	6803      	ldr	r3, [r0, #0]
  2c695e:	4657      	mov	r7, sl
  2c6960:	603b      	str	r3, [r7, #0]
  2c6962:	6843      	ldr	r3, [r0, #4]
  2c6964:	607b      	str	r3, [r7, #4]
  2c6966:	6883      	ldr	r3, [r0, #8]
  2c6968:	60bb      	str	r3, [r7, #8]
  2c696a:	6bab      	ldr	r3, [r5, #56]
  2c696c:	2b0b      	cmp	r3, #11
  2c696e:	d000      	beq.n	2c6972 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x332>
  2c6970:	e6c2      	b.n	2c66f8 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0xb8>
  2c6972:	6fe8      	ldr	r0, [r5, #124]
  2c6974:	1c31      	adds	r1, r6, #0
  2c6976:	f7fe facb 	bl	2c4f10 <_ZN6Rocket11setLauncherEP9Character>
  2c697a:	6823      	ldr	r3, [r4, #0]
  2c697c:	a934      	add	r1, sp, #208
  2c697e:	6fe8      	ldr	r0, [r5, #124]
  2c6980:	9334      	str	r3, [sp, #208]
  2c6982:	6863      	ldr	r3, [r4, #4]
  2c6984:	604b      	str	r3, [r1, #4]
  2c6986:	68a3      	ldr	r3, [r4, #8]
  2c6988:	608b      	str	r3, [r1, #8]
  2c698a:	f7fe fc53 	bl	2c5234 <_ZN6Rocket6launchEN6glitch4core8vector3dIfEE>
  2c698e:	2300      	movs	r3, #0
  2c6990:	67eb      	str	r3, [r5, #124]
  2c6992:	6d2b      	ldr	r3, [r5, #80]
  2c6994:	2101      	movs	r1, #1
  2c6996:	4489      	add	r9, r1
  2c6998:	454b      	cmp	r3, r9
  2c699a:	dd00      	ble.n	2c699e <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x35e>
  2c699c:	e73b      	b.n	2c6816 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x1d6>
  2c699e:	f7bb fd33 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c69a2:	4b0d      	ldr	r3, [pc, #52]	(2c69d8 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x398>)
  2c69a4:	58c3      	ldr	r3, [r0, r3]
  2c69a6:	6a18      	ldr	r0, [r3, #32]
  2c69a8:	6803      	ldr	r3, [r0, #0]
  2c69aa:	691b      	ldr	r3, [r3, #16]
  2c69ac:	4798      	blx	r3
  2c69ae:	1c31      	adds	r1, r6, #0
  2c69b0:	66a8      	str	r0, [r5, #104]
  2c69b2:	1c28      	adds	r0, r5, #0
  2c69b4:	f7ff fb66 	bl	2c6084 <_ZN6Weapon14playShootSoundEP9Character>
  2c69b8:	b057      	add	sp, #348
  2c69ba:	bc3c      	pop	{r2, r3, r4, r5}
  2c69bc:	4690      	mov	r8, r2
  2c69be:	4699      	mov	r9, r3
  2c69c0:	46a2      	mov	sl, r4
  2c69c2:	46ab      	mov	fp, r5
  2c69c4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c69c6:	46c0      	nop			(mov r8, r8)
  2c69c8:	003ad52a 	.word	0x003ad52a
  2c69cc:	000006cc 	.word	0x000006cc
  2c69d0:	0000064c 	.word	0x0000064c
  2c69d4:	3c23d70a 	.word	0x3c23d70a
  2c69d8:	000179bc 	.word	0x000179bc
  2c69dc:	4ad8      	ldr	r2, [pc, #864]	(2c6d40 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x700>)
  2c69de:	ab37      	add	r3, sp, #220
  2c69e0:	469b      	mov	fp, r3
  2c69e2:	58b1      	ldr	r1, [r6, r2]
  2c69e4:	4658      	mov	r0, fp
  2c69e6:	680b      	ldr	r3, [r1, #0]
  2c69e8:	6ddb      	ldr	r3, [r3, #92]
  2c69ea:	4798      	blx	r3
  2c69ec:	9837      	ldr	r0, [sp, #220]
  2c69ee:	9f07      	ldr	r7, [sp, #28]
  2c69f0:	4659      	mov	r1, fp
  2c69f2:	6038      	str	r0, [r7, #0]
  2c69f4:	684b      	ldr	r3, [r1, #4]
  2c69f6:	607b      	str	r3, [r7, #4]
  2c69f8:	688b      	ldr	r3, [r1, #8]
  2c69fa:	60bb      	str	r3, [r7, #8]
  2c69fc:	e73c      	b.n	2c6878 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x238>
  2c69fe:	2380      	movs	r3, #128
  2c6a00:	6ee9      	ldr	r1, [r5, #108]
  2c6a02:	58ea      	ldr	r2, [r5, r3]
  2c6a04:	4fce      	ldr	r7, [pc, #824]	(2c6d40 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x700>)
  2c6a06:	6591      	str	r1, [r2, #88]
  2c6a08:	59f1      	ldr	r1, [r6, r7]
  2c6a0a:	2900      	cmp	r1, #0
  2c6a0c:	d014      	beq.n	2c6a38 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x3f8>
  2c6a0e:	58ef      	ldr	r7, [r5, r3]
  2c6a10:	680b      	ldr	r3, [r1, #0]
  2c6a12:	aa31      	add	r2, sp, #196
  2c6a14:	1c10      	adds	r0, r2, #0
  2c6a16:	6ddb      	ldr	r3, [r3, #92]
  2c6a18:	4693      	mov	fp, r2
  2c6a1a:	4798      	blx	r3
  2c6a1c:	9a31      	ldr	r2, [sp, #196]
  2c6a1e:	2388      	movs	r3, #136
  2c6a20:	4659      	mov	r1, fp
  2c6a22:	50fa      	str	r2, [r7, r3]
  2c6a24:	465b      	mov	r3, fp
  2c6a26:	685a      	ldr	r2, [r3, #4]
  2c6a28:	238c      	movs	r3, #140
  2c6a2a:	50fa      	str	r2, [r7, r3]
  2c6a2c:	688a      	ldr	r2, [r1, #8]
  2c6a2e:	2390      	movs	r3, #144
  2c6a30:	50fa      	str	r2, [r7, r3]
  2c6a32:	2201      	movs	r2, #1
  2c6a34:	2362      	movs	r3, #98
  2c6a36:	54fa      	strb	r2, [r7, r3]
  2c6a38:	2280      	movs	r2, #128
  2c6a3a:	4693      	mov	fp, r2
  2c6a3c:	58a8      	ldr	r0, [r5, r2]
  2c6a3e:	1c31      	adds	r1, r6, #0
  2c6a40:	f7fd f95a 	bl	2c3cf8 <_ZN7Grenade11setLauncherEP9Character>
  2c6a44:	465b      	mov	r3, fp
  2c6a46:	58eb      	ldr	r3, [r5, r3]
  2c6a48:	af2b      	add	r7, sp, #172
  2c6a4a:	4669      	mov	r1, sp
  2c6a4c:	930b      	str	r3, [sp, #44]
  2c6a4e:	6823      	ldr	r3, [r4, #0]
  2c6a50:	31b8      	adds	r1, #184
  2c6a52:	1c08      	adds	r0, r1, #0
  2c6a54:	932b      	str	r3, [sp, #172]
  2c6a56:	6863      	ldr	r3, [r4, #4]
  2c6a58:	607b      	str	r3, [r7, #4]
  2c6a5a:	68a3      	ldr	r3, [r4, #8]
  2c6a5c:	60bb      	str	r3, [r7, #8]
  2c6a5e:	682b      	ldr	r3, [r5, #0]
  2c6a60:	910a      	str	r1, [sp, #40]
  2c6a62:	1c29      	adds	r1, r5, #0
  2c6a64:	6ddb      	ldr	r3, [r3, #92]
  2c6a66:	4798      	blx	r3
  2c6a68:	980b      	ldr	r0, [sp, #44]
  2c6a6a:	1c39      	adds	r1, r7, #0
  2c6a6c:	9a0a      	ldr	r2, [sp, #40]
  2c6a6e:	9b11      	ldr	r3, [sp, #68]
  2c6a70:	f7fd fb78 	bl	2c4164 <_ZN7Grenade6launchEN6glitch4core8vector3dIfEES3_b>
  2c6a74:	2300      	movs	r3, #0
  2c6a76:	465a      	mov	r2, fp
  2c6a78:	50ab      	str	r3, [r5, r2]
  2c6a7a:	1c30      	adds	r0, r6, #0
  2c6a7c:	f045 fcf8 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  2c6a80:	2800      	cmp	r0, #0
  2c6a82:	d100      	bne.n	2c6a86 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x446>
  2c6a84:	e6c1      	b.n	2c680a <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x1ca>
  2c6a86:	1c28      	adds	r0, r5, #0
  2c6a88:	f7fe fde8 	bl	2c565c <_ZN6Weapon4hideEv>
  2c6a8c:	88ab      	ldrh	r3, [r5, #4]
  2c6a8e:	2202      	movs	r2, #2
  2c6a90:	4393      	bics	r3, r2
  2c6a92:	80ab      	strh	r3, [r5, #4]
  2c6a94:	e6b9      	b.n	2c680a <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x1ca>
  2c6a96:	6860      	ldr	r0, [r4, #4]
  2c6a98:	49aa      	ldr	r1, [pc, #680]	(2c6d44 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x704>)
  2c6a9a:	f7b8 eb78 	blx	27f18c <_stack+0x1ff18c>
  2c6a9e:	4653      	mov	r3, sl
  2c6aa0:	6859      	ldr	r1, [r3, #4]
  2c6aa2:	f7b8 ea9c 	blx	27efdc <_stack+0x1fefdc>
  2c6aa6:	4657      	mov	r7, sl
  2c6aa8:	6060      	str	r0, [r4, #4]
  2c6aaa:	49a6      	ldr	r1, [pc, #664]	(2c6d44 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x704>)
  2c6aac:	68a0      	ldr	r0, [r4, #8]
  2c6aae:	f7b8 eb6e 	blx	27f18c <_stack+0x1ff18c>
  2c6ab2:	68b9      	ldr	r1, [r7, #8]
  2c6ab4:	f7b8 ea92 	blx	27efdc <_stack+0x1fefdc>
  2c6ab8:	49a2      	ldr	r1, [pc, #648]	(2c6d44 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x704>)
  2c6aba:	1c07      	adds	r7, r0, #0
  2c6abc:	6820      	ldr	r0, [r4, #0]
  2c6abe:	f7b8 eb66 	blx	27f18c <_stack+0x1ff18c>
  2c6ac2:	4652      	mov	r2, sl
  2c6ac4:	6811      	ldr	r1, [r2, #0]
  2c6ac6:	f7b8 ea8a 	blx	27efdc <_stack+0x1fefdc>
  2c6aca:	60a7      	str	r7, [r4, #8]
  2c6acc:	6020      	str	r0, [r4, #0]
  2c6ace:	e676      	b.n	2c67be <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x17e>
  2c6ad0:	2384      	movs	r3, #132
  2c6ad2:	6ee9      	ldr	r1, [r5, #108]
  2c6ad4:	58ea      	ldr	r2, [r5, r3]
  2c6ad6:	4f9a      	ldr	r7, [pc, #616]	(2c6d40 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x700>)
  2c6ad8:	6591      	str	r1, [r2, #88]
  2c6ada:	59f1      	ldr	r1, [r6, r7]
  2c6adc:	2900      	cmp	r1, #0
  2c6ade:	d014      	beq.n	2c6b0a <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x4ca>
  2c6ae0:	58ef      	ldr	r7, [r5, r3]
  2c6ae2:	680b      	ldr	r3, [r1, #0]
  2c6ae4:	aa28      	add	r2, sp, #160
  2c6ae6:	1c10      	adds	r0, r2, #0
  2c6ae8:	6ddb      	ldr	r3, [r3, #92]
  2c6aea:	4693      	mov	fp, r2
  2c6aec:	4798      	blx	r3
  2c6aee:	9a28      	ldr	r2, [sp, #160]
  2c6af0:	238c      	movs	r3, #140
  2c6af2:	4659      	mov	r1, fp
  2c6af4:	50fa      	str	r2, [r7, r3]
  2c6af6:	465b      	mov	r3, fp
  2c6af8:	685a      	ldr	r2, [r3, #4]
  2c6afa:	2390      	movs	r3, #144
  2c6afc:	50fa      	str	r2, [r7, r3]
  2c6afe:	688a      	ldr	r2, [r1, #8]
  2c6b00:	2394      	movs	r3, #148
  2c6b02:	50fa      	str	r2, [r7, r3]
  2c6b04:	2201      	movs	r2, #1
  2c6b06:	2366      	movs	r3, #102
  2c6b08:	54fa      	strb	r2, [r7, r3]
  2c6b0a:	2284      	movs	r2, #132
  2c6b0c:	4693      	mov	fp, r2
  2c6b0e:	58a8      	ldr	r0, [r5, r2]
  2c6b10:	1c31      	adds	r1, r6, #0
  2c6b12:	f7fd fd3d 	bl	2c4590 <_ZN7Molotov11setLauncherEP9Character>
  2c6b16:	465b      	mov	r3, fp
  2c6b18:	58eb      	ldr	r3, [r5, r3]
  2c6b1a:	af22      	add	r7, sp, #136
  2c6b1c:	4669      	mov	r1, sp
  2c6b1e:	930b      	str	r3, [sp, #44]
  2c6b20:	6823      	ldr	r3, [r4, #0]
  2c6b22:	3194      	adds	r1, #148
  2c6b24:	1c08      	adds	r0, r1, #0
  2c6b26:	9322      	str	r3, [sp, #136]
  2c6b28:	6863      	ldr	r3, [r4, #4]
  2c6b2a:	607b      	str	r3, [r7, #4]
  2c6b2c:	68a3      	ldr	r3, [r4, #8]
  2c6b2e:	60bb      	str	r3, [r7, #8]
  2c6b30:	682b      	ldr	r3, [r5, #0]
  2c6b32:	910a      	str	r1, [sp, #40]
  2c6b34:	1c29      	adds	r1, r5, #0
  2c6b36:	6ddb      	ldr	r3, [r3, #92]
  2c6b38:	4798      	blx	r3
  2c6b3a:	980b      	ldr	r0, [sp, #44]
  2c6b3c:	1c39      	adds	r1, r7, #0
  2c6b3e:	9a0a      	ldr	r2, [sp, #40]
  2c6b40:	9b11      	ldr	r3, [sp, #68]
  2c6b42:	f7fd ff3b 	bl	2c49bc <_ZN7Molotov6launchEN6glitch4core8vector3dIfEES3_b>
  2c6b46:	e795      	b.n	2c6a74 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x434>
  2c6b48:	4a7d      	ldr	r2, [pc, #500]	(2c6d40 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x700>)
  2c6b4a:	9f0f      	ldr	r7, [sp, #60]
  2c6b4c:	58b0      	ldr	r0, [r6, r2]
  2c6b4e:	6803      	ldr	r3, [r0, #0]
  2c6b50:	59db      	ldr	r3, [r3, r7]
  2c6b52:	4798      	blx	r3
  2c6b54:	2800      	cmp	r0, #0
  2c6b56:	d00e      	beq.n	2c6b76 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x536>
  2c6b58:	4b79      	ldr	r3, [pc, #484]	(2c6d40 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x700>)
  2c6b5a:	a93d      	add	r1, sp, #244
  2c6b5c:	468b      	mov	fp, r1
  2c6b5e:	58f2      	ldr	r2, [r6, r3]
  2c6b60:	23bd      	movs	r3, #189
  2c6b62:	009b      	lsls	r3, r3, #2
  2c6b64:	4658      	mov	r0, fp
  2c6b66:	58d1      	ldr	r1, [r2, r3]
  2c6b68:	f122 fd1a 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  2c6b6c:	983d      	ldr	r0, [sp, #244]
  2c6b6e:	e73e      	b.n	2c69ee <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x3ae>
  2c6b70:	2700      	movs	r7, #0
  2c6b72:	970a      	str	r7, [sp, #40]
  2c6b74:	e618      	b.n	2c67a8 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x168>
  2c6b76:	4b72      	ldr	r3, [pc, #456]	(2c6d40 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x700>)
  2c6b78:	aa3a      	add	r2, sp, #232
  2c6b7a:	4693      	mov	fp, r2
  2c6b7c:	58f2      	ldr	r2, [r6, r3]
  2c6b7e:	23ba      	movs	r3, #186
  2c6b80:	009b      	lsls	r3, r3, #2
  2c6b82:	4658      	mov	r0, fp
  2c6b84:	58d1      	ldr	r1, [r2, r3]
  2c6b86:	f122 fd0b 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  2c6b8a:	983a      	ldr	r0, [sp, #232]
  2c6b8c:	e72f      	b.n	2c69ee <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x3ae>
  2c6b8e:	682a      	ldr	r2, [r5, #0]
  2c6b90:	23d0      	movs	r3, #208
  2c6b92:	1c31      	adds	r1, r6, #0
  2c6b94:	58d3      	ldr	r3, [r2, r3]
  2c6b96:	466f      	mov	r7, sp
  2c6b98:	3770      	adds	r7, #112
  2c6b9a:	930d      	str	r3, [sp, #52]
  2c6b9c:	466b      	mov	r3, sp
  2c6b9e:	337c      	adds	r3, #124
  2c6ba0:	9309      	str	r3, [sp, #36]
  2c6ba2:	6833      	ldr	r3, [r6, #0]
  2c6ba4:	9809      	ldr	r0, [sp, #36]
  2c6ba6:	6ddb      	ldr	r3, [r3, #92]
  2c6ba8:	4798      	blx	r3
  2c6baa:	6833      	ldr	r3, [r6, #0]
  2c6bac:	970a      	str	r7, [sp, #40]
  2c6bae:	1c38      	adds	r0, r7, #0
  2c6bb0:	1c31      	adds	r1, r6, #0
  2c6bb2:	6e9b      	ldr	r3, [r3, #104]
  2c6bb4:	4798      	blx	r3
  2c6bb6:	6833      	ldr	r3, [r6, #0]
  2c6bb8:	219e      	movs	r1, #158
  2c6bba:	004a      	lsls	r2, r1, #1
  2c6bbc:	589b      	ldr	r3, [r3, r2]
  2c6bbe:	1c30      	adds	r0, r6, #0
  2c6bc0:	4693      	mov	fp, r2
  2c6bc2:	4798      	blx	r3
  2c6bc4:	f7fe fcb8 	bl	2c5538 <_ZNK6Weapon8getRangeEv>
  2c6bc8:	6833      	ldr	r3, [r6, #0]
  2c6bca:	900c      	str	r0, [sp, #48]
  2c6bcc:	465f      	mov	r7, fp
  2c6bce:	59db      	ldr	r3, [r3, r7]
  2c6bd0:	1c30      	adds	r0, r6, #0
  2c6bd2:	4798      	blx	r3
  2c6bd4:	f7fe fcac 	bl	2c5530 <_ZNK6Weapon8getAngleEv>
  2c6bd8:	6833      	ldr	r3, [r6, #0]
  2c6bda:	4659      	mov	r1, fp
  2c6bdc:	1c07      	adds	r7, r0, #0
  2c6bde:	585b      	ldr	r3, [r3, r1]
  2c6be0:	1c30      	adds	r0, r6, #0
  2c6be2:	4798      	blx	r3
  2c6be4:	f7fe fcb0 	bl	2c5548 <_ZNK6Weapon9getDamageEv>
  2c6be8:	4683      	mov	fp, r0
  2c6bea:	980c      	ldr	r0, [sp, #48]
  2c6bec:	f7b8 e8d0 	blx	27ed90 <_stack+0x1fed90>
  2c6bf0:	9000      	str	r0, [sp, #0]
  2c6bf2:	1c38      	adds	r0, r7, #0
  2c6bf4:	f7b8 e8cc 	blx	27ed90 <_stack+0x1fed90>
  2c6bf8:	465a      	mov	r2, fp
  2c6bfa:	9001      	str	r0, [sp, #4]
  2c6bfc:	9202      	str	r2, [sp, #8]
  2c6bfe:	1c28      	adds	r0, r5, #0
  2c6c00:	1c31      	adds	r1, r6, #0
  2c6c02:	9a09      	ldr	r2, [sp, #36]
  2c6c04:	9b0a      	ldr	r3, [sp, #40]
  2c6c06:	9f0d      	ldr	r7, [sp, #52]
  2c6c08:	47b8      	blx	r7
  2c6c0a:	e5fe      	b.n	2c680a <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x1ca>
  2c6c0c:	6833      	ldr	r3, [r6, #0]
  2c6c0e:	2186      	movs	r1, #134
  2c6c10:	004a      	lsls	r2, r1, #1
  2c6c12:	589b      	ldr	r3, [r3, r2]
  2c6c14:	1c30      	adds	r0, r6, #0
  2c6c16:	4690      	mov	r8, r2
  2c6c18:	4798      	blx	r3
  2c6c1a:	4b4b      	ldr	r3, [pc, #300]	(2c6d48 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x708>)
  2c6c1c:	58e3      	ldr	r3, [r4, r3]
  2c6c1e:	469b      	mov	fp, r3
  2c6c20:	2324      	movs	r3, #36
  2c6c22:	4699      	mov	r9, r3
  2c6c24:	5cc3      	ldrb	r3, [r0, r3]
  2c6c26:	4659      	mov	r1, fp
  2c6c28:	56cb      	ldrsb	r3, [r1, r3]
  2c6c2a:	2b04      	cmp	r3, #4
  2c6c2c:	d100      	bne.n	2c6c30 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x5f0>
  2c6c2e:	e51d      	b.n	2c666c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x2c>
  2c6c30:	6833      	ldr	r3, [r6, #0]
  2c6c32:	4642      	mov	r2, r8
  2c6c34:	1c30      	adds	r0, r6, #0
  2c6c36:	589b      	ldr	r3, [r3, r2]
  2c6c38:	4798      	blx	r3
  2c6c3a:	4649      	mov	r1, r9
  2c6c3c:	5c43      	ldrb	r3, [r0, r1]
  2c6c3e:	465a      	mov	r2, fp
  2c6c40:	56d3      	ldrsb	r3, [r2, r3]
  2c6c42:	2b05      	cmp	r3, #5
  2c6c44:	d100      	bne.n	2c6c48 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x608>
  2c6c46:	e511      	b.n	2c666c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x2c>
  2c6c48:	6833      	ldr	r3, [r6, #0]
  2c6c4a:	4641      	mov	r1, r8
  2c6c4c:	1c30      	adds	r0, r6, #0
  2c6c4e:	585b      	ldr	r3, [r3, r1]
  2c6c50:	4798      	blx	r3
  2c6c52:	f7db f825 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  2c6c56:	283e      	cmp	r0, #62
  2c6c58:	d027      	beq.n	2c6caa <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x66a>
  2c6c5a:	6833      	ldr	r3, [r6, #0]
  2c6c5c:	4642      	mov	r2, r8
  2c6c5e:	1c30      	adds	r0, r6, #0
  2c6c60:	589b      	ldr	r3, [r3, r2]
  2c6c62:	4798      	blx	r3
  2c6c64:	6803      	ldr	r3, [r0, #0]
  2c6c66:	ac52      	add	r4, sp, #328
  2c6c68:	1c01      	adds	r1, r0, #0
  2c6c6a:	6ddb      	ldr	r3, [r3, #92]
  2c6c6c:	1c20      	adds	r0, r4, #0
  2c6c6e:	4798      	blx	r3
  2c6c70:	9b52      	ldr	r3, [sp, #328]
  2c6c72:	4651      	mov	r1, sl
  2c6c74:	68a0      	ldr	r0, [r4, #8]
  2c6c76:	600b      	str	r3, [r1, #0]
  2c6c78:	6863      	ldr	r3, [r4, #4]
  2c6c7a:	ac4f      	add	r4, sp, #316
  2c6c7c:	604b      	str	r3, [r1, #4]
  2c6c7e:	4933      	ldr	r1, [pc, #204]	(2c6d4c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x70c>)
  2c6c80:	f7b8 e9ac 	blx	27efdc <_stack+0x1fefdc>
  2c6c84:	4652      	mov	r2, sl
  2c6c86:	6090      	str	r0, [r2, #8]
  2c6c88:	6833      	ldr	r3, [r6, #0]
  2c6c8a:	4641      	mov	r1, r8
  2c6c8c:	1c30      	adds	r0, r6, #0
  2c6c8e:	585b      	ldr	r3, [r3, r1]
  2c6c90:	4798      	blx	r3
  2c6c92:	6803      	ldr	r3, [r0, #0]
  2c6c94:	1c01      	adds	r1, r0, #0
  2c6c96:	1c20      	adds	r0, r4, #0
  2c6c98:	6e9b      	ldr	r3, [r3, #104]
  2c6c9a:	4798      	blx	r3
  2c6c9c:	9b4f      	ldr	r3, [sp, #316]
  2c6c9e:	603b      	str	r3, [r7, #0]
  2c6ca0:	6863      	ldr	r3, [r4, #4]
  2c6ca2:	607b      	str	r3, [r7, #4]
  2c6ca4:	68a3      	ldr	r3, [r4, #8]
  2c6ca6:	60bb      	str	r3, [r7, #8]
  2c6ca8:	e4e0      	b.n	2c666c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x2c>
  2c6caa:	6833      	ldr	r3, [r6, #0]
  2c6cac:	4642      	mov	r2, r8
  2c6cae:	1c30      	adds	r0, r6, #0
  2c6cb0:	589b      	ldr	r3, [r3, r2]
  2c6cb2:	4798      	blx	r3
  2c6cb4:	4926      	ldr	r1, [pc, #152]	(2c6d50 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x710>)
  2c6cb6:	6900      	ldr	r0, [r0, #16]
  2c6cb8:	1861      	adds	r1, r4, r1
  2c6cba:	f123 fd1b 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  2c6cbe:	2398      	movs	r3, #152
  2c6cc0:	005b      	lsls	r3, r3, #1
  2c6cc2:	446b      	add	r3, sp
  2c6cc4:	1c01      	adds	r1, r0, #0
  2c6cc6:	1c18      	adds	r0, r3, #0
  2c6cc8:	4699      	mov	r9, r3
  2c6cca:	f122 fc69 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  2c6cce:	9b4c      	ldr	r3, [sp, #304]
  2c6cd0:	464a      	mov	r2, r9
  2c6cd2:	4651      	mov	r1, sl
  2c6cd4:	600b      	str	r3, [r1, #0]
  2c6cd6:	6853      	ldr	r3, [r2, #4]
  2c6cd8:	1c30      	adds	r0, r6, #0
  2c6cda:	604b      	str	r3, [r1, #4]
  2c6cdc:	6893      	ldr	r3, [r2, #8]
  2c6cde:	608b      	str	r3, [r1, #8]
  2c6ce0:	6833      	ldr	r3, [r6, #0]
  2c6ce2:	4641      	mov	r1, r8
  2c6ce4:	585b      	ldr	r3, [r3, r1]
  2c6ce6:	4798      	blx	r3
  2c6ce8:	491a      	ldr	r1, [pc, #104]	(2c6d54 <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x714>)
  2c6cea:	6900      	ldr	r0, [r0, #16]
  2c6cec:	1861      	adds	r1, r4, r1
  2c6cee:	f123 fd01 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  2c6cf2:	ac49      	add	r4, sp, #292
  2c6cf4:	1c01      	adds	r1, r0, #0
  2c6cf6:	1c20      	adds	r0, r4, #0
  2c6cf8:	f122 fc52 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  2c6cfc:	4652      	mov	r2, sl
  2c6cfe:	6850      	ldr	r0, [r2, #4]
  2c6d00:	6861      	ldr	r1, [r4, #4]
  2c6d02:	f7b7 edd0 	blx	27e8a4 <_stack+0x1fe8a4>
  2c6d06:	4653      	mov	r3, sl
  2c6d08:	68a1      	ldr	r1, [r4, #8]
  2c6d0a:	4680      	mov	r8, r0
  2c6d0c:	6898      	ldr	r0, [r3, #8]
  2c6d0e:	f7b7 edca 	blx	27e8a4 <_stack+0x1fe8a4>
  2c6d12:	4651      	mov	r1, sl
  2c6d14:	4681      	mov	r9, r0
  2c6d16:	6808      	ldr	r0, [r1, #0]
  2c6d18:	9949      	ldr	r1, [sp, #292]
  2c6d1a:	f7b7 edc4 	blx	27e8a4 <_stack+0x1fe8a4>
  2c6d1e:	ac46      	add	r4, sp, #280
  2c6d20:	464b      	mov	r3, r9
  2c6d22:	4642      	mov	r2, r8
  2c6d24:	9046      	str	r0, [sp, #280]
  2c6d26:	60a3      	str	r3, [r4, #8]
  2c6d28:	6062      	str	r2, [r4, #4]
  2c6d2a:	1c20      	adds	r0, r4, #0
  2c6d2c:	f7c9 f8a4 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2c6d30:	6803      	ldr	r3, [r0, #0]
  2c6d32:	603b      	str	r3, [r7, #0]
  2c6d34:	6843      	ldr	r3, [r0, #4]
  2c6d36:	607b      	str	r3, [r7, #4]
  2c6d38:	6883      	ldr	r3, [r0, #8]
  2c6d3a:	60bb      	str	r3, [r7, #8]
  2c6d3c:	e496      	b.n	2c666c <_ZN6Weapon5shootEP9CharacterN6glitch4core8vector3dIfEES5_b+0x2c>
  2c6d3e:	46c0      	nop			(mov r8, r8)
  2c6d40:	0000064c 	.word	0x0000064c
  2c6d44:	45ea6000 	.word	0x45ea6000
  2c6d48:	000005a4 	.word	0x000005a4
  2c6d4c:	42c80000 	.word	0x42c80000
  2c6d50:	fff46a0c 	.word	0xfff46a0c
  2c6d54:	fff46a3c 	.word	0xfff46a3c
