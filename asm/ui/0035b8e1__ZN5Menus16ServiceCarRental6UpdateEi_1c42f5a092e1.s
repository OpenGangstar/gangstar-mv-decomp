/* _ZN5Menus16ServiceCarRental6UpdateEi
 * Menus::ServiceCarRental::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57792
 * Address: 0x0035b8e1  Size: 0x16c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57792
 * Status: analysis listing
 */

0035b8e0 <_ZN5Menus16ServiceCarRental6UpdateEi>:
  35b8e0:	b5f0      	push	{r4, r5, r6, r7, lr}
  35b8e2:	4657      	mov	r7, sl
  35b8e4:	464e      	mov	r6, r9
  35b8e6:	4645      	mov	r5, r8
  35b8e8:	b4e0      	push	{r5, r6, r7}
  35b8ea:	1c05      	adds	r5, r0, #0
  35b8ec:	b086      	sub	sp, #24
  35b8ee:	4c4f      	ldr	r4, [pc, #316]	(35ba2c <_ZN5Menus16ServiceCarRental6UpdateEi+0x14c>)
  35b8f0:	f7ff ffaa 	bl	35b848 <_ZN9MenuState6UpdateEi>
  35b8f4:	6f6b      	ldr	r3, [r5, #116]
  35b8f6:	447c      	add	r4, pc
  35b8f8:	2b00      	cmp	r3, #0
  35b8fa:	db15      	blt.n	35b928 <_ZN5Menus16ServiceCarRental6UpdateEi+0x48>
  35b8fc:	f7fa faee 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35b900:	494b      	ldr	r1, [pc, #300]	(35ba30 <_ZN5Menus16ServiceCarRental6UpdateEi+0x150>)
  35b902:	4680      	mov	r8, r0
  35b904:	1861      	adds	r1, r4, r1
  35b906:	f7f9 fd0d 	bl	355324 <_ZNK11MenuManager8getStateEPKc>
  35b90a:	f7fd f91d 	bl	358b48 <_ZNK5Menus7Confirm9ConfirmedEv>
  35b90e:	1e06      	subs	r6, r0, #0
  35b910:	d110      	bne.n	35b934 <_ZN5Menus16ServiceCarRental6UpdateEi+0x54>
  35b912:	f729 fb43 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35b916:	215d      	movs	r1, #93
  35b918:	2200      	movs	r2, #0
  35b91a:	2300      	movs	r3, #0
  35b91c:	9600      	str	r6, [sp, #0]
  35b91e:	f013 f805 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  35b922:	2301      	movs	r3, #1
  35b924:	425b      	negs	r3, r3
  35b926:	676b      	str	r3, [r5, #116]
  35b928:	b006      	add	sp, #24
  35b92a:	bc1c      	pop	{r2, r3, r4}
  35b92c:	4690      	mov	r8, r2
  35b92e:	4699      	mov	r9, r3
  35b930:	46a2      	mov	sl, r4
  35b932:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35b934:	4a3f      	ldr	r2, [pc, #252]	(35ba34 <_ZN5Menus16ServiceCarRental6UpdateEi+0x154>)
  35b936:	4e40      	ldr	r6, [pc, #256]	(35ba38 <_ZN5Menus16ServiceCarRental6UpdateEi+0x158>)
  35b938:	58a3      	ldr	r3, [r4, r2]
  35b93a:	4692      	mov	sl, r2
  35b93c:	6f6a      	ldr	r2, [r5, #116]
  35b93e:	681f      	ldr	r7, [r3, #0]
  35b940:	59a3      	ldr	r3, [r4, r6]
  35b942:	0092      	lsls	r2, r2, #2
  35b944:	681b      	ldr	r3, [r3, #0]
  35b946:	58d3      	ldr	r3, [r2, r3]
  35b948:	6898      	ldr	r0, [r3, #8]
  35b94a:	f723 ea22 	blx	27ed90 <_stack+0x1fed90>
  35b94e:	6f29      	ldr	r1, [r5, #112]
  35b950:	f723 ec1c 	blx	27f18c <_stack+0x1ff18c>
  35b954:	f723 e81e 	blx	27e994 <_stack+0x1fe994>
  35b958:	4681      	mov	r9, r0
  35b95a:	1c38      	adds	r0, r7, #0
  35b95c:	f7cb fe8c 	bl	327678 <_ZNK6Player15isRichAsCroesusEv>
  35b960:	2800      	cmp	r0, #0
  35b962:	d103      	bne.n	35b96c <_ZN5Menus16ServiceCarRental6UpdateEi+0x8c>
  35b964:	4b35      	ldr	r3, [pc, #212]	(35ba3c <_ZN5Menus16ServiceCarRental6UpdateEi+0x15c>)
  35b966:	58fb      	ldr	r3, [r7, r3]
  35b968:	4599      	cmp	r9, r3
  35b96a:	dcda      	bgt.n	35b922 <_ZN5Menus16ServiceCarRental6UpdateEi+0x42>
  35b96c:	4b34      	ldr	r3, [pc, #208]	(35ba40 <_ZN5Menus16ServiceCarRental6UpdateEi+0x160>)
  35b96e:	6f6a      	ldr	r2, [r5, #116]
  35b970:	58e3      	ldr	r3, [r4, r3]
  35b972:	0092      	lsls	r2, r2, #2
  35b974:	6818      	ldr	r0, [r3, #0]
  35b976:	59a3      	ldr	r3, [r4, r6]
  35b978:	681b      	ldr	r3, [r3, #0]
  35b97a:	58d3      	ldr	r3, [r2, r3]
  35b97c:	68d9      	ldr	r1, [r3, #12]
  35b97e:	f743 fa17 	bl	29edb0 <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi>
  35b982:	1c06      	adds	r6, r0, #0
  35b984:	1c31      	adds	r1, r6, #0
  35b986:	1c38      	adds	r0, r7, #0
  35b988:	f7ce fe32 	bl	32a5f0 <_ZN6Player18setLastUsedVehicleEP7Vehicle>
  35b98c:	1c30      	adds	r0, r6, #0
  35b98e:	2101      	movs	r1, #1
  35b990:	f746 f99e 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  35b994:	6832      	ldr	r2, [r6, #0]
  35b996:	23a8      	movs	r3, #168
  35b998:	1c30      	adds	r0, r6, #0
  35b99a:	58d3      	ldr	r3, [r2, r3]
  35b99c:	4798      	blx	r3
  35b99e:	2200      	movs	r2, #0
  35b9a0:	69b0      	ldr	r0, [r6, #24]
  35b9a2:	2300      	movs	r3, #0
  35b9a4:	69f9      	ldr	r1, [r7, #28]
  35b9a6:	f751 fd8b 	bl	2ad4c0 <_ZN16PhysicAttributes13SetPhysicInfoERKS_ii>
  35b9aa:	2101      	movs	r1, #1
  35b9ac:	1c30      	adds	r0, r6, #0
  35b9ae:	f7eb faef 	bl	346f90 <_ZN7Vehicle4rentEb>
  35b9b2:	6833      	ldr	r3, [r6, #0]
  35b9b4:	1c30      	adds	r0, r6, #0
  35b9b6:	6c5b      	ldr	r3, [r3, #68]
  35b9b8:	4798      	blx	r3
  35b9ba:	6832      	ldr	r2, [r6, #0]
  35b9bc:	23a4      	movs	r3, #164
  35b9be:	1c30      	adds	r0, r6, #0
  35b9c0:	58d3      	ldr	r3, [r2, r3]
  35b9c2:	4798      	blx	r3
  35b9c4:	4652      	mov	r2, sl
  35b9c6:	58a3      	ldr	r3, [r4, r2]
  35b9c8:	aa03      	add	r2, sp, #12
  35b9ca:	4692      	mov	sl, r2
  35b9cc:	681b      	ldr	r3, [r3, #0]
  35b9ce:	1c10      	adds	r0, r2, #0
  35b9d0:	1d1e      	adds	r6, r3, #4
  35b9d2:	685b      	ldr	r3, [r3, #4]
  35b9d4:	1c31      	adds	r1, r6, #0
  35b9d6:	6ddb      	ldr	r3, [r3, #92]
  35b9d8:	4798      	blx	r3
  35b9da:	2201      	movs	r2, #1
  35b9dc:	1c30      	adds	r0, r6, #0
  35b9de:	4651      	mov	r1, sl
  35b9e0:	f7b4 fed0 	bl	310784 <_ZN9Character11parkVehicleERKN6glitch4core8vector3dIfEEb>
  35b9e4:	1c38      	adds	r0, r7, #0
  35b9e6:	4649      	mov	r1, r9
  35b9e8:	f7cc fca4 	bl	328334 <_ZN6Player7subCashEi>
  35b9ec:	4b15      	ldr	r3, [pc, #84]	(35ba44 <_ZN5Menus16ServiceCarRental6UpdateEi+0x164>)
  35b9ee:	58e3      	ldr	r3, [r4, r3]
  35b9f0:	681a      	ldr	r2, [r3, #0]
  35b9f2:	23b8      	movs	r3, #184
  35b9f4:	58d0      	ldr	r0, [r2, r3]
  35b9f6:	6803      	ldr	r3, [r0, #0]
  35b9f8:	68db      	ldr	r3, [r3, #12]
  35b9fa:	4798      	blx	r3
  35b9fc:	23f6      	movs	r3, #246
  35b9fe:	005b      	lsls	r3, r3, #1
  35ba00:	4642      	mov	r2, r8
  35ba02:	58d3      	ldr	r3, [r2, r3]
  35ba04:	2000      	movs	r0, #0
  35ba06:	2b10      	cmp	r3, #16
  35ba08:	dc0b      	bgt.n	35ba22 <_ZN5Menus16ServiceCarRental6UpdateEi+0x142>
  35ba0a:	6803      	ldr	r3, [r0, #0]
  35ba0c:	699b      	ldr	r3, [r3, #24]
  35ba0e:	4798      	blx	r3
  35ba10:	f729 fac4 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35ba14:	2300      	movs	r3, #0
  35ba16:	490c      	ldr	r1, [pc, #48]	(35ba48 <_ZN5Menus16ServiceCarRental6UpdateEi+0x168>)
  35ba18:	2200      	movs	r2, #0
  35ba1a:	9300      	str	r3, [sp, #0]
  35ba1c:	f012 ff86 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  35ba20:	e77f      	b.n	35b922 <_ZN5Menus16ServiceCarRental6UpdateEi+0x42>
  35ba22:	23f4      	movs	r3, #244
  35ba24:	005b      	lsls	r3, r3, #1
  35ba26:	58d3      	ldr	r3, [r2, r3]
  35ba28:	6c18      	ldr	r0, [r3, #64]
  35ba2a:	e7ee      	b.n	35ba0a <_ZN5Menus16ServiceCarRental6UpdateEi+0x12a>
  35ba2c:	0031828e 	.word	0x0031828e
  35ba30:	fff453bc 	.word	0xfff453bc
  35ba34:	00002844 	.word	0x00002844
  35ba38:	000032a0 	.word	0x000032a0
  35ba3c:	0000074c 	.word	0x0000074c
  35ba40:	000021ac 	.word	0x000021ac
  35ba44:	000034a4 	.word	0x000034a4
  35ba48:	00000105 	.word	0x00000105
