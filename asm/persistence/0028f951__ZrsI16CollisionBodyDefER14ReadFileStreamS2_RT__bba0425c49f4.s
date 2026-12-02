/* _ZrsI16CollisionBodyDefER14ReadFileStreamS2_RT_
 * ReadFileStream& operator>><CollisionBodyDef>(ReadFileStream&, CollisionBodyDef&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53208
 * Address: 0x0028f951  Size: 0x1e8
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: stream operator with explicit file-stream type
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53208
 * Status: analysis listing
 */

0028f950 <_ZrsI16CollisionBodyDefER14ReadFileStreamS2_RT_>:
  28f950:	b5f0      	push	{r4, r5, r6, r7, lr}
  28f952:	4657      	mov	r7, sl
  28f954:	4646      	mov	r6, r8
  28f956:	b4c0      	push	{r6, r7}
  28f958:	2300      	movs	r3, #0
  28f95a:	4698      	mov	r8, r3
  28f95c:	1c0c      	adds	r4, r1, #0
  28f95e:	4a72      	ldr	r2, [pc, #456]	(28fb28 <_ZrsI16CollisionBodyDefER14ReadFileStreamS2_RT_+0x1d8>)
  28f960:	4641      	mov	r1, r8
  28f962:	2337      	movs	r3, #55
  28f964:	54e1      	strb	r1, [r4, r3]
  28f966:	2336      	movs	r3, #54
  28f968:	54e1      	strb	r1, [r4, r3]
  28f96a:	2335      	movs	r3, #53
  28f96c:	54e1      	strb	r1, [r4, r3]
  28f96e:	4692      	mov	sl, r2
  28f970:	2334      	movs	r3, #52
  28f972:	2201      	movs	r2, #1
  28f974:	2500      	movs	r5, #0
  28f976:	54e2      	strb	r2, [r4, r3]
  28f978:	1c21      	adds	r1, r4, #0
  28f97a:	4642      	mov	r2, r8
  28f97c:	b089      	sub	sp, #36
  28f97e:	61e2      	str	r2, [r4, #28]
  28f980:	3128      	adds	r1, #40
  28f982:	6325      	str	r5, [r4, #48]
  28f984:	62e5      	str	r5, [r4, #44]
  28f986:	62a5      	str	r5, [r4, #40]
  28f988:	6265      	str	r5, [r4, #36]
  28f98a:	6225      	str	r5, [r4, #32]
  28f98c:	61a5      	str	r5, [r4, #24]
  28f98e:	60e5      	str	r5, [r4, #12]
  28f990:	6165      	str	r5, [r4, #20]
  28f992:	6125      	str	r5, [r4, #16]
  28f994:	1c07      	adds	r7, r0, #0
  28f996:	f7ff fab7 	bl	28ef08 <_ZrsIfER14ReadFileStreamS1_RT_>
  28f99a:	1c21      	adds	r1, r4, #0
  28f99c:	3120      	adds	r1, #32
  28f99e:	f7ff fab3 	bl	28ef08 <_ZrsIfER14ReadFileStreamS1_RT_>
  28f9a2:	466e      	mov	r6, sp
  28f9a4:	1c21      	adds	r1, r4, #0
  28f9a6:	3124      	adds	r1, #36
  28f9a8:	361f      	adds	r6, #31
  28f9aa:	f7ff faad 	bl	28ef08 <_ZrsIfER14ReadFileStreamS1_RT_>
  28f9ae:	1c38      	adds	r0, r7, #0
  28f9b0:	1c31      	adds	r1, r6, #0
  28f9b2:	f7ff f95d 	bl	28ec70 <_ZrsIbER14ReadFileStreamS1_RT_>
  28f9b6:	7833      	ldrb	r3, [r6, #0]
  28f9b8:	44fa      	add	sl, pc
  28f9ba:	2b00      	cmp	r3, #0
  28f9bc:	d130      	bne.n	28fa20 <_ZrsI16CollisionBodyDefER14ReadFileStreamS2_RT_+0xd0>
  28f9be:	466d      	mov	r5, sp
  28f9c0:	351e      	adds	r5, #30
  28f9c2:	1c38      	adds	r0, r7, #0
  28f9c4:	1c29      	adds	r1, r5, #0
  28f9c6:	f7ff f953 	bl	28ec70 <_ZrsIbER14ReadFileStreamS1_RT_>
  28f9ca:	782b      	ldrb	r3, [r5, #0]
  28f9cc:	2b00      	cmp	r3, #0
  28f9ce:	d105      	bne.n	28f9dc <_ZrsI16CollisionBodyDefER14ReadFileStreamS2_RT_+0x8c>
  28f9d0:	b009      	add	sp, #36
  28f9d2:	1c38      	adds	r0, r7, #0
  28f9d4:	bc0c      	pop	{r2, r3}
  28f9d6:	4690      	mov	r8, r2
  28f9d8:	469a      	mov	sl, r3
  28f9da:	bdf0      	pop	{r4, r5, r6, r7, pc}
  28f9dc:	466d      	mov	r5, sp
  28f9de:	351d      	adds	r5, #29
  28f9e0:	2600      	movs	r6, #0
  28f9e2:	702e      	strb	r6, [r5, #0]
  28f9e4:	6838      	ldr	r0, [r7, #0]
  28f9e6:	1c29      	adds	r1, r5, #0
  28f9e8:	2201      	movs	r2, #1
  28f9ea:	6803      	ldr	r3, [r0, #0]
  28f9ec:	68db      	ldr	r3, [r3, #12]
  28f9ee:	4798      	blx	r3
  28f9f0:	782b      	ldrb	r3, [r5, #0]
  28f9f2:	2b01      	cmp	r3, #1
  28f9f4:	d02b      	beq.n	28fa4e <_ZrsI16CollisionBodyDefER14ReadFileStreamS2_RT_+0xfe>
  28f9f6:	2b02      	cmp	r3, #2
  28f9f8:	d052      	beq.n	28faa0 <_ZrsI16CollisionBodyDefER14ReadFileStreamS2_RT_+0x150>
  28f9fa:	6ba5      	ldr	r5, [r4, #56]
  28f9fc:	1c29      	adds	r1, r5, #0
  28f9fe:	3114      	adds	r1, #20
  28fa00:	1c38      	adds	r0, r7, #0
  28fa02:	f7ff fa81 	bl	28ef08 <_ZrsIfER14ReadFileStreamS1_RT_>
  28fa06:	6ba1      	ldr	r1, [r4, #56]
  28fa08:	3110      	adds	r1, #16
  28fa0a:	f7ff fa7d 	bl	28ef08 <_ZrsIfER14ReadFileStreamS1_RT_>
  28fa0e:	6ba1      	ldr	r1, [r4, #56]
  28fa10:	311a      	adds	r1, #26
  28fa12:	f7ff fc55 	bl	28f2c0 <_ZrsItER14ReadFileStreamS1_RT_>
  28fa16:	6ba1      	ldr	r1, [r4, #56]
  28fa18:	311c      	adds	r1, #28
  28fa1a:	f7ff fc51 	bl	28f2c0 <_ZrsItER14ReadFileStreamS1_RT_>
  28fa1e:	e7d7      	b.n	28f9d0 <_ZrsI16CollisionBodyDefER14ReadFileStreamS2_RT_+0x80>
  28fa20:	f7ff ff70 	bl	28f904 <_ZN13Box2DUserInfo5AllocEv>
  28fa24:	4643      	mov	r3, r8
  28fa26:	9302      	str	r3, [sp, #8]
  28fa28:	2301      	movs	r3, #1
  28fa2a:	425b      	negs	r3, r3
  28fa2c:	1c06      	adds	r6, r0, #0
  28fa2e:	9303      	str	r3, [sp, #12]
  28fa30:	2100      	movs	r1, #0
  28fa32:	1c2a      	adds	r2, r5, #0
  28fa34:	1c2b      	adds	r3, r5, #0
  28fa36:	9500      	str	r5, [sp, #0]
  28fa38:	9501      	str	r5, [sp, #4]
  28fa3a:	9504      	str	r5, [sp, #16]
  28fa3c:	9505      	str	r5, [sp, #20]
  28fa3e:	f7fe febd 	bl	28e7bc <_ZN13Box2DUserInfoC1EP11LevelObjectffffbPvff>
  28fa42:	1c38      	adds	r0, r7, #0
  28fa44:	1c31      	adds	r1, r6, #0
  28fa46:	f7ff fa93 	bl	28ef70 <_ZrsI13Box2DUserInfoER14ReadFileStreamS2_RT_>
  28fa4a:	61e6      	str	r6, [r4, #28]
  28fa4c:	e7b7      	b.n	28f9be <_ZrsI16CollisionBodyDefER14ReadFileStreamS2_RT_+0x6e>
  28fa4e:	1c25      	adds	r5, r4, #0
  28fa50:	353c      	adds	r5, #60
  28fa52:	836b      	strh	r3, [r5, #26]
  28fa54:	2300      	movs	r3, #0
  28fa56:	762b      	strb	r3, [r5, #24]
  28fa58:	2101      	movs	r1, #1
  28fa5a:	4b34      	ldr	r3, [pc, #208]	(28fb2c <_ZrsI16CollisionBodyDefER14ReadFileStreamS2_RT_+0x1dc>)
  28fa5c:	4249      	negs	r1, r1
  28fa5e:	83a9      	strh	r1, [r5, #28]
  28fa60:	4651      	mov	r1, sl
  28fa62:	58cb      	ldr	r3, [r1, r3]
  28fa64:	4a32      	ldr	r2, [pc, #200]	(28fb30 <_ZrsI16CollisionBodyDefER14ReadFileStreamS2_RT_+0x1e0>)
  28fa66:	1c21      	adds	r1, r4, #0
  28fa68:	3308      	adds	r3, #8
  28fa6a:	63e3      	str	r3, [r4, #60]
  28fa6c:	23fe      	movs	r3, #254
  28fa6e:	059b      	lsls	r3, r3, #22
  28fa70:	60ea      	str	r2, [r5, #12]
  28fa72:	2200      	movs	r2, #0
  28fa74:	612a      	str	r2, [r5, #16]
  28fa76:	616a      	str	r2, [r5, #20]
  28fa78:	622a      	str	r2, [r5, #32]
  28fa7a:	626a      	str	r2, [r5, #36]
  28fa7c:	62ab      	str	r3, [r5, #40]
  28fa7e:	3164      	adds	r1, #100
  28fa80:	60ae      	str	r6, [r5, #8]
  28fa82:	83ee      	strh	r6, [r5, #30]
  28fa84:	606e      	str	r6, [r5, #4]
  28fa86:	1c38      	adds	r0, r7, #0
  28fa88:	f7ff fa3e 	bl	28ef08 <_ZrsIfER14ReadFileStreamS1_RT_>
  28fa8c:	1c21      	adds	r1, r4, #0
  28fa8e:	315c      	adds	r1, #92
  28fa90:	f7ff fa3a 	bl	28ef08 <_ZrsIfER14ReadFileStreamS1_RT_>
  28fa94:	1c21      	adds	r1, r4, #0
  28fa96:	3160      	adds	r1, #96
  28fa98:	f7ff fa36 	bl	28ef08 <_ZrsIfER14ReadFileStreamS1_RT_>
  28fa9c:	63a5      	str	r5, [r4, #56]
  28fa9e:	e7ad      	b.n	28f9fc <_ZrsI16CollisionBodyDefER14ReadFileStreamS2_RT_+0xac>
  28faa0:	1c25      	adds	r5, r4, #0
  28faa2:	2301      	movs	r3, #1
  28faa4:	353c      	adds	r5, #60
  28faa6:	425b      	negs	r3, r3
  28faa8:	83ab      	strh	r3, [r5, #28]
  28faaa:	2300      	movs	r3, #0
  28faac:	762b      	strb	r3, [r5, #24]
  28faae:	4b21      	ldr	r3, [pc, #132]	(28fb34 <_ZrsI16CollisionBodyDefER14ReadFileStreamS2_RT_+0x1e4>)
  28fab0:	4a1f      	ldr	r2, [pc, #124]	(28fb30 <_ZrsI16CollisionBodyDefER14ReadFileStreamS2_RT_+0x1e0>)
  28fab2:	4651      	mov	r1, sl
  28fab4:	58cb      	ldr	r3, [r1, r3]
  28fab6:	60ea      	str	r2, [r5, #12]
  28fab8:	2200      	movs	r2, #0
  28faba:	612a      	str	r2, [r5, #16]
  28fabc:	616a      	str	r2, [r5, #20]
  28fabe:	3308      	adds	r3, #8
  28fac0:	2201      	movs	r2, #1
  28fac2:	60ae      	str	r6, [r5, #8]
  28fac4:	836a      	strh	r2, [r5, #26]
  28fac6:	83ee      	strh	r6, [r5, #30]
  28fac8:	606a      	str	r2, [r5, #4]
  28faca:	642e      	str	r6, [r5, #64]
  28facc:	63e3      	str	r3, [r4, #60]
  28face:	6838      	ldr	r0, [r7, #0]
  28fad0:	1c26      	adds	r6, r4, #0
  28fad2:	367c      	adds	r6, #124
  28fad4:	6803      	ldr	r3, [r0, #0]
  28fad6:	1c31      	adds	r1, r6, #0
  28fad8:	2204      	movs	r2, #4
  28fada:	68db      	ldr	r3, [r3, #12]
  28fadc:	4798      	blx	r3
  28fade:	793b      	ldrb	r3, [r7, #4]
  28fae0:	2b00      	cmp	r3, #0
  28fae2:	d115      	bne.n	28fb10 <_ZrsI16CollisionBodyDefER14ReadFileStreamS2_RT_+0x1c0>
  28fae4:	6c2b      	ldr	r3, [r5, #64]
  28fae6:	2b00      	cmp	r3, #0
  28fae8:	dd10      	ble.n	28fb0c <_ZrsI16CollisionBodyDefER14ReadFileStreamS2_RT_+0x1bc>
  28faea:	2600      	movs	r6, #0
  28faec:	1d33      	adds	r3, r6, #4
  28faee:	00db      	lsls	r3, r3, #3
  28faf0:	195b      	adds	r3, r3, r5
  28faf2:	4698      	mov	r8, r3
  28faf4:	1c19      	adds	r1, r3, #0
  28faf6:	1c38      	adds	r0, r7, #0
  28faf8:	f7ff fa06 	bl	28ef08 <_ZrsIfER14ReadFileStreamS1_RT_>
  28fafc:	4641      	mov	r1, r8
  28fafe:	3104      	adds	r1, #4
  28fb00:	f7ff fa02 	bl	28ef08 <_ZrsIfER14ReadFileStreamS1_RT_>
  28fb04:	6c2b      	ldr	r3, [r5, #64]
  28fb06:	3601      	adds	r6, #1
  28fb08:	42b3      	cmp	r3, r6
  28fb0a:	dcef      	bgt.n	28faec <_ZrsI16CollisionBodyDefER14ReadFileStreamS2_RT_+0x19c>
  28fb0c:	63a5      	str	r5, [r4, #56]
  28fb0e:	e775      	b.n	28f9fc <_ZrsI16CollisionBodyDefER14ReadFileStreamS2_RT_+0xac>
  28fb10:	78f2      	ldrb	r2, [r6, #3]
  28fb12:	ab06      	add	r3, sp, #24
  28fb14:	701a      	strb	r2, [r3, #0]
  28fb16:	78b2      	ldrb	r2, [r6, #2]
  28fb18:	705a      	strb	r2, [r3, #1]
  28fb1a:	7872      	ldrb	r2, [r6, #1]
  28fb1c:	709a      	strb	r2, [r3, #2]
  28fb1e:	7832      	ldrb	r2, [r6, #0]
  28fb20:	70da      	strb	r2, [r3, #3]
  28fb22:	9b06      	ldr	r3, [sp, #24]
  28fb24:	642b      	str	r3, [r5, #64]
  28fb26:	e7de      	b.n	28fae6 <_ZrsI16CollisionBodyDefER14ReadFileStreamS2_RT_+0x196>
  28fb28:	003e41cc 	.word	0x003e41cc
  28fb2c:	00002cec 	.word	0x00002cec
  28fb30:	3e4ccccd 	.word	0x3e4ccccd
  28fb34:	000035ac 	.word	0x000035ac
