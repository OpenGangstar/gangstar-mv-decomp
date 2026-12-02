/* _ZN7Vehicle18_handleDestructionEi
 * Vehicle::_handleDestruction(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60911
 * Address: 0x0034f7b9  Size: 0x490
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60911
 * Status: analysis listing
 */

0034f7b8 <_ZN7Vehicle18_handleDestructionEi>:
  34f7b8:	b5f0      	push	{r4, r5, r6, r7, lr}
  34f7ba:	465f      	mov	r7, fp
  34f7bc:	4656      	mov	r6, sl
  34f7be:	464d      	mov	r5, r9
  34f7c0:	4644      	mov	r4, r8
  34f7c2:	b4f0      	push	{r4, r5, r6, r7}
  34f7c4:	b09d      	sub	sp, #116
  34f7c6:	4a8f      	ldr	r2, [pc, #572]	(34fa04 <_ZN7Vehicle18_handleDestructionEi+0x24c>)
  34f7c8:	9105      	str	r1, [sp, #20]
  34f7ca:	2384      	movs	r3, #132
  34f7cc:	58c3      	ldr	r3, [r0, r3]
  34f7ce:	4692      	mov	sl, r2
  34f7d0:	44fa      	add	sl, pc
  34f7d2:	1c04      	adds	r4, r0, #0
  34f7d4:	2b00      	cmp	r3, #0
  34f7d6:	da00      	bge.n	34f7da <_ZN7Vehicle18_handleDestructionEi+0x22>
  34f7d8:	e0a1      	b.n	34f91e <_ZN7Vehicle18_handleDestructionEi+0x166>
  34f7da:	4b8b      	ldr	r3, [pc, #556]	(34fa08 <_ZN7Vehicle18_handleDestructionEi+0x250>)
  34f7dc:	4651      	mov	r1, sl
  34f7de:	aa15      	add	r2, sp, #84
  34f7e0:	58ce      	ldr	r6, [r1, r3]
  34f7e2:	ab12      	add	r3, sp, #72
  34f7e4:	2184      	movs	r1, #132
  34f7e6:	2500      	movs	r5, #0
  34f7e8:	2700      	movs	r7, #0
  34f7ea:	4691      	mov	r9, r2
  34f7ec:	469b      	mov	fp, r3
  34f7ee:	4688      	mov	r8, r1
  34f7f0:	e006      	b.n	34f800 <_ZN7Vehicle18_handleDestructionEi+0x48>
  34f7f2:	4641      	mov	r1, r8
  34f7f4:	5863      	ldr	r3, [r4, r1]
  34f7f6:	3701      	adds	r7, #1
  34f7f8:	35d0      	adds	r5, #208
  34f7fa:	42bb      	cmp	r3, r7
  34f7fc:	da00      	bge.n	34f800 <_ZN7Vehicle18_handleDestructionEi+0x48>
  34f7fe:	e08e      	b.n	34f91e <_ZN7Vehicle18_handleDestructionEi+0x166>
  34f800:	69a3      	ldr	r3, [r4, #24]
  34f802:	6b1b      	ldr	r3, [r3, #48]
  34f804:	5b5a      	ldrh	r2, [r3, r5]
  34f806:	6833      	ldr	r3, [r6, #0]
  34f808:	429a      	cmp	r2, r3
  34f80a:	d1f2      	bne.n	34f7f2 <_ZN7Vehicle18_handleDestructionEi+0x3a>
  34f80c:	6823      	ldr	r3, [r4, #0]
  34f80e:	4648      	mov	r0, r9
  34f810:	1c21      	adds	r1, r4, #0
  34f812:	6ddb      	ldr	r3, [r3, #92]
  34f814:	4798      	blx	r3
  34f816:	69a3      	ldr	r3, [r4, #24]
  34f818:	464a      	mov	r2, r9
  34f81a:	6892      	ldr	r2, [r2, #8]
  34f81c:	9303      	str	r3, [sp, #12]
  34f81e:	6823      	ldr	r3, [r4, #0]
  34f820:	9204      	str	r2, [sp, #16]
  34f822:	4658      	mov	r0, fp
  34f824:	6ddb      	ldr	r3, [r3, #92]
  34f826:	1c21      	adds	r1, r4, #0
  34f828:	4798      	blx	r3
  34f82a:	4659      	mov	r1, fp
  34f82c:	9803      	ldr	r0, [sp, #12]
  34f82e:	f756 f84b 	bl	2a58c8 <_ZN16PhysicAttributes14GetWaterHeightERKN6glitch4core8vector3dIfEE>
  34f832:	1c01      	adds	r1, r0, #0
  34f834:	9804      	ldr	r0, [sp, #16]
  34f836:	f72f e9d4 	blx	27ebe0 <_stack+0x1febe0>
  34f83a:	2800      	cmp	r0, #0
  34f83c:	d0d9      	beq.n	34f7f2 <_ZN7Vehicle18_handleDestructionEi+0x3a>
  34f83e:	4b73      	ldr	r3, [pc, #460]	(34fa0c <_ZN7Vehicle18_handleDestructionEi+0x254>)
  34f840:	4651      	mov	r1, sl
  34f842:	58cb      	ldr	r3, [r1, r3]
  34f844:	6818      	ldr	r0, [r3, #0]
  34f846:	6803      	ldr	r3, [r0, #0]
  34f848:	6c5b      	ldr	r3, [r3, #68]
  34f84a:	4798      	blx	r3
  34f84c:	4284      	cmp	r4, r0
  34f84e:	d05f      	beq.n	34f910 <_ZN7Vehicle18_handleDestructionEi+0x158>
  34f850:	239e      	movs	r3, #158
  34f852:	009b      	lsls	r3, r3, #2
  34f854:	58e0      	ldr	r0, [r4, r3]
  34f856:	ad09      	add	r5, sp, #36
  34f858:	6803      	ldr	r3, [r0, #0]
  34f85a:	6b1b      	ldr	r3, [r3, #48]
  34f85c:	4798      	blx	r3
  34f85e:	6823      	ldr	r3, [r4, #0]
  34f860:	6946      	ldr	r6, [r0, #20]
  34f862:	1c21      	adds	r1, r4, #0
  34f864:	1c28      	adds	r0, r5, #0
  34f866:	6ddb      	ldr	r3, [r3, #92]
  34f868:	4798      	blx	r3
  34f86a:	239a      	movs	r3, #154
  34f86c:	005b      	lsls	r3, r3, #1
  34f86e:	58e0      	ldr	r0, [r4, r3]
  34f870:	2100      	movs	r1, #0
  34f872:	68ad      	ldr	r5, [r5, #8]
  34f874:	f72e ee84 	blx	27e580 <_stack+0x1fe580>
  34f878:	2800      	cmp	r0, #0
  34f87a:	d049      	beq.n	34f910 <_ZN7Vehicle18_handleDestructionEi+0x158>
  34f87c:	239c      	movs	r3, #156
  34f87e:	005b      	lsls	r3, r3, #1
  34f880:	58e0      	ldr	r0, [r4, r3]
  34f882:	2100      	movs	r1, #0
  34f884:	f72e ee7c 	blx	27e580 <_stack+0x1fe580>
  34f888:	2800      	cmp	r0, #0
  34f88a:	d041      	beq.n	34f910 <_ZN7Vehicle18_handleDestructionEi+0x158>
  34f88c:	239e      	movs	r3, #158
  34f88e:	005b      	lsls	r3, r3, #1
  34f890:	58e0      	ldr	r0, [r4, r3]
  34f892:	2100      	movs	r1, #0
  34f894:	f72e ee74 	blx	27e580 <_stack+0x1fe580>
  34f898:	2800      	cmp	r0, #0
  34f89a:	d039      	beq.n	34f910 <_ZN7Vehicle18_handleDestructionEi+0x158>
  34f89c:	1c31      	adds	r1, r6, #0
  34f89e:	1c28      	adds	r0, r5, #0
  34f8a0:	f72f eb9c 	blx	27efdc <_stack+0x1fefdc>
  34f8a4:	2100      	movs	r1, #0
  34f8a6:	f72f e99c 	blx	27ebe0 <_stack+0x1febe0>
  34f8aa:	2800      	cmp	r0, #0
  34f8ac:	d030      	beq.n	34f910 <_ZN7Vehicle18_handleDestructionEi+0x158>
  34f8ae:	23e7      	movs	r3, #231
  34f8b0:	009b      	lsls	r3, r3, #2
  34f8b2:	2200      	movs	r2, #0
  34f8b4:	50e2      	str	r2, [r4, r3]
  34f8b6:	4b56      	ldr	r3, [pc, #344]	(34fa10 <_ZN7Vehicle18_handleDestructionEi+0x258>)
  34f8b8:	6822      	ldr	r2, [r4, #0]
  34f8ba:	2501      	movs	r5, #1
  34f8bc:	54e5      	strb	r5, [r4, r3]
  34f8be:	23f4      	movs	r3, #244
  34f8c0:	58d3      	ldr	r3, [r2, r3]
  34f8c2:	1c20      	adds	r0, r4, #0
  34f8c4:	4798      	blx	r3
  34f8c6:	6822      	ldr	r2, [r4, #0]
  34f8c8:	23a4      	movs	r3, #164
  34f8ca:	1c20      	adds	r0, r4, #0
  34f8cc:	58d3      	ldr	r3, [r2, r3]
  34f8ce:	4798      	blx	r3
  34f8d0:	4b50      	ldr	r3, [pc, #320]	(34fa14 <_ZN7Vehicle18_handleDestructionEi+0x25c>)
  34f8d2:	4651      	mov	r1, sl
  34f8d4:	4652      	mov	r2, sl
  34f8d6:	58cb      	ldr	r3, [r1, r3]
  34f8d8:	a906      	add	r1, sp, #24
  34f8da:	608c      	str	r4, [r1, #8]
  34f8dc:	6818      	ldr	r0, [r3, #0]
  34f8de:	2315      	movs	r3, #21
  34f8e0:	604b      	str	r3, [r1, #4]
  34f8e2:	4b4d      	ldr	r3, [pc, #308]	(34fa18 <_ZN7Vehicle18_handleDestructionEi+0x260>)
  34f8e4:	58d3      	ldr	r3, [r2, r3]
  34f8e6:	3308      	adds	r3, #8
  34f8e8:	9306      	str	r3, [sp, #24]
  34f8ea:	f021 fb87 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  34f8ee:	4b4b      	ldr	r3, [pc, #300]	(34fa1c <_ZN7Vehicle18_handleDestructionEi+0x264>)
  34f8f0:	4651      	mov	r1, sl
  34f8f2:	1c20      	adds	r0, r4, #0
  34f8f4:	58cb      	ldr	r3, [r1, r3]
  34f8f6:	3308      	adds	r3, #8
  34f8f8:	9306      	str	r3, [sp, #24]
  34f8fa:	f7fc fcbd 	bl	34c278 <_ZN7Vehicle9stopSirenEv>
  34f8fe:	4b48      	ldr	r3, [pc, #288]	(34fa20 <_ZN7Vehicle18_handleDestructionEi+0x268>)
  34f900:	4652      	mov	r2, sl
  34f902:	1c21      	adds	r1, r4, #0
  34f904:	54e5      	strb	r5, [r4, r3]
  34f906:	4b47      	ldr	r3, [pc, #284]	(34fa24 <_ZN7Vehicle18_handleDestructionEi+0x26c>)
  34f908:	58d3      	ldr	r3, [r2, r3]
  34f90a:	6818      	ldr	r0, [r3, #0]
  34f90c:	f77d fe00 	bl	2cd510 <_ZN18AchievementManager22recordDestroyedVehicleERK7Vehicle>
  34f910:	b01d      	add	sp, #116
  34f912:	bc3c      	pop	{r2, r3, r4, r5}
  34f914:	4690      	mov	r8, r2
  34f916:	4699      	mov	r9, r3
  34f918:	46a2      	mov	sl, r4
  34f91a:	46ab      	mov	fp, r5
  34f91c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34f91e:	23b2      	movs	r3, #178
  34f920:	009b      	lsls	r3, r3, #2
  34f922:	58e3      	ldr	r3, [r4, r3]
  34f924:	2b00      	cmp	r3, #0
  34f926:	d100      	bne.n	34f92a <_ZN7Vehicle18_handleDestructionEi+0x172>
  34f928:	e080      	b.n	34fa2c <_ZN7Vehicle18_handleDestructionEi+0x274>
  34f92a:	6822      	ldr	r2, [r4, #0]
  34f92c:	2388      	movs	r3, #136
  34f92e:	1c20      	adds	r0, r4, #0
  34f930:	58d3      	ldr	r3, [r2, r3]
  34f932:	4798      	blx	r3
  34f934:	2800      	cmp	r0, #0
  34f936:	d079      	beq.n	34fa2c <_ZN7Vehicle18_handleDestructionEi+0x274>
  34f938:	23e9      	movs	r3, #233
  34f93a:	009b      	lsls	r3, r3, #2
  34f93c:	58e2      	ldr	r2, [r4, r3]
  34f93e:	9905      	ldr	r1, [sp, #20]
  34f940:	188a      	adds	r2, r1, r2
  34f942:	4939      	ldr	r1, [pc, #228]	(34fa28 <_ZN7Vehicle18_handleDestructionEi+0x270>)
  34f944:	50e2      	str	r2, [r4, r3]
  34f946:	428a      	cmp	r2, r1
  34f948:	dd00      	ble.n	34f94c <_ZN7Vehicle18_handleDestructionEi+0x194>
  34f94a:	e127      	b.n	34fb9c <_ZN7Vehicle18_handleDestructionEi+0x3e4>
  34f94c:	25b2      	movs	r5, #178
  34f94e:	00ad      	lsls	r5, r5, #2
  34f950:	5960      	ldr	r0, [r4, r5]
  34f952:	2101      	movs	r1, #1
  34f954:	6803      	ldr	r3, [r0, #0]
  34f956:	6c9b      	ldr	r3, [r3, #72]
  34f958:	4798      	blx	r3
  34f95a:	5960      	ldr	r0, [r4, r5]
  34f95c:	f099 fdca 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  34f960:	6803      	ldr	r3, [r0, #0]
  34f962:	6898      	ldr	r0, [r3, #8]
  34f964:	6803      	ldr	r3, [r0, #0]
  34f966:	6c5b      	ldr	r3, [r3, #68]
  34f968:	4798      	blx	r3
  34f96a:	1e05      	subs	r5, r0, #0
  34f96c:	d015      	beq.n	34f99a <_ZN7Vehicle18_handleDestructionEi+0x1e2>
  34f96e:	692b      	ldr	r3, [r5, #16]
  34f970:	6968      	ldr	r0, [r5, #20]
  34f972:	682e      	ldr	r6, [r5, #0]
  34f974:	18c0      	adds	r0, r0, r3
  34f976:	f72f ea0c 	blx	27ed90 <_stack+0x1fed90>
  34f97a:	21fc      	movs	r1, #252
  34f97c:	0589      	lsls	r1, r1, #22
  34f97e:	f72f ec06 	blx	27f18c <_stack+0x1ff18c>
  34f982:	f72f e808 	blx	27e994 <_stack+0x1fe994>
  34f986:	68f3      	ldr	r3, [r6, #12]
  34f988:	1c01      	adds	r1, r0, #0
  34f98a:	1c28      	adds	r0, r5, #0
  34f98c:	4798      	blx	r3
  34f98e:	682b      	ldr	r3, [r5, #0]
  34f990:	21fe      	movs	r1, #254
  34f992:	1c28      	adds	r0, r5, #0
  34f994:	6c9b      	ldr	r3, [r3, #72]
  34f996:	0589      	lsls	r1, r1, #22
  34f998:	4798      	blx	r3
  34f99a:	25ad      	movs	r5, #173
  34f99c:	00ad      	lsls	r5, r5, #2
  34f99e:	5d63      	ldrb	r3, [r4, r5]
  34f9a0:	2b00      	cmp	r3, #0
  34f9a2:	d000      	beq.n	34f9a6 <_ZN7Vehicle18_handleDestructionEi+0x1ee>
  34f9a4:	e0db      	b.n	34fb5e <_ZN7Vehicle18_handleDestructionEi+0x3a6>
  34f9a6:	33ca      	adds	r3, #202
  34f9a8:	33ff      	adds	r3, #255
  34f9aa:	5ce6      	ldrb	r6, [r4, r3]
  34f9ac:	2e00      	cmp	r6, #0
  34f9ae:	d100      	bne.n	34f9b2 <_ZN7Vehicle18_handleDestructionEi+0x1fa>
  34f9b0:	e111      	b.n	34fbd6 <_ZN7Vehicle18_handleDestructionEi+0x41e>
  34f9b2:	25af      	movs	r5, #175
  34f9b4:	00ad      	lsls	r5, r5, #2
  34f9b6:	5960      	ldr	r0, [r4, r5]
  34f9b8:	6803      	ldr	r3, [r0, #0]
  34f9ba:	6c9b      	ldr	r3, [r3, #72]
  34f9bc:	2101      	movs	r1, #1
  34f9be:	4798      	blx	r3
  34f9c0:	5960      	ldr	r0, [r4, r5]
  34f9c2:	f099 fd97 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  34f9c6:	6803      	ldr	r3, [r0, #0]
  34f9c8:	6898      	ldr	r0, [r3, #8]
  34f9ca:	6803      	ldr	r3, [r0, #0]
  34f9cc:	6c5b      	ldr	r3, [r3, #68]
  34f9ce:	4798      	blx	r3
  34f9d0:	1e05      	subs	r5, r0, #0
  34f9d2:	d078      	beq.n	34fac6 <_ZN7Vehicle18_handleDestructionEi+0x30e>
  34f9d4:	692b      	ldr	r3, [r5, #16]
  34f9d6:	6968      	ldr	r0, [r5, #20]
  34f9d8:	682e      	ldr	r6, [r5, #0]
  34f9da:	18c0      	adds	r0, r0, r3
  34f9dc:	f72f e9d8 	blx	27ed90 <_stack+0x1fed90>
  34f9e0:	21fc      	movs	r1, #252
  34f9e2:	0589      	lsls	r1, r1, #22
  34f9e4:	f72f ebd2 	blx	27f18c <_stack+0x1ff18c>
  34f9e8:	f72e efd4 	blx	27e994 <_stack+0x1fe994>
  34f9ec:	68f3      	ldr	r3, [r6, #12]
  34f9ee:	1c01      	adds	r1, r0, #0
  34f9f0:	1c28      	adds	r0, r5, #0
  34f9f2:	4798      	blx	r3
  34f9f4:	682b      	ldr	r3, [r5, #0]
  34f9f6:	21fe      	movs	r1, #254
  34f9f8:	1c28      	adds	r0, r5, #0
  34f9fa:	6c9b      	ldr	r3, [r3, #72]
  34f9fc:	0589      	lsls	r1, r1, #22
  34f9fe:	4798      	blx	r3
  34fa00:	e061      	b.n	34fac6 <_ZN7Vehicle18_handleDestructionEi+0x30e>
  34fa02:	46c0      	nop			(mov r8, r8)
  34fa04:	003243b4 	.word	0x003243b4
  34fa08:	000033a4 	.word	0x000033a4
  34fa0c:	00002844 	.word	0x00002844
  34fa10:	00000385 	.word	0x00000385
  34fa14:	00000504 	.word	0x00000504
  34fa18:	000034c0 	.word	0x000034c0
  34fa1c:	0000092c 	.word	0x0000092c
  34fa20:	000001c9 	.word	0x000001c9
  34fa24:	00000950 	.word	0x00000950
  34fa28:	0000176f 	.word	0x0000176f
  34fa2c:	25af      	movs	r5, #175
  34fa2e:	00ad      	lsls	r5, r5, #2
  34fa30:	5966      	ldr	r6, [r4, r5]
  34fa32:	2e00      	cmp	r6, #0
  34fa34:	d018      	beq.n	34fa68 <_ZN7Vehicle18_handleDestructionEi+0x2b0>
  34fa36:	23e7      	movs	r3, #231
  34fa38:	009b      	lsls	r3, r3, #2
  34fa3a:	58e0      	ldr	r0, [r4, r3]
  34fa3c:	f72f e9a8 	blx	27ed90 <_stack+0x1fed90>
  34fa40:	23e6      	movs	r3, #230
  34fa42:	009b      	lsls	r3, r3, #2
  34fa44:	1c07      	adds	r7, r0, #0
  34fa46:	58e0      	ldr	r0, [r4, r3]
  34fa48:	f72f e9a2 	blx	27ed90 <_stack+0x1fed90>
  34fa4c:	1c01      	adds	r1, r0, #0
  34fa4e:	1c38      	adds	r0, r7, #0
  34fa50:	f72f eb30 	blx	27f0b4 <_stack+0x1ff0b4>
  34fa54:	1c07      	adds	r7, r0, #0
  34fa56:	f72f e942 	blx	27ecdc <_stack+0x1fecdc>
  34fa5a:	4b7a      	ldr	r3, [pc, #488]	(34fc44 <_ZN7Vehicle18_handleDestructionEi+0x48c>)
  34fa5c:	4a78      	ldr	r2, [pc, #480]	(34fc40 <_ZN7Vehicle18_handleDestructionEi+0x488>)
  34fa5e:	f72f e8d2 	blx	27ec04 <_stack+0x1fec04>
  34fa62:	2800      	cmp	r0, #0
  34fa64:	d000      	beq.n	34fa68 <_ZN7Vehicle18_handleDestructionEi+0x2b0>
  34fa66:	e08e      	b.n	34fb86 <_ZN7Vehicle18_handleDestructionEi+0x3ce>
  34fa68:	1c30      	adds	r0, r6, #0
  34fa6a:	f099 fd43 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  34fa6e:	6803      	ldr	r3, [r0, #0]
  34fa70:	6898      	ldr	r0, [r3, #8]
  34fa72:	6803      	ldr	r3, [r0, #0]
  34fa74:	6c5b      	ldr	r3, [r3, #68]
  34fa76:	4798      	blx	r3
  34fa78:	1e05      	subs	r5, r0, #0
  34fa7a:	d009      	beq.n	34fa90 <_ZN7Vehicle18_handleDestructionEi+0x2d8>
  34fa7c:	682b      	ldr	r3, [r5, #0]
  34fa7e:	6929      	ldr	r1, [r5, #16]
  34fa80:	1c28      	adds	r0, r5, #0
  34fa82:	68db      	ldr	r3, [r3, #12]
  34fa84:	4798      	blx	r3
  34fa86:	682b      	ldr	r3, [r5, #0]
  34fa88:	1c28      	adds	r0, r5, #0
  34fa8a:	2100      	movs	r1, #0
  34fa8c:	6c9b      	ldr	r3, [r3, #72]
  34fa8e:	4798      	blx	r3
  34fa90:	23b2      	movs	r3, #178
  34fa92:	009b      	lsls	r3, r3, #2
  34fa94:	58e0      	ldr	r0, [r4, r3]
  34fa96:	f099 fd2d 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  34fa9a:	6803      	ldr	r3, [r0, #0]
  34fa9c:	6898      	ldr	r0, [r3, #8]
  34fa9e:	6803      	ldr	r3, [r0, #0]
  34faa0:	6c5b      	ldr	r3, [r3, #68]
  34faa2:	4798      	blx	r3
  34faa4:	1e05      	subs	r5, r0, #0
  34faa6:	d009      	beq.n	34fabc <_ZN7Vehicle18_handleDestructionEi+0x304>
  34faa8:	682b      	ldr	r3, [r5, #0]
  34faaa:	6929      	ldr	r1, [r5, #16]
  34faac:	1c28      	adds	r0, r5, #0
  34faae:	68db      	ldr	r3, [r3, #12]
  34fab0:	4798      	blx	r3
  34fab2:	682b      	ldr	r3, [r5, #0]
  34fab4:	1c28      	adds	r0, r5, #0
  34fab6:	2100      	movs	r1, #0
  34fab8:	6c9b      	ldr	r3, [r3, #72]
  34faba:	4798      	blx	r3
  34fabc:	25ad      	movs	r5, #173
  34fabe:	00ad      	lsls	r5, r5, #2
  34fac0:	5d63      	ldrb	r3, [r4, r5]
  34fac2:	2b00      	cmp	r3, #0
  34fac4:	d177      	bne.n	34fbb6 <_ZN7Vehicle18_handleDestructionEi+0x3fe>
  34fac6:	23e4      	movs	r3, #228
  34fac8:	005b      	lsls	r3, r3, #1
  34faca:	5ce5      	ldrb	r5, [r4, r3]
  34facc:	2d00      	cmp	r5, #0
  34face:	d000      	beq.n	34fad2 <_ZN7Vehicle18_handleDestructionEi+0x31a>
  34fad0:	e71e      	b.n	34f910 <_ZN7Vehicle18_handleDestructionEi+0x158>
  34fad2:	23e7      	movs	r3, #231
  34fad4:	009b      	lsls	r3, r3, #2
  34fad6:	58e0      	ldr	r0, [r4, r3]
  34fad8:	f72f e95a 	blx	27ed90 <_stack+0x1fed90>
  34fadc:	23e6      	movs	r3, #230
  34fade:	009b      	lsls	r3, r3, #2
  34fae0:	1c06      	adds	r6, r0, #0
  34fae2:	58e0      	ldr	r0, [r4, r3]
  34fae4:	f72f e954 	blx	27ed90 <_stack+0x1fed90>
  34fae8:	1c01      	adds	r1, r0, #0
  34faea:	1c30      	adds	r0, r6, #0
  34faec:	f72f eae2 	blx	27f0b4 <_stack+0x1ff0b4>
  34faf0:	f72f e8f4 	blx	27ecdc <_stack+0x1fecdc>
  34faf4:	4b53      	ldr	r3, [pc, #332]	(34fc44 <_ZN7Vehicle18_handleDestructionEi+0x48c>)
  34faf6:	4a52      	ldr	r2, [pc, #328]	(34fc40 <_ZN7Vehicle18_handleDestructionEi+0x488>)
  34faf8:	f72f e884 	blx	27ec04 <_stack+0x1fec04>
  34fafc:	2800      	cmp	r0, #0
  34fafe:	d100      	bne.n	34fb02 <_ZN7Vehicle18_handleDestructionEi+0x34a>
  34fb00:	e706      	b.n	34f910 <_ZN7Vehicle18_handleDestructionEi+0x158>
  34fb02:	23e2      	movs	r3, #226
  34fb04:	005b      	lsls	r3, r3, #1
  34fb06:	58e1      	ldr	r1, [r4, r3]
  34fb08:	ae1b      	add	r6, sp, #108
  34fb0a:	951b      	str	r5, [sp, #108]
  34fb0c:	2900      	cmp	r1, #0
  34fb0e:	d07c      	beq.n	34fc0a <_ZN7Vehicle18_handleDestructionEi+0x452>
  34fb10:	680a      	ldr	r2, [r1, #0]
  34fb12:	ad1a      	add	r5, sp, #104
  34fb14:	2384      	movs	r3, #132
  34fb16:	58d3      	ldr	r3, [r2, r3]
  34fb18:	1c28      	adds	r0, r5, #0
  34fb1a:	2200      	movs	r2, #0
  34fb1c:	4798      	blx	r3
  34fb1e:	9b1a      	ldr	r3, [sp, #104]
  34fb20:	2200      	movs	r2, #0
  34fb22:	9318      	str	r3, [sp, #96]
  34fb24:	2b00      	cmp	r3, #0
  34fb26:	d003      	beq.n	34fb30 <_ZN7Vehicle18_handleDestructionEi+0x378>
  34fb28:	681a      	ldr	r2, [r3, #0]
  34fb2a:	3201      	adds	r2, #1
  34fb2c:	601a      	str	r2, [r3, #0]
  34fb2e:	9a18      	ldr	r2, [sp, #96]
  34fb30:	9b1b      	ldr	r3, [sp, #108]
  34fb32:	a818      	add	r0, sp, #96
  34fb34:	921b      	str	r2, [sp, #108]
  34fb36:	9318      	str	r3, [sp, #96]
  34fb38:	f734 f844 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  34fb3c:	1c28      	adds	r0, r5, #0
  34fb3e:	f734 f841 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  34fb42:	22e0      	movs	r2, #224
  34fb44:	0052      	lsls	r2, r2, #1
  34fb46:	18a1      	adds	r1, r4, r2
  34fb48:	1c30      	adds	r0, r6, #0
  34fb4a:	f740 ff75 	bl	290a38 <_ZN9GS3DStuff21ChangeMaterialTextureERN5boost13intrusive_ptrIN6glitch5video9CMaterialEEERNS1_INS3_8ITextureEEE>
  34fb4e:	23e4      	movs	r3, #228
  34fb50:	005b      	lsls	r3, r3, #1
  34fb52:	2201      	movs	r2, #1
  34fb54:	54e2      	strb	r2, [r4, r3]
  34fb56:	1c30      	adds	r0, r6, #0
  34fb58:	f734 f834 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  34fb5c:	e6d8      	b.n	34f910 <_ZN7Vehicle18_handleDestructionEi+0x158>
  34fb5e:	f735 fa1d 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34fb62:	23ac      	movs	r3, #172
  34fb64:	009b      	lsls	r3, r3, #2
  34fb66:	58e7      	ldr	r7, [r4, r3]
  34fb68:	6823      	ldr	r3, [r4, #0]
  34fb6a:	ad0c      	add	r5, sp, #48
  34fb6c:	1c06      	adds	r6, r0, #0
  34fb6e:	1c21      	adds	r1, r4, #0
  34fb70:	1c28      	adds	r0, r5, #0
  34fb72:	6ddb      	ldr	r3, [r3, #92]
  34fb74:	4798      	blx	r3
  34fb76:	2190      	movs	r1, #144
  34fb78:	1c30      	adds	r0, r6, #0
  34fb7a:	0049      	lsls	r1, r1, #1
  34fb7c:	1c3a      	adds	r2, r7, #0
  34fb7e:	1c2b      	adds	r3, r5, #0
  34fb80:	f01e fcd0 	bl	36e524 <_ZN12SoundManager12setSourcePosEiiRKN6glitch4core8vector3dIfEE>
  34fb84:	e715      	b.n	34f9b2 <_ZN7Vehicle18_handleDestructionEi+0x1fa>
  34fb86:	1c38      	adds	r0, r7, #0
  34fb88:	2100      	movs	r1, #0
  34fb8a:	f72e ee56 	blx	27e838 <_stack+0x1fe838>
  34fb8e:	2800      	cmp	r0, #0
  34fb90:	d100      	bne.n	34fb94 <_ZN7Vehicle18_handleDestructionEi+0x3dc>
  34fb92:	e769      	b.n	34fa68 <_ZN7Vehicle18_handleDestructionEi+0x2b0>
  34fb94:	6833      	ldr	r3, [r6, #0]
  34fb96:	1c30      	adds	r0, r6, #0
  34fb98:	6c9b      	ldr	r3, [r3, #72]
  34fb9a:	e70f      	b.n	34f9bc <_ZN7Vehicle18_handleDestructionEi+0x204>
  34fb9c:	2200      	movs	r2, #0
  34fb9e:	50e2      	str	r2, [r4, r3]
  34fba0:	f7d3 fd30 	bl	323604 <_ZN4Lock11getInstanceEv>
  34fba4:	6843      	ldr	r3, [r0, #4]
  34fba6:	429c      	cmp	r4, r3
  34fba8:	d041      	beq.n	34fc2e <_ZN7Vehicle18_handleDestructionEi+0x476>
  34fbaa:	1c20      	adds	r0, r4, #0
  34fbac:	2101      	movs	r1, #1
  34fbae:	2201      	movs	r2, #1
  34fbb0:	f7ff fc36 	bl	34f420 <_ZN7Vehicle7explodeEbb>
  34fbb4:	e6ca      	b.n	34f94c <_ZN7Vehicle18_handleDestructionEi+0x194>
  34fbb6:	26ac      	movs	r6, #172
  34fbb8:	f735 f9f0 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34fbbc:	00b6      	lsls	r6, r6, #2
  34fbbe:	2190      	movs	r1, #144
  34fbc0:	2300      	movs	r3, #0
  34fbc2:	59a2      	ldr	r2, [r4, r6]
  34fbc4:	0049      	lsls	r1, r1, #1
  34fbc6:	f01f fd43 	bl	36f650 <_ZN12SoundManager4stopEiif>
  34fbca:	2301      	movs	r3, #1
  34fbcc:	425b      	negs	r3, r3
  34fbce:	51a3      	str	r3, [r4, r6]
  34fbd0:	2300      	movs	r3, #0
  34fbd2:	5563      	strb	r3, [r4, r5]
  34fbd4:	e777      	b.n	34fac6 <_ZN7Vehicle18_handleDestructionEi+0x30e>
  34fbd6:	f735 f9e1 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34fbda:	6823      	ldr	r3, [r4, #0]
  34fbdc:	af0f      	add	r7, sp, #60
  34fbde:	4680      	mov	r8, r0
  34fbe0:	6ddb      	ldr	r3, [r3, #92]
  34fbe2:	1c38      	adds	r0, r7, #0
  34fbe4:	1c21      	adds	r1, r4, #0
  34fbe6:	4798      	blx	r3
  34fbe8:	2190      	movs	r1, #144
  34fbea:	2301      	movs	r3, #1
  34fbec:	4640      	mov	r0, r8
  34fbee:	0049      	lsls	r1, r1, #1
  34fbf0:	1c3a      	adds	r2, r7, #0
  34fbf2:	9600      	str	r6, [sp, #0]
  34fbf4:	f7f9 fc2e 	bl	349454 <_ZN12SoundManager6play3DEiRKN6glitch4core8vector3dIfEEbbi.clone.1>
  34fbf8:	23ac      	movs	r3, #172
  34fbfa:	009b      	lsls	r3, r3, #2
  34fbfc:	50e0      	str	r0, [r4, r3]
  34fbfe:	3001      	adds	r0, #1
  34fc00:	d100      	bne.n	34fc04 <_ZN7Vehicle18_handleDestructionEi+0x44c>
  34fc02:	e6d6      	b.n	34f9b2 <_ZN7Vehicle18_handleDestructionEi+0x1fa>
  34fc04:	2301      	movs	r3, #1
  34fc06:	5563      	strb	r3, [r4, r5]
  34fc08:	e6d3      	b.n	34f9b2 <_ZN7Vehicle18_handleDestructionEi+0x1fa>
  34fc0a:	239e      	movs	r3, #158
  34fc0c:	009b      	lsls	r3, r3, #2
  34fc0e:	58e1      	ldr	r1, [r4, r3]
  34fc10:	ad19      	add	r5, sp, #100
  34fc12:	2384      	movs	r3, #132
  34fc14:	680a      	ldr	r2, [r1, #0]
  34fc16:	1c28      	adds	r0, r5, #0
  34fc18:	58d3      	ldr	r3, [r2, r3]
  34fc1a:	2200      	movs	r2, #0
  34fc1c:	4798      	blx	r3
  34fc1e:	1c30      	adds	r0, r6, #0
  34fc20:	1c29      	adds	r1, r5, #0
  34fc22:	f7f6 ffc3 	bl	346bac <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEEaSERKS4_>
  34fc26:	1c28      	adds	r0, r5, #0
  34fc28:	f733 ffcc 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  34fc2c:	e789      	b.n	34fb42 <_ZN7Vehicle18_handleDestructionEi+0x38a>
  34fc2e:	f7d3 fce9 	bl	323604 <_ZN4Lock11getInstanceEv>
  34fc32:	2100      	movs	r1, #0
  34fc34:	f7d3 fa82 	bl	32313c <_ZN4Lock9setTargetEP11LevelObject>
  34fc38:	e7b7      	b.n	34fbaa <_ZN7Vehicle18_handleDestructionEi+0x3f2>
  34fc3a:	46c0      	nop			(mov r8, r8)
  34fc3c:	46c0      	nop			(mov r8, r8)
  34fc3e:	46c0      	nop			(mov r8, r8)
  34fc40:	33333333 	.word	0x33333333
  34fc44:	3fd33333 	.word	0x3fd33333
