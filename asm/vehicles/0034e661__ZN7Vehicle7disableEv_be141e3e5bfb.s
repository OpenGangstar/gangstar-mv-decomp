/* _ZN7Vehicle7disableEv
 * Vehicle::disable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70757
 * Address: 0x0034e661  Size: 0x168
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70757
 * Status: analysis listing
 */

0034e660 <_ZN7Vehicle7disableEv>:
  34e660:	b5f0      	push	{r4, r5, r6, r7, lr}
  34e662:	4657      	mov	r7, sl
  34e664:	4646      	mov	r6, r8
  34e666:	b4c0      	push	{r6, r7}
  34e668:	4d52      	ldr	r5, [pc, #328]	(34e7b4 <_ZN7Vehicle7disableEv+0x154>)
  34e66a:	b085      	sub	sp, #20
  34e66c:	1c04      	adds	r4, r0, #0
  34e66e:	447d      	add	r5, pc
  34e670:	f751 f856 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  34e674:	2800      	cmp	r0, #0
  34e676:	d041      	beq.n	34e6fc <_ZN7Vehicle7disableEv+0x9c>
  34e678:	23c0      	movs	r3, #192
  34e67a:	005b      	lsls	r3, r3, #1
  34e67c:	58e3      	ldr	r3, [r4, r3]
  34e67e:	019a      	lsls	r2, r3, #6
  34e680:	d447      	bmi.n	34e712 <_ZN7Vehicle7disableEv+0xb2>
  34e682:	4b4d      	ldr	r3, [pc, #308]	(34e7b8 <_ZN7Vehicle7disableEv+0x158>)
  34e684:	58eb      	ldr	r3, [r5, r3]
  34e686:	681e      	ldr	r6, [r3, #0]
  34e688:	6833      	ldr	r3, [r6, #0]
  34e68a:	1c30      	adds	r0, r6, #0
  34e68c:	1d37      	adds	r7, r6, #4
  34e68e:	6c5b      	ldr	r3, [r3, #68]
  34e690:	4798      	blx	r3
  34e692:	4284      	cmp	r4, r0
  34e694:	d042      	beq.n	34e71c <_ZN7Vehicle7disableEv+0xbc>
  34e696:	6873      	ldr	r3, [r6, #4]
  34e698:	1c38      	adds	r0, r7, #0
  34e69a:	6b1b      	ldr	r3, [r3, #48]
  34e69c:	4798      	blx	r3
  34e69e:	4284      	cmp	r4, r0
  34e6a0:	d100      	bne.n	34e6a4 <_ZN7Vehicle7disableEv+0x44>
  34e6a2:	e080      	b.n	34e7a6 <_ZN7Vehicle7disableEv+0x146>
  34e6a4:	1c20      	adds	r0, r4, #0
  34e6a6:	f7f8 fe8d 	bl	3473c4 <_ZN7Vehicle25notifyCharactersOfDespawnEv>
  34e6aa:	1c20      	adds	r0, r4, #0
  34e6ac:	f7fd fde4 	bl	34c278 <_ZN7Vehicle9stopSirenEv>
  34e6b0:	1c20      	adds	r0, r4, #0
  34e6b2:	2101      	movs	r1, #1
  34e6b4:	f7fd fccc 	bl	34c050 <_ZN7Vehicle14_cleanupSoundsEb>
  34e6b8:	2100      	movs	r1, #0
  34e6ba:	1c20      	adds	r0, r4, #0
  34e6bc:	f7ff fe50 	bl	34e360 <_ZN7Vehicle6repairEb>
  34e6c0:	6822      	ldr	r2, [r4, #0]
  34e6c2:	23a4      	movs	r3, #164
  34e6c4:	1c20      	adds	r0, r4, #0
  34e6c6:	58d3      	ldr	r3, [r2, r3]
  34e6c8:	4798      	blx	r3
  34e6ca:	6822      	ldr	r2, [r4, #0]
  34e6cc:	23b4      	movs	r3, #180
  34e6ce:	1c20      	adds	r0, r4, #0
  34e6d0:	58d3      	ldr	r3, [r2, r3]
  34e6d2:	4798      	blx	r3
  34e6d4:	23a0      	movs	r3, #160
  34e6d6:	009b      	lsls	r3, r3, #2
  34e6d8:	58e6      	ldr	r6, [r4, r3]
  34e6da:	2e00      	cmp	r6, #0
  34e6dc:	d009      	beq.n	34e6f2 <_ZN7Vehicle7disableEv+0x92>
  34e6de:	42b7      	cmp	r7, r6
  34e6e0:	d007      	beq.n	34e6f2 <_ZN7Vehicle7disableEv+0x92>
  34e6e2:	69f3      	ldr	r3, [r6, #28]
  34e6e4:	2b00      	cmp	r3, #0
  34e6e6:	d048      	beq.n	34e77a <_ZN7Vehicle7disableEv+0x11a>
  34e6e8:	1c30      	adds	r0, r6, #0
  34e6ea:	f7bd fec1 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  34e6ee:	2800      	cmp	r0, #0
  34e6f0:	d109      	bne.n	34e706 <_ZN7Vehicle7disableEv+0xa6>
  34e6f2:	2300      	movs	r3, #0
  34e6f4:	6763      	str	r3, [r4, #116]
  34e6f6:	1c20      	adds	r0, r4, #0
  34e6f8:	f753 fa2a 	bl	2a1b50 <_ZN11LevelObject7disableEv>
  34e6fc:	b005      	add	sp, #20
  34e6fe:	bc0c      	pop	{r2, r3}
  34e700:	4690      	mov	r8, r2
  34e702:	469a      	mov	sl, r3
  34e704:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34e706:	1f30      	subs	r0, r6, #4
  34e708:	6803      	ldr	r3, [r0, #0]
  34e70a:	2101      	movs	r1, #1
  34e70c:	6e1b      	ldr	r3, [r3, #96]
  34e70e:	4798      	blx	r3
  34e710:	e7ef      	b.n	34e6f2 <_ZN7Vehicle7disableEv+0x92>
  34e712:	1c20      	adds	r0, r4, #0
  34e714:	2100      	movs	r1, #0
  34e716:	f7f8 fc5b 	bl	346fd0 <_ZN7Vehicle10tagForKillEb>
  34e71a:	e7b2      	b.n	34e682 <_ZN7Vehicle7disableEv+0x22>
  34e71c:	4b27      	ldr	r3, [pc, #156]	(34e7bc <_ZN7Vehicle7disableEv+0x15c>)
  34e71e:	469a      	mov	sl, r3
  34e720:	58eb      	ldr	r3, [r5, r3]
  34e722:	681a      	ldr	r2, [r3, #0]
  34e724:	239c      	movs	r3, #156
  34e726:	58d3      	ldr	r3, [r2, r3]
  34e728:	2b00      	cmp	r3, #0
  34e72a:	d000      	beq.n	34e72e <_ZN7Vehicle7disableEv+0xce>
  34e72c:	665f      	str	r7, [r3, #100]
  34e72e:	1c38      	adds	r0, r7, #0
  34e730:	f740 f80e 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  34e734:	4680      	mov	r8, r0
  34e736:	2800      	cmp	r0, #0
  34e738:	d026      	beq.n	34e788 <_ZN7Vehicle7disableEv+0x128>
  34e73a:	6833      	ldr	r3, [r6, #0]
  34e73c:	1c30      	adds	r0, r6, #0
  34e73e:	2100      	movs	r1, #0
  34e740:	6e1b      	ldr	r3, [r3, #96]
  34e742:	4798      	blx	r3
  34e744:	2106      	movs	r1, #6
  34e746:	6872      	ldr	r2, [r6, #4]
  34e748:	9100      	str	r1, [sp, #0]
  34e74a:	217d      	movs	r1, #125
  34e74c:	9101      	str	r1, [sp, #4]
  34e74e:	23c4      	movs	r3, #196
  34e750:	2100      	movs	r1, #0
  34e752:	9102      	str	r1, [sp, #8]
  34e754:	005b      	lsls	r3, r3, #1
  34e756:	58d3      	ldr	r3, [r2, r3]
  34e758:	22fe      	movs	r2, #254
  34e75a:	0592      	lsls	r2, r2, #22
  34e75c:	469c      	mov	ip, r3
  34e75e:	1c38      	adds	r0, r7, #0
  34e760:	2300      	movs	r3, #0
  34e762:	2153      	movs	r1, #83
  34e764:	47e0      	blx	ip
  34e766:	4652      	mov	r2, sl
  34e768:	58ab      	ldr	r3, [r5, r2]
  34e76a:	681a      	ldr	r2, [r3, #0]
  34e76c:	239c      	movs	r3, #156
  34e76e:	58d3      	ldr	r3, [r2, r3]
  34e770:	2b00      	cmp	r3, #0
  34e772:	d100      	bne.n	34e776 <_ZN7Vehicle7disableEv+0x116>
  34e774:	e78f      	b.n	34e696 <_ZN7Vehicle7disableEv+0x36>
  34e776:	665f      	str	r7, [r3, #100]
  34e778:	e78d      	b.n	34e696 <_ZN7Vehicle7disableEv+0x36>
  34e77a:	4b11      	ldr	r3, [pc, #68]	(34e7c0 <_ZN7Vehicle7disableEv+0x160>)
  34e77c:	1c31      	adds	r1, r6, #0
  34e77e:	58eb      	ldr	r3, [r5, r3]
  34e780:	6818      	ldr	r0, [r3, #0]
  34e782:	f74f f8fb 	bl	29d97c <_ZN17GameObjectManager7despawnEP11LevelObject>
  34e786:	e7b4      	b.n	34e6f2 <_ZN7Vehicle7disableEv+0x92>
  34e788:	23b1      	movs	r3, #177
  34e78a:	00db      	lsls	r3, r3, #3
  34e78c:	58f3      	ldr	r3, [r6, r3]
  34e78e:	03da      	lsls	r2, r3, #15
  34e790:	d4d3      	bmi.n	34e73a <_ZN7Vehicle7disableEv+0xda>
  34e792:	f002 fb6b 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  34e796:	4643      	mov	r3, r8
  34e798:	9300      	str	r3, [sp, #0]
  34e79a:	2100      	movs	r1, #0
  34e79c:	1c3a      	adds	r2, r7, #0
  34e79e:	4b09      	ldr	r3, [pc, #36]	(34e7c4 <_ZN7Vehicle7disableEv+0x164>)
  34e7a0:	f002 f902 	bl	3509a8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  34e7a4:	e777      	b.n	34e696 <_ZN7Vehicle7disableEv+0x36>
  34e7a6:	6873      	ldr	r3, [r6, #4]
  34e7a8:	1c38      	adds	r0, r7, #0
  34e7aa:	2100      	movs	r1, #0
  34e7ac:	6adb      	ldr	r3, [r3, #44]
  34e7ae:	4798      	blx	r3
  34e7b0:	e778      	b.n	34e6a4 <_ZN7Vehicle7disableEv+0x44>
  34e7b2:	46c0      	nop			(mov r8, r8)
  34e7b4:	00325516 	.word	0x00325516
  34e7b8:	00002844 	.word	0x00002844
  34e7bc:	000034a4 	.word	0x000034a4
  34e7c0:	000021ac 	.word	0x000021ac
  34e7c4:	3e99999a 	.word	0x3e99999a
