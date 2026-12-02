/* _ZN7Vehicle4LoadERKN7Structs7VehicleE
 * Vehicle::Load(Structs::Vehicle const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69125
 * Address: 0x0034d7e1  Size: 0x5cc
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69125
 * Status: analysis listing
 */

0034d7e0 <_ZN7Vehicle4LoadERKN7Structs7VehicleE>:
  34d7e0:	b5f0      	push	{r4, r5, r6, r7, lr}
  34d7e2:	465f      	mov	r7, fp
  34d7e4:	4656      	mov	r6, sl
  34d7e6:	464d      	mov	r5, r9
  34d7e8:	4644      	mov	r4, r8
  34d7ea:	b4f0      	push	{r4, r5, r6, r7}
  34d7ec:	4ecc      	ldr	r6, [pc, #816]	(34db20 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x340>)
  34d7ee:	1c04      	adds	r4, r0, #0
  34d7f0:	b089      	sub	sp, #36
  34d7f2:	2200      	movs	r2, #0
  34d7f4:	1c0d      	adds	r5, r1, #0
  34d7f6:	f754 fb67 	bl	2a1ec8 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE>
  34d7fa:	1c20      	adds	r0, r4, #0
  34d7fc:	447e      	add	r6, pc
  34d7fe:	f754 fa4f 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  34d802:	2860      	cmp	r0, #96
  34d804:	d004      	beq.n	34d810 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x30>
  34d806:	2860      	cmp	r0, #96
  34d808:	dc00      	bgt.n	34d80c <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x2c>
  34d80a:	e170      	b.n	34daee <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x30e>
  34d80c:	28b8      	cmp	r0, #184
  34d80e:	d102      	bne.n	34d816 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x36>
  34d810:	2200      	movs	r2, #0
  34d812:	23e4      	movs	r3, #228
  34d814:	54e2      	strb	r2, [r4, r3]
  34d816:	6d6a      	ldr	r2, [r5, #84]
  34d818:	23e6      	movs	r3, #230
  34d81a:	005b      	lsls	r3, r3, #1
  34d81c:	50e2      	str	r2, [r4, r3]
  34d81e:	278c      	movs	r7, #140
  34d820:	59eb      	ldr	r3, [r5, r7]
  34d822:	21a5      	movs	r1, #165
  34d824:	008a      	lsls	r2, r1, #2
  34d826:	50a3      	str	r3, [r4, r2]
  34d828:	23a6      	movs	r3, #166
  34d82a:	009b      	lsls	r3, r3, #2
  34d82c:	21b8      	movs	r1, #184
  34d82e:	9300      	str	r3, [sp, #0]
  34d830:	4693      	mov	fp, r2
  34d832:	586b      	ldr	r3, [r5, r1]
  34d834:	9a00      	ldr	r2, [sp, #0]
  34d836:	50a3      	str	r3, [r4, r2]
  34d838:	692a      	ldr	r2, [r5, #16]
  34d83a:	23ea      	movs	r3, #234
  34d83c:	009b      	lsls	r3, r3, #2
  34d83e:	50e2      	str	r2, [r4, r3]
  34d840:	6c2a      	ldr	r2, [r5, #64]
  34d842:	2388      	movs	r3, #136
  34d844:	005b      	lsls	r3, r3, #1
  34d846:	50e2      	str	r2, [r4, r3]
  34d848:	2284      	movs	r2, #132
  34d84a:	58aa      	ldr	r2, [r5, r2]
  34d84c:	238c      	movs	r3, #140
  34d84e:	005b      	lsls	r3, r3, #1
  34d850:	50e2      	str	r2, [r4, r3]
  34d852:	6f28      	ldr	r0, [r5, #112]
  34d854:	f731 ea9c 	blx	27ed90 <_stack+0x1fed90>
  34d858:	23b4      	movs	r3, #180
  34d85a:	51e0      	str	r0, [r4, r7]
  34d85c:	58e8      	ldr	r0, [r5, r3]
  34d85e:	f731 ea98 	blx	27ed90 <_stack+0x1fed90>
  34d862:	2390      	movs	r3, #144
  34d864:	50e0      	str	r0, [r4, r3]
  34d866:	6ca8      	ldr	r0, [r5, #72]
  34d868:	f731 ea92 	blx	27ed90 <_stack+0x1fed90>
  34d86c:	6ce9      	ldr	r1, [r5, #76]
  34d86e:	f731 ec8e 	blx	27f18c <_stack+0x1ff18c>
  34d872:	2194      	movs	r1, #148
  34d874:	279c      	movs	r7, #156
  34d876:	5060      	str	r0, [r4, r1]
  34d878:	59e8      	ldr	r0, [r5, r7]
  34d87a:	2298      	movs	r2, #152
  34d87c:	23a4      	movs	r3, #164
  34d87e:	50a0      	str	r0, [r4, r2]
  34d880:	4698      	mov	r8, r3
  34d882:	f730 ee36 	blx	27e4f0 <_stack+0x1fe4f0>
  34d886:	4ba5      	ldr	r3, [pc, #660]	(34db1c <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x33c>)
  34d888:	4aa3      	ldr	r2, [pc, #652]	(34db18 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x338>)
  34d88a:	f731 eb12 	blx	27eeb0 <_stack+0x1feeb0>
  34d88e:	f731 e98a 	blx	27eba4 <_stack+0x1feba4>
  34d892:	4641      	mov	r1, r8
  34d894:	5060      	str	r0, [r4, r1]
  34d896:	2280      	movs	r2, #128
  34d898:	58ab      	ldr	r3, [r5, r2]
  34d89a:	21a8      	movs	r1, #168
  34d89c:	22ac      	movs	r2, #172
  34d89e:	5063      	str	r3, [r4, r1]
  34d8a0:	6da8      	ldr	r0, [r5, #88]
  34d8a2:	4692      	mov	sl, r2
  34d8a4:	f731 ea74 	blx	27ed90 <_stack+0x1fed90>
  34d8a8:	4653      	mov	r3, sl
  34d8aa:	50e0      	str	r0, [r4, r3]
  34d8ac:	23e0      	movs	r3, #224
  34d8ae:	58e8      	ldr	r0, [r5, r3]
  34d8b0:	21a0      	movs	r1, #160
  34d8b2:	4689      	mov	r9, r1
  34d8b4:	f731 ea6c 	blx	27ed90 <_stack+0x1fed90>
  34d8b8:	464a      	mov	r2, r9
  34d8ba:	50a0      	str	r0, [r4, r2]
  34d8bc:	23d8      	movs	r3, #216
  34d8be:	58eb      	ldr	r3, [r5, r3]
  34d8c0:	51e3      	str	r3, [r4, r7]
  34d8c2:	23a8      	movs	r3, #168
  34d8c4:	58e8      	ldr	r0, [r5, r3]
  34d8c6:	f731 ea64 	blx	27ed90 <_stack+0x1fed90>
  34d8ca:	4996      	ldr	r1, [pc, #600]	(34db24 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x344>)
  34d8cc:	f731 ec5e 	blx	27f18c <_stack+0x1ff18c>
  34d8d0:	4995      	ldr	r1, [pc, #596]	(34db28 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x348>)
  34d8d2:	f731 ebf0 	blx	27f0b4 <_stack+0x1ff0b4>
  34d8d6:	27a8      	movs	r7, #168
  34d8d8:	00bf      	lsls	r7, r7, #2
  34d8da:	51e0      	str	r0, [r4, r7]
  34d8dc:	6e2a      	ldr	r2, [r5, #96]
  34d8de:	2390      	movs	r3, #144
  34d8e0:	005b      	lsls	r3, r3, #1
  34d8e2:	50e2      	str	r2, [r4, r3]
  34d8e4:	22cc      	movs	r2, #204
  34d8e6:	58aa      	ldr	r2, [r5, r2]
  34d8e8:	23e8      	movs	r3, #232
  34d8ea:	50e2      	str	r2, [r4, r3]
  34d8ec:	22c0      	movs	r2, #192
  34d8ee:	58a9      	ldr	r1, [r5, r2]
  34d8f0:	22ec      	movs	r2, #236
  34d8f2:	50a1      	str	r1, [r4, r2]
  34d8f4:	22c4      	movs	r2, #196
  34d8f6:	58a9      	ldr	r1, [r5, r2]
  34d8f8:	22f0      	movs	r2, #240
  34d8fa:	50a1      	str	r1, [r4, r2]
  34d8fc:	22c8      	movs	r2, #200
  34d8fe:	58aa      	ldr	r2, [r5, r2]
  34d900:	21f4      	movs	r1, #244
  34d902:	5062      	str	r2, [r4, r1]
  34d904:	58ea      	ldr	r2, [r5, r3]
  34d906:	23f8      	movs	r3, #248
  34d908:	50e2      	str	r2, [r4, r3]
  34d90a:	23e4      	movs	r3, #228
  34d90c:	58ea      	ldr	r2, [r5, r3]
  34d90e:	23fc      	movs	r3, #252
  34d910:	50e2      	str	r2, [r4, r3]
  34d912:	6fe8      	ldr	r0, [r5, #124]
  34d914:	f731 ea3c 	blx	27ed90 <_stack+0x1fed90>
  34d918:	22b8      	movs	r2, #184
  34d91a:	50a0      	str	r0, [r4, r2]
  34d91c:	6dea      	ldr	r2, [r5, #92]
  34d91e:	23b0      	movs	r3, #176
  34d920:	21d4      	movs	r1, #212
  34d922:	50e2      	str	r2, [r4, r3]
  34d924:	22d0      	movs	r2, #208
  34d926:	58aa      	ldr	r2, [r5, r2]
  34d928:	2384      	movs	r3, #132
  34d92a:	005b      	lsls	r3, r3, #1
  34d92c:	50e2      	str	r2, [r4, r3]
  34d92e:	586a      	ldr	r2, [r5, r1]
  34d930:	2386      	movs	r3, #134
  34d932:	005b      	lsls	r3, r3, #1
  34d934:	50e2      	str	r2, [r4, r3]
  34d936:	2198      	movs	r1, #152
  34d938:	5c6a      	ldrb	r2, [r5, r1]
  34d93a:	2393      	movs	r3, #147
  34d93c:	005b      	lsls	r3, r3, #1
  34d93e:	54e2      	strb	r2, [r4, r3]
  34d940:	6c6a      	ldr	r2, [r5, #68]
  34d942:	23a2      	movs	r3, #162
  34d944:	005b      	lsls	r3, r3, #1
  34d946:	50e2      	str	r2, [r4, r3]
  34d948:	22dc      	movs	r2, #220
  34d94a:	58aa      	ldr	r2, [r5, r2]
  34d94c:	23e5      	movs	r3, #229
  34d94e:	009b      	lsls	r3, r3, #2
  34d950:	50e2      	str	r2, [r4, r3]
  34d952:	4641      	mov	r1, r8
  34d954:	586a      	ldr	r2, [r5, r1]
  34d956:	23e6      	movs	r3, #230
  34d958:	009b      	lsls	r3, r3, #2
  34d95a:	50e2      	str	r2, [r4, r3]
  34d95c:	2288      	movs	r2, #136
  34d95e:	58aa      	ldr	r2, [r5, r2]
  34d960:	23e7      	movs	r3, #231
  34d962:	009b      	lsls	r3, r3, #2
  34d964:	50e2      	str	r2, [r4, r3]
  34d966:	6d2a      	ldr	r2, [r5, #80]
  34d968:	23e8      	movs	r3, #232
  34d96a:	009b      	lsls	r3, r3, #2
  34d96c:	50e2      	str	r2, [r4, r3]
  34d96e:	4651      	mov	r1, sl
  34d970:	586a      	ldr	r2, [r5, r1]
  34d972:	23ec      	movs	r3, #236
  34d974:	009b      	lsls	r3, r3, #2
  34d976:	50e2      	str	r2, [r4, r3]
  34d978:	4649      	mov	r1, r9
  34d97a:	586a      	ldr	r2, [r5, r1]
  34d97c:	23ed      	movs	r3, #237
  34d97e:	009b      	lsls	r3, r3, #2
  34d980:	50e2      	str	r2, [r4, r3]
  34d982:	6eea      	ldr	r2, [r5, #108]
  34d984:	23ee      	movs	r3, #238
  34d986:	009b      	lsls	r3, r3, #2
  34d988:	50e2      	str	r2, [r4, r3]
  34d98a:	2194      	movs	r1, #148
  34d98c:	586a      	ldr	r2, [r5, r1]
  34d98e:	23ef      	movs	r3, #239
  34d990:	009b      	lsls	r3, r3, #2
  34d992:	2190      	movs	r1, #144
  34d994:	50e2      	str	r2, [r4, r3]
  34d996:	586a      	ldr	r2, [r5, r1]
  34d998:	23f0      	movs	r3, #240
  34d99a:	009b      	lsls	r3, r3, #2
  34d99c:	50e2      	str	r2, [r4, r3]
  34d99e:	6f6a      	ldr	r2, [r5, #116]
  34d9a0:	23a4      	movs	r3, #164
  34d9a2:	005b      	lsls	r3, r3, #1
  34d9a4:	50e2      	str	r2, [r4, r3]
  34d9a6:	6faa      	ldr	r2, [r5, #120]
  34d9a8:	23a6      	movs	r3, #166
  34d9aa:	005b      	lsls	r3, r3, #1
  34d9ac:	50e2      	str	r2, [r4, r3]
  34d9ae:	4b5f      	ldr	r3, [pc, #380]	(34db2c <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x34c>)
  34d9b0:	58f2      	ldr	r2, [r6, r3]
  34d9b2:	2324      	movs	r3, #36
  34d9b4:	5ce3      	ldrb	r3, [r4, r3]
  34d9b6:	5cd3      	ldrb	r3, [r2, r3]
  34d9b8:	2bff      	cmp	r3, #255
  34d9ba:	d100      	bne.n	34d9be <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x1de>
  34d9bc:	e0be      	b.n	34db3c <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x35c>
  34d9be:	6822      	ldr	r2, [r4, #0]
  34d9c0:	23b2      	movs	r3, #178
  34d9c2:	005b      	lsls	r3, r3, #1
  34d9c4:	58d3      	ldr	r3, [r2, r3]
  34d9c6:	1c20      	adds	r0, r4, #0
  34d9c8:	4798      	blx	r3
  34d9ca:	4b59      	ldr	r3, [pc, #356]	(34db30 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x350>)
  34d9cc:	208f      	movs	r0, #143
  34d9ce:	4a59      	ldr	r2, [pc, #356]	(34db34 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x354>)
  34d9d0:	199b      	adds	r3, r3, r6
  34d9d2:	1c19      	adds	r1, r3, #0
  34d9d4:	4698      	mov	r8, r3
  34d9d6:	0080      	lsls	r0, r0, #2
  34d9d8:	2301      	movs	r3, #1
  34d9da:	f733 fda1 	bl	281520 <_Z11CustomAllocjPKcii>
  34d9de:	1c07      	adds	r7, r0, #0
  34d9e0:	f01c fcca 	bl	36a378 <_ZN9CarSoundsC1Ev>
  34d9e4:	23e8      	movs	r3, #232
  34d9e6:	005b      	lsls	r3, r3, #1
  34d9e8:	50e7      	str	r7, [r4, r3]
  34d9ea:	2f00      	cmp	r7, #0
  34d9ec:	d026      	beq.n	34da3c <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x25c>
  34d9ee:	2286      	movs	r2, #134
  34d9f0:	4641      	mov	r1, r8
  34d9f2:	00d2      	lsls	r2, r2, #3
  34d9f4:	2301      	movs	r3, #1
  34d9f6:	2020      	movs	r0, #32
  34d9f8:	f733 fd92 	bl	281520 <_Z11CustomAllocjPKcii>
  34d9fc:	1c07      	adds	r7, r0, #0
  34d9fe:	f01c fbd5 	bl	36a1ac <_ZN18CarSoundParametersC1Ev>
  34da02:	23ea      	movs	r3, #234
  34da04:	005b      	lsls	r3, r3, #1
  34da06:	50e7      	str	r7, [r4, r3]
  34da08:	23f2      	movs	r3, #242
  34da0a:	2100      	movs	r1, #0
  34da0c:	005b      	lsls	r3, r3, #1
  34da0e:	50e1      	str	r1, [r4, r3]
  34da10:	60f9      	str	r1, [r7, #12]
  34da12:	23a8      	movs	r3, #168
  34da14:	58e8      	ldr	r0, [r5, r3]
  34da16:	4688      	mov	r8, r1
  34da18:	f731 e9ba 	blx	27ed90 <_stack+0x1fed90>
  34da1c:	27fe      	movs	r7, #254
  34da1e:	2382      	movs	r3, #130
  34da20:	009b      	lsls	r3, r3, #2
  34da22:	4642      	mov	r2, r8
  34da24:	007f      	lsls	r7, r7, #1
  34da26:	51e0      	str	r0, [r4, r7]
  34da28:	50e2      	str	r2, [r4, r3]
  34da2a:	23b0      	movs	r3, #176
  34da2c:	58e9      	ldr	r1, [r5, r3]
  34da2e:	1c20      	adds	r0, r4, #0
  34da30:	f7f8 fe48 	bl	3466c4 <_ZN7Vehicle19InitNPCEngineSoundsEi>
  34da34:	23bc      	movs	r3, #188
  34da36:	58eb      	ldr	r3, [r5, r3]
  34da38:	2b0c      	cmp	r3, #12
  34da3a:	d95d      	bls.n	34daf8 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x318>
  34da3c:	6e6b      	ldr	r3, [r5, #100]
  34da3e:	2100      	movs	r1, #0
  34da40:	4688      	mov	r8, r1
  34da42:	2b00      	cmp	r3, #0
  34da44:	dd1f      	ble.n	34da86 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x2a6>
  34da46:	22d0      	movs	r2, #208
  34da48:	27cf      	movs	r7, #207
  34da4a:	0093      	lsls	r3, r2, #2
  34da4c:	00bf      	lsls	r7, r7, #2
  34da4e:	21ce      	movs	r1, #206
  34da50:	4699      	mov	r9, r3
  34da52:	008a      	lsls	r2, r1, #2
  34da54:	1c3b      	adds	r3, r7, #0
  34da56:	4693      	mov	fp, r2
  34da58:	4647      	mov	r7, r8
  34da5a:	4698      	mov	r8, r3
  34da5c:	6eae      	ldr	r6, [r5, #104]
  34da5e:	00bb      	lsls	r3, r7, #2
  34da60:	4649      	mov	r1, r9
  34da62:	18f6      	adds	r6, r6, r3
  34da64:	4643      	mov	r3, r8
  34da66:	58e3      	ldr	r3, [r4, r3]
  34da68:	469a      	mov	sl, r3
  34da6a:	5863      	ldr	r3, [r4, r1]
  34da6c:	459a      	cmp	sl, r3
  34da6e:	d016      	beq.n	34da9e <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x2be>
  34da70:	6833      	ldr	r3, [r6, #0]
  34da72:	4652      	mov	r2, sl
  34da74:	4641      	mov	r1, r8
  34da76:	6013      	str	r3, [r2, #0]
  34da78:	5863      	ldr	r3, [r4, r1]
  34da7a:	3304      	adds	r3, #4
  34da7c:	5063      	str	r3, [r4, r1]
  34da7e:	6e6b      	ldr	r3, [r5, #100]
  34da80:	3701      	adds	r7, #1
  34da82:	42bb      	cmp	r3, r7
  34da84:	dcea      	bgt.n	34da5c <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x27c>
  34da86:	6ea8      	ldr	r0, [r5, #104]
  34da88:	2800      	cmp	r0, #0
  34da8a:	d001      	beq.n	34da90 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x2b0>
  34da8c:	f733 fcc4 	bl	281418 <_ZdaPv>
  34da90:	b009      	add	sp, #36
  34da92:	bc3c      	pop	{r2, r3, r4, r5}
  34da94:	4690      	mov	r8, r2
  34da96:	4699      	mov	r9, r3
  34da98:	46a2      	mov	sl, r4
  34da9a:	46ab      	mov	fp, r5
  34da9c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34da9e:	465a      	mov	r2, fp
  34daa0:	58a3      	ldr	r3, [r4, r2]
  34daa2:	4651      	mov	r1, sl
  34daa4:	2201      	movs	r2, #1
  34daa6:	1acb      	subs	r3, r1, r3
  34daa8:	109b      	asrs	r3, r3, #2
  34daaa:	2b00      	cmp	r3, #0
  34daac:	d12a      	bne.n	34db04 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x324>
  34daae:	18d3      	adds	r3, r2, r3
  34dab0:	009b      	lsls	r3, r3, #2
  34dab2:	1c18      	adds	r0, r3, #0
  34dab4:	9301      	str	r3, [sp, #4]
  34dab6:	f733 fdf7 	bl	2816a8 <_Z11CustomAllocj>
  34daba:	465a      	mov	r2, fp
  34dabc:	58a1      	ldr	r1, [r4, r2]
  34dabe:	4653      	mov	r3, sl
  34dac0:	9000      	str	r0, [sp, #0]
  34dac2:	1a5b      	subs	r3, r3, r1
  34dac4:	469a      	mov	sl, r3
  34dac6:	2b00      	cmp	r3, #0
  34dac8:	d11e      	bne.n	34db08 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x328>
  34daca:	6833      	ldr	r3, [r6, #0]
  34dacc:	1c06      	adds	r6, r0, #0
  34dace:	4659      	mov	r1, fp
  34dad0:	c608      	stmia	r6!, {r3}
  34dad2:	5860      	ldr	r0, [r4, r1]
  34dad4:	2100      	movs	r1, #0
  34dad6:	f733 fc6f 	bl	2813b8 <_Z10CustomFreePvi>
  34dada:	4641      	mov	r1, r8
  34dadc:	9b00      	ldr	r3, [sp, #0]
  34dade:	5066      	str	r6, [r4, r1]
  34dae0:	9901      	ldr	r1, [sp, #4]
  34dae2:	465a      	mov	r2, fp
  34dae4:	50a3      	str	r3, [r4, r2]
  34dae6:	185b      	adds	r3, r3, r1
  34dae8:	464a      	mov	r2, r9
  34daea:	50a3      	str	r3, [r4, r2]
  34daec:	e7c7      	b.n	34da7e <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x29e>
  34daee:	383a      	subs	r0, #58
  34daf0:	2801      	cmp	r0, #1
  34daf2:	d900      	bls.n	34daf6 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x316>
  34daf4:	e68f      	b.n	34d816 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x36>
  34daf6:	e68b      	b.n	34d810 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x30>
  34daf8:	4a0f      	ldr	r2, [pc, #60]	(34db38 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x358>)
  34dafa:	009b      	lsls	r3, r3, #2
  34dafc:	18b6      	adds	r6, r6, r2
  34dafe:	58f3      	ldr	r3, [r6, r3]
  34db00:	199e      	adds	r6, r3, r6
  34db02:	46b7      	mov	pc, r6
  34db04:	1c1a      	adds	r2, r3, #0
  34db06:	e7d2      	b.n	34daae <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x2ce>
  34db08:	1c1a      	adds	r2, r3, #0
  34db0a:	f730 ed16 	blx	27e538 <_stack+0x1fe538>
  34db0e:	4450      	add	r0, sl
  34db10:	e7db      	b.n	34daca <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x2ea>
  34db12:	46c0      	nop			(mov r8, r8)
  34db14:	46c0      	nop			(mov r8, r8)
  34db16:	46c0      	nop			(mov r8, r8)
  34db18:	40000000 	.word	0x40000000
  34db1c:	40239d01 	.word	0x40239d01
  34db20:	00326388 	.word	0x00326388
  34db24:	447a0000 	.word	0x447a0000
  34db28:	45610000 	.word	0x45610000
  34db2c:	00001e74 	.word	0x00001e74
  34db30:	fff4eccc 	.word	0xfff4eccc
  34db34:	0000042c 	.word	0x0000042c
  34db38:	fff4ea88 	.word	0xfff4ea88
  34db3c:	2701      	movs	r7, #1
  34db3e:	ab07      	add	r3, sp, #28
  34db40:	2266      	movs	r2, #102
  34db42:	427f      	negs	r7, r7
  34db44:	6920      	ldr	r0, [r4, #16]
  34db46:	701a      	strb	r2, [r3, #0]
  34db48:	705a      	strb	r2, [r3, #1]
  34db4a:	709a      	strb	r2, [r3, #2]
  34db4c:	70df      	strb	r7, [r3, #3]
  34db4e:	9907      	ldr	r1, [sp, #28]
  34db50:	2203      	movs	r2, #3
  34db52:	f740 fe95 	bl	28e880 <_ZN9GS3DStuff8SetColorEPN6glitch5scene10ISceneNodeENS0_5video6SColorENS_10eColorTypeE>
  34db56:	231b      	movs	r3, #27
  34db58:	425b      	negs	r3, r3
  34db5a:	aa06      	add	r2, sp, #24
  34db5c:	6920      	ldr	r0, [r4, #16]
  34db5e:	7013      	strb	r3, [r2, #0]
  34db60:	7053      	strb	r3, [r2, #1]
  34db62:	7093      	strb	r3, [r2, #2]
  34db64:	70d7      	strb	r7, [r2, #3]
  34db66:	9906      	ldr	r1, [sp, #24]
  34db68:	2202      	movs	r2, #2
  34db6a:	f740 fe89 	bl	28e880 <_ZN9GS3DStuff8SetColorEPN6glitch5scene10ISceneNodeENS0_5video6SColorENS_10eColorTypeE>
  34db6e:	f734 fc4b 	bl	282408 <_ZN11Application11GetInstanceEv>
  34db72:	4b86      	ldr	r3, [pc, #536]	(34dd8c <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x5ac>)
  34db74:	af03      	add	r7, sp, #12
  34db76:	58c3      	ldr	r3, [r0, r3]
  34db78:	1c20      	adds	r0, r4, #0
  34db7a:	9301      	str	r3, [sp, #4]
  34db7c:	2300      	movs	r3, #0
  34db7e:	607b      	str	r3, [r7, #4]
  34db80:	60bb      	str	r3, [r7, #8]
  34db82:	9303      	str	r3, [sp, #12]
  34db84:	6823      	ldr	r3, [r4, #0]
  34db86:	6e1b      	ldr	r3, [r3, #96]
  34db88:	4798      	blx	r3
  34db8a:	1c39      	adds	r1, r7, #0
  34db8c:	f757 ffb0 	bl	2a5af0 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  34db90:	9b03      	ldr	r3, [sp, #12]
  34db92:	2180      	movs	r1, #128
  34db94:	6922      	ldr	r2, [r4, #16]
  34db96:	67e3      	str	r3, [r4, #124]
  34db98:	687b      	ldr	r3, [r7, #4]
  34db9a:	5063      	str	r3, [r4, r1]
  34db9c:	68bb      	ldr	r3, [r7, #8]
  34db9e:	27a3      	movs	r7, #163
  34dba0:	00bf      	lsls	r7, r7, #2
  34dba2:	67a3      	str	r3, [r4, #120]
  34dba4:	23b2      	movs	r3, #178
  34dba6:	005b      	lsls	r3, r3, #1
  34dba8:	58d2      	ldr	r2, [r2, r3]
  34dbaa:	23e3      	movs	r3, #227
  34dbac:	009b      	lsls	r3, r3, #2
  34dbae:	6892      	ldr	r2, [r2, #8]
  34dbb0:	50e2      	str	r2, [r4, r3]
  34dbb2:	4b77      	ldr	r3, [pc, #476]	(34dd90 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x5b0>)
  34dbb4:	465a      	mov	r2, fp
  34dbb6:	58a0      	ldr	r0, [r4, r2]
  34dbb8:	58f3      	ldr	r3, [r6, r3]
  34dbba:	1c19      	adds	r1, r3, #0
  34dbbc:	4698      	mov	r8, r3
  34dbbe:	f126 fb2f 	bl	474220 <_ZN6glitch7collada16CColladaDatabase17constructAnimatorEPKcPNS0_15CColladaFactoryE>
  34dbc2:	9b00      	ldr	r3, [sp, #0]
  34dbc4:	51e0      	str	r0, [r4, r7]
  34dbc6:	4641      	mov	r1, r8
  34dbc8:	58e0      	ldr	r0, [r4, r3]
  34dbca:	f126 fb29 	bl	474220 <_ZN6glitch7collada16CColladaDatabase17constructAnimatorEPKcPNS0_15CColladaFactoryE>
  34dbce:	21a4      	movs	r1, #164
  34dbd0:	008a      	lsls	r2, r1, #2
  34dbd2:	50a0      	str	r0, [r4, r2]
  34dbd4:	59e0      	ldr	r0, [r4, r7]
  34dbd6:	4690      	mov	r8, r2
  34dbd8:	6803      	ldr	r3, [r0, #0]
  34dbda:	6c5b      	ldr	r3, [r3, #68]
  34dbdc:	4798      	blx	r3
  34dbde:	6803      	ldr	r3, [r0, #0]
  34dbe0:	2100      	movs	r1, #0
  34dbe2:	6c1b      	ldr	r3, [r3, #64]
  34dbe4:	4798      	blx	r3
  34dbe6:	59e0      	ldr	r0, [r4, r7]
  34dbe8:	6803      	ldr	r3, [r0, #0]
  34dbea:	6c5b      	ldr	r3, [r3, #68]
  34dbec:	4798      	blx	r3
  34dbee:	6803      	ldr	r3, [r0, #0]
  34dbf0:	4682      	mov	sl, r0
  34dbf2:	59e0      	ldr	r0, [r4, r7]
  34dbf4:	68db      	ldr	r3, [r3, #12]
  34dbf6:	4699      	mov	r9, r3
  34dbf8:	6803      	ldr	r3, [r0, #0]
  34dbfa:	6c5b      	ldr	r3, [r3, #68]
  34dbfc:	4798      	blx	r3
  34dbfe:	6941      	ldr	r1, [r0, #20]
  34dc00:	4650      	mov	r0, sl
  34dc02:	47c8      	blx	r9
  34dc04:	6920      	ldr	r0, [r4, #16]
  34dc06:	59e1      	ldr	r1, [r4, r7]
  34dc08:	6803      	ldr	r3, [r0, #0]
  34dc0a:	6edb      	ldr	r3, [r3, #108]
  34dc0c:	4798      	blx	r3
  34dc0e:	59e3      	ldr	r3, [r4, r7]
  34dc10:	681a      	ldr	r2, [r3, #0]
  34dc12:	3a0c      	subs	r2, #12
  34dc14:	6810      	ldr	r0, [r2, #0]
  34dc16:	1818      	adds	r0, r3, r0
  34dc18:	f734 fa68 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  34dc1c:	4643      	mov	r3, r8
  34dc1e:	58e0      	ldr	r0, [r4, r3]
  34dc20:	6803      	ldr	r3, [r0, #0]
  34dc22:	6c5b      	ldr	r3, [r3, #68]
  34dc24:	4798      	blx	r3
  34dc26:	6803      	ldr	r3, [r0, #0]
  34dc28:	2100      	movs	r1, #0
  34dc2a:	6c1b      	ldr	r3, [r3, #64]
  34dc2c:	4798      	blx	r3
  34dc2e:	4641      	mov	r1, r8
  34dc30:	5860      	ldr	r0, [r4, r1]
  34dc32:	6803      	ldr	r3, [r0, #0]
  34dc34:	6c5b      	ldr	r3, [r3, #68]
  34dc36:	4798      	blx	r3
  34dc38:	6803      	ldr	r3, [r0, #0]
  34dc3a:	4642      	mov	r2, r8
  34dc3c:	1c07      	adds	r7, r0, #0
  34dc3e:	68db      	ldr	r3, [r3, #12]
  34dc40:	58a0      	ldr	r0, [r4, r2]
  34dc42:	469a      	mov	sl, r3
  34dc44:	6803      	ldr	r3, [r0, #0]
  34dc46:	6c5b      	ldr	r3, [r3, #68]
  34dc48:	4798      	blx	r3
  34dc4a:	6941      	ldr	r1, [r0, #20]
  34dc4c:	1c38      	adds	r0, r7, #0
  34dc4e:	47d0      	blx	sl
  34dc50:	6920      	ldr	r0, [r4, #16]
  34dc52:	4642      	mov	r2, r8
  34dc54:	58a1      	ldr	r1, [r4, r2]
  34dc56:	6803      	ldr	r3, [r0, #0]
  34dc58:	6edb      	ldr	r3, [r3, #108]
  34dc5a:	4798      	blx	r3
  34dc5c:	4641      	mov	r1, r8
  34dc5e:	5863      	ldr	r3, [r4, r1]
  34dc60:	681a      	ldr	r2, [r3, #0]
  34dc62:	3a0c      	subs	r2, #12
  34dc64:	6810      	ldr	r0, [r2, #0]
  34dc66:	1818      	adds	r0, r3, r0
  34dc68:	f734 fa40 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  34dc6c:	4949      	ldr	r1, [pc, #292]	(34dd94 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x5b4>)
  34dc6e:	6920      	ldr	r0, [r4, #16]
  34dc70:	1871      	adds	r1, r6, r1
  34dc72:	f09c fd3f 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  34dc76:	4948      	ldr	r1, [pc, #288]	(34dd98 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x5b8>)
  34dc78:	23a8      	movs	r3, #168
  34dc7a:	005b      	lsls	r3, r3, #1
  34dc7c:	50e0      	str	r0, [r4, r3]
  34dc7e:	1871      	adds	r1, r6, r1
  34dc80:	6920      	ldr	r0, [r4, #16]
  34dc82:	f09c fd37 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  34dc86:	4945      	ldr	r1, [pc, #276]	(34dd9c <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x5bc>)
  34dc88:	23aa      	movs	r3, #170
  34dc8a:	005b      	lsls	r3, r3, #1
  34dc8c:	50e0      	str	r0, [r4, r3]
  34dc8e:	1871      	adds	r1, r6, r1
  34dc90:	6920      	ldr	r0, [r4, #16]
  34dc92:	f09c fd2f 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  34dc96:	4942      	ldr	r1, [pc, #264]	(34dda0 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x5c0>)
  34dc98:	23ac      	movs	r3, #172
  34dc9a:	005b      	lsls	r3, r3, #1
  34dc9c:	50e0      	str	r0, [r4, r3]
  34dc9e:	1871      	adds	r1, r6, r1
  34dca0:	6920      	ldr	r0, [r4, #16]
  34dca2:	f09c fd27 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  34dca6:	493f      	ldr	r1, [pc, #252]	(34dda4 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x5c4>)
  34dca8:	23ae      	movs	r3, #174
  34dcaa:	005b      	lsls	r3, r3, #1
  34dcac:	50e0      	str	r0, [r4, r3]
  34dcae:	1871      	adds	r1, r6, r1
  34dcb0:	6920      	ldr	r0, [r4, #16]
  34dcb2:	f09c fd1f 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  34dcb6:	493c      	ldr	r1, [pc, #240]	(34dda8 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x5c8>)
  34dcb8:	23e2      	movs	r3, #226
  34dcba:	005b      	lsls	r3, r3, #1
  34dcbc:	50e0      	str	r0, [r4, r3]
  34dcbe:	1871      	adds	r1, r6, r1
  34dcc0:	6920      	ldr	r0, [r4, #16]
  34dcc2:	f09c fd17 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  34dcc6:	239c      	movs	r3, #156
  34dcc8:	009b      	lsls	r3, r3, #2
  34dcca:	50e0      	str	r0, [r4, r3]
  34dccc:	2800      	cmp	r0, #0
  34dcce:	d00b      	beq.n	34dce8 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x508>
  34dcd0:	22f4      	movs	r2, #244
  34dcd2:	5883      	ldr	r3, [r0, r2]
  34dcd4:	21d4      	movs	r1, #212
  34dcd6:	1f18      	subs	r0, r3, #4
  34dcd8:	1e5a      	subs	r2, r3, #1
  34dcda:	4193      	sbcs	r3, r2
  34dcdc:	425b      	negs	r3, r3
  34dcde:	4018      	ands	r0, r3
  34dce0:	6803      	ldr	r3, [r0, #0]
  34dce2:	585b      	ldr	r3, [r3, r1]
  34dce4:	2101      	movs	r1, #1
  34dce6:	4798      	blx	r3
  34dce8:	6822      	ldr	r2, [r4, #0]
  34dcea:	23e8      	movs	r3, #232
  34dcec:	1c20      	adds	r0, r4, #0
  34dcee:	58d3      	ldr	r3, [r2, r3]
  34dcf0:	4798      	blx	r3
  34dcf2:	88a3      	ldrh	r3, [r4, #4]
  34dcf4:	07da      	lsls	r2, r3, #31
  34dcf6:	d414      	bmi.n	34dd22 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x542>
  34dcf8:	1c20      	adds	r0, r4, #0
  34dcfa:	2100      	movs	r1, #0
  34dcfc:	f7fa fb48 	bl	348390 <_ZN7Vehicle14enableSkinningEb>
  34dd00:	2101      	movs	r1, #1
  34dd02:	1c20      	adds	r0, r4, #0
  34dd04:	f7f8 fbbe 	bl	346484 <_ZN7Vehicle21enableBackfaceCullingEb>
  34dd08:	239c      	movs	r3, #156
  34dd0a:	009b      	lsls	r3, r3, #2
  34dd0c:	58e1      	ldr	r1, [r4, r3]
  34dd0e:	2900      	cmp	r1, #0
  34dd10:	d100      	bne.n	34dd14 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x534>
  34dd12:	e654      	b.n	34d9be <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x1de>
  34dd14:	9a01      	ldr	r2, [sp, #4]
  34dd16:	69d3      	ldr	r3, [r2, #28]
  34dd18:	6858      	ldr	r0, [r3, #4]
  34dd1a:	6803      	ldr	r3, [r0, #0]
  34dd1c:	6ddb      	ldr	r3, [r3, #92]
  34dd1e:	4798      	blx	r3
  34dd20:	e64d      	b.n	34d9be <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x1de>
  34dd22:	1c20      	adds	r0, r4, #0
  34dd24:	f7fd fc1a 	bl	34b55c <_ZN7Vehicle10CreateBodyEv>
  34dd28:	e7e6      	b.n	34dcf8 <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x518>
  34dd2a:	1c20      	adds	r0, r4, #0
  34dd2c:	f7fb fd58 	bl	3497e0 <_ZN7Vehicle14InitF450SoundsEv>
  34dd30:	e684      	b.n	34da3c <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x25c>
  34dd32:	1c20      	adds	r0, r4, #0
  34dd34:	f7fc fb22 	bl	34a37c <_ZN7Vehicle24InitV12LamborghiniSoundsEv>
  34dd38:	e680      	b.n	34da3c <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x25c>
  34dd3a:	1c20      	adds	r0, r4, #0
  34dd3c:	f7fb fbc4 	bl	3494c8 <_ZN7Vehicle13InitRUFSoundsEv>
  34dd40:	e67c      	b.n	34da3c <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x25c>
  34dd42:	1c20      	adds	r0, r4, #0
  34dd44:	f7fc ffe2 	bl	34ad0c <_ZN7Vehicle19InitSwampBoatSoundsEv>
  34dd48:	e678      	b.n	34da3c <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x25c>
  34dd4a:	1c20      	adds	r0, r4, #0
  34dd4c:	f7fd f8d0 	bl	34aef0 <_ZN7Vehicle19InitSpeedBoatSoundsEv>
  34dd50:	e674      	b.n	34da3c <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x25c>
  34dd52:	1c20      	adds	r0, r4, #0
  34dd54:	f7fd f996 	bl	34b084 <_ZN7Vehicle14InitBoatSoundsEv>
  34dd58:	e670      	b.n	34da3c <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x25c>
  34dd5a:	1c20      	adds	r0, r4, #0
  34dd5c:	f7fc fcc8 	bl	34a6f0 <_ZN7Vehicle19InitMotocrossSoundsEv>
  34dd60:	e66c      	b.n	34da3c <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x25c>
  34dd62:	1c20      	adds	r0, r4, #0
  34dd64:	f7fc fd98 	bl	34a898 <_ZN7Vehicle19InitSuperbikeSoundsEv>
  34dd68:	e668      	b.n	34da3c <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x25c>
  34dd6a:	1c20      	adds	r0, r4, #0
  34dd6c:	f7fb fe9e 	bl	349aac <_ZN7Vehicle15InitV8Z06SoundsEv>
  34dd70:	e664      	b.n	34da3c <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x25c>
  34dd72:	1c20      	adds	r0, r4, #0
  34dd74:	f7fc f850 	bl	349e18 <_ZN7Vehicle17InitV6TurboSoundsEv>
  34dd78:	e660      	b.n	34da3c <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x25c>
  34dd7a:	1c20      	adds	r0, r4, #0
  34dd7c:	f7fc f9cc 	bl	34a118 <_ZN7Vehicle14InitV6naSoundsEv>
  34dd80:	e65c      	b.n	34da3c <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x25c>
  34dd82:	1c20      	adds	r0, r4, #0
  34dd84:	f7fd fa6a 	bl	34b25c <_ZN7Vehicle16Init4CylNaSoundsEv>
  34dd88:	e658      	b.n	34da3c <_ZN7Vehicle4LoadERKN7Structs7VehicleE+0x25c>
  34dd8a:	46c0      	nop			(mov r8, r8)
  34dd8c:	000179bc 	.word	0x000179bc
  34dd90:	00003310 	.word	0x00003310
  34dd94:	fff4ee00 	.word	0xfff4ee00
  34dd98:	fff4ee1c 	.word	0xfff4ee1c
  34dd9c:	fff4ee38 	.word	0xfff4ee38
  34dda0:	fff4ee58 	.word	0xfff4ee58
  34dda4:	fff4e33c 	.word	0xfff4e33c
  34dda8:	fff498c4 	.word	0xfff498c4
