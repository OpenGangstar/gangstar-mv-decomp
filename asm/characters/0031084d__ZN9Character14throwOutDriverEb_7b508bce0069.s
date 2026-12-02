/* _ZN9Character14throwOutDriverEb
 * Character::throwOutDriver(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70039
 * Address: 0x0031084d  Size: 0x1b4
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70039
 * Status: analysis listing
 */

0031084c <_ZN9Character14throwOutDriverEb>:
  31084c:	b5f0      	push	{r4, r5, r6, r7, lr}
  31084e:	4647      	mov	r7, r8
  310850:	b480      	push	{r7}
  310852:	25ab      	movs	r5, #171
  310854:	00ed      	lsls	r5, r5, #3
  310856:	1c04      	adds	r4, r0, #0
  310858:	5940      	ldr	r0, [r0, r5]
  31085a:	b084      	sub	sp, #16
  31085c:	4688      	mov	r8, r1
  31085e:	2800      	cmp	r0, #0
  310860:	d100      	bne.n	310864 <_ZN9Character14throwOutDriverEb+0x18>
  310862:	e088      	b.n	310976 <_ZN9Character14throwOutDriverEb+0x12a>
  310864:	26a0      	movs	r6, #160
  310866:	00b6      	lsls	r6, r6, #2
  310868:	5983      	ldr	r3, [r0, r6]
  31086a:	2b00      	cmp	r3, #0
  31086c:	d100      	bne.n	310870 <_ZN9Character14throwOutDriverEb+0x24>
  31086e:	e082      	b.n	310976 <_ZN9Character14throwOutDriverEb+0x12a>
  310870:	f037 fa74 	bl	347d5c <_ZN7Vehicle10immobilizeEv>
  310874:	5963      	ldr	r3, [r4, r5]
  310876:	69a0      	ldr	r0, [r4, #24]
  310878:	2200      	movs	r2, #0
  31087a:	599d      	ldr	r5, [r3, r6]
  31087c:	6999      	ldr	r1, [r3, #24]
  31087e:	2300      	movs	r3, #0
  310880:	f79c fe1e 	bl	2ad4c0 <_ZN16PhysicAttributes13SetPhysicInfoERKS_ii>
  310884:	1c28      	adds	r0, r5, #0
  310886:	f7fb fdf3 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  31088a:	2800      	cmp	r0, #0
  31088c:	d112      	bne.n	3108b4 <_ZN9Character14throwOutDriverEb+0x68>
  31088e:	69eb      	ldr	r3, [r5, #28]
  310890:	2b00      	cmp	r3, #0
  310892:	d100      	bne.n	310896 <_ZN9Character14throwOutDriverEb+0x4a>
  310894:	e0ac      	b.n	3109f0 <_ZN9Character14throwOutDriverEb+0x1a4>
  310896:	682b      	ldr	r3, [r5, #0]
  310898:	1c28      	adds	r0, r5, #0
  31089a:	1c21      	adds	r1, r4, #0
  31089c:	6a5b      	ldr	r3, [r3, #36]
  31089e:	4798      	blx	r3
  3108a0:	1c28      	adds	r0, r5, #0
  3108a2:	f78d fe79 	bl	29e598 <_ZN17GameObjectManager5isCopEPK9Character>
  3108a6:	2800      	cmp	r0, #0
  3108a8:	d004      	beq.n	3108b4 <_ZN9Character14throwOutDriverEb+0x68>
  3108aa:	f777 feb7 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  3108ae:	2107      	movs	r1, #7
  3108b0:	f7b9 fb76 	bl	2c9fa0 <_ZN18WantedLevelManager21incrementMayhemPointsEi>
  3108b4:	f78e fcca 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  3108b8:	26ab      	movs	r6, #171
  3108ba:	00f6      	lsls	r6, r6, #3
  3108bc:	59a2      	ldr	r2, [r4, r6]
  3108be:	1c21      	adds	r1, r4, #0
  3108c0:	1c07      	adds	r7, r0, #0
  3108c2:	f01f fb5d 	bl	32ff80 <_ZNK16AnimationManager18getDrivingAnimListER9CharacterRK7Vehicle>
  3108c6:	4643      	mov	r3, r8
  3108c8:	2b00      	cmp	r3, #0
  3108ca:	d158      	bne.n	31097e <_ZN9Character14throwOutDriverEb+0x132>
  3108cc:	59a0      	ldr	r0, [r4, r6]
  3108ce:	239a      	movs	r3, #154
  3108d0:	005b      	lsls	r3, r3, #1
  3108d2:	6802      	ldr	r2, [r0, #0]
  3108d4:	58d3      	ldr	r3, [r2, r3]
  3108d6:	4798      	blx	r3
  3108d8:	2800      	cmp	r0, #0
  3108da:	d000      	beq.n	3108de <_ZN9Character14throwOutDriverEb+0x92>
  3108dc:	e07d      	b.n	3109da <_ZN9Character14throwOutDriverEb+0x18e>
  3108de:	23ab      	movs	r3, #171
  3108e0:	00db      	lsls	r3, r3, #3
  3108e2:	58e2      	ldr	r2, [r4, r3]
  3108e4:	23a2      	movs	r3, #162
  3108e6:	005b      	lsls	r3, r3, #1
  3108e8:	58d1      	ldr	r1, [r2, r3]
  3108ea:	1c38      	adds	r0, r7, #0
  3108ec:	f01f fa7a 	bl	32fde4 <_ZNK16AnimationManager15getAnimationSetEi>
  3108f0:	1c26      	adds	r6, r4, #0
  3108f2:	362c      	adds	r6, #44
  3108f4:	22a1      	movs	r2, #161
  3108f6:	1c03      	adds	r3, r0, #0
  3108f8:	1c31      	adds	r1, r6, #0
  3108fa:	9200      	str	r2, [sp, #0]
  3108fc:	1c38      	adds	r0, r7, #0
  3108fe:	22a0      	movs	r2, #160
  310900:	f01f fa9a 	bl	32fe38 <_ZNK16AnimationManager15switchAnimationERN4Data12AnimationSetEiRKS1_i>
  310904:	f78e fca2 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  310908:	1c31      	adds	r1, r6, #0
  31090a:	22a1      	movs	r2, #161
  31090c:	f01f fa78 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  310910:	2800      	cmp	r0, #0
  310912:	dd0f      	ble.n	310934 <_ZN9Character14throwOutDriverEb+0xe8>
  310914:	2106      	movs	r1, #6
  310916:	6822      	ldr	r2, [r4, #0]
  310918:	9100      	str	r1, [sp, #0]
  31091a:	217d      	movs	r1, #125
  31091c:	9101      	str	r1, [sp, #4]
  31091e:	23c4      	movs	r3, #196
  310920:	2100      	movs	r1, #0
  310922:	005b      	lsls	r3, r3, #1
  310924:	9102      	str	r1, [sp, #8]
  310926:	58d6      	ldr	r6, [r2, r3]
  310928:	22fe      	movs	r2, #254
  31092a:	1c20      	adds	r0, r4, #0
  31092c:	21a1      	movs	r1, #161
  31092e:	0592      	lsls	r2, r2, #22
  310930:	2300      	movs	r3, #0
  310932:	47b0      	blx	r6
  310934:	23ce      	movs	r3, #206
  310936:	00db      	lsls	r3, r3, #3
  310938:	2202      	movs	r2, #2
  31093a:	50ea      	str	r2, [r5, r3]
  31093c:	4e2f      	ldr	r6, [pc, #188]	(3109fc <_ZN9Character14throwOutDriverEb+0x1b0>)
  31093e:	2380      	movs	r3, #128
  310940:	05db      	lsls	r3, r3, #23
  310942:	59aa      	ldr	r2, [r5, r6]
  310944:	1c20      	adds	r0, r4, #0
  310946:	4313      	orrs	r3, r2
  310948:	51ab      	str	r3, [r5, r6]
  31094a:	f78d fe25 	bl	29e598 <_ZN17GameObjectManager5isCopEPK9Character>
  31094e:	2800      	cmp	r0, #0
  310950:	d004      	beq.n	31095c <_ZN9Character14throwOutDriverEb+0x110>
  310952:	59aa      	ldr	r2, [r5, r6]
  310954:	2380      	movs	r3, #128
  310956:	02db      	lsls	r3, r3, #11
  310958:	4313      	orrs	r3, r2
  31095a:	51ab      	str	r3, [r5, r6]
  31095c:	682a      	ldr	r2, [r5, #0]
  31095e:	23ab      	movs	r3, #171
  310960:	00db      	lsls	r3, r3, #3
  310962:	58e1      	ldr	r1, [r4, r3]
  310964:	1c28      	adds	r0, r5, #0
  310966:	6ad3      	ldr	r3, [r2, #44]
  310968:	4798      	blx	r3
  31096a:	6822      	ldr	r2, [r4, #0]
  31096c:	23cc      	movs	r3, #204
  31096e:	1c20      	adds	r0, r4, #0
  310970:	58d3      	ldr	r3, [r2, r3]
  310972:	2110      	movs	r1, #16
  310974:	4798      	blx	r3
  310976:	b004      	add	sp, #16
  310978:	bc04      	pop	{r2}
  31097a:	4690      	mov	r8, r2
  31097c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  31097e:	232c      	movs	r3, #44
  310980:	59a2      	ldr	r2, [r4, r6]
  310982:	191b      	adds	r3, r3, r4
  310984:	4698      	mov	r8, r3
  310986:	23a2      	movs	r3, #162
  310988:	005b      	lsls	r3, r3, #1
  31098a:	58d1      	ldr	r1, [r2, r3]
  31098c:	1c38      	adds	r0, r7, #0
  31098e:	f01f fa29 	bl	32fde4 <_ZNK16AnimationManager15getAnimationSetEi>
  310992:	22a0      	movs	r2, #160
  310994:	1c03      	adds	r3, r0, #0
  310996:	4641      	mov	r1, r8
  310998:	1c38      	adds	r0, r7, #0
  31099a:	9200      	str	r2, [sp, #0]
  31099c:	f01f fa4c 	bl	32fe38 <_ZNK16AnimationManager15switchAnimationERN4Data12AnimationSetEiRKS1_i>
  3109a0:	f78e fc54 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  3109a4:	4641      	mov	r1, r8
  3109a6:	22a0      	movs	r2, #160
  3109a8:	f01f fa2a 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  3109ac:	2800      	cmp	r0, #0
  3109ae:	dd0f      	ble.n	3109d0 <_ZN9Character14throwOutDriverEb+0x184>
  3109b0:	2106      	movs	r1, #6
  3109b2:	6822      	ldr	r2, [r4, #0]
  3109b4:	9100      	str	r1, [sp, #0]
  3109b6:	217d      	movs	r1, #125
  3109b8:	9101      	str	r1, [sp, #4]
  3109ba:	23c4      	movs	r3, #196
  3109bc:	2100      	movs	r1, #0
  3109be:	005b      	lsls	r3, r3, #1
  3109c0:	9102      	str	r1, [sp, #8]
  3109c2:	58d6      	ldr	r6, [r2, r3]
  3109c4:	22fe      	movs	r2, #254
  3109c6:	1c20      	adds	r0, r4, #0
  3109c8:	21a0      	movs	r1, #160
  3109ca:	0592      	lsls	r2, r2, #22
  3109cc:	2300      	movs	r3, #0
  3109ce:	47b0      	blx	r6
  3109d0:	23ce      	movs	r3, #206
  3109d2:	00db      	lsls	r3, r3, #3
  3109d4:	2201      	movs	r2, #1
  3109d6:	50ea      	str	r2, [r5, r3]
  3109d8:	e7b0      	b.n	31093c <_ZN9Character14throwOutDriverEb+0xf0>
  3109da:	1c20      	adds	r0, r4, #0
  3109dc:	f7fb ff38 	bl	30c850 <_ZNK9Character17isSeatedInVehicleEv>
  3109e0:	2800      	cmp	r0, #0
  3109e2:	d100      	bne.n	3109e6 <_ZN9Character14throwOutDriverEb+0x19a>
  3109e4:	e77b      	b.n	3108de <_ZN9Character14throwOutDriverEb+0x92>
  3109e6:	59a0      	ldr	r0, [r4, r6]
  3109e8:	2101      	movs	r1, #1
  3109ea:	f03b fd15 	bl	34c418 <_ZN7Vehicle18openDoorFromInsideEb>
  3109ee:	e7a5      	b.n	31093c <_ZN9Character14throwOutDriverEb+0xf0>
  3109f0:	88aa      	ldrh	r2, [r5, #4]
  3109f2:	2380      	movs	r3, #128
  3109f4:	4313      	orrs	r3, r2
  3109f6:	80ab      	strh	r3, [r5, #4]
  3109f8:	e74d      	b.n	310896 <_ZN9Character14throwOutDriverEb+0x4a>
  3109fa:	46c0      	nop			(mov r8, r8)
  3109fc:	00000584 	.word	0x00000584
