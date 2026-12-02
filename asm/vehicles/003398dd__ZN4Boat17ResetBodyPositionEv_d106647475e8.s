/* _ZN4Boat17ResetBodyPositionEv
 * Boat::ResetBodyPosition()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65291
 * Address: 0x003398dd  Size: 0x198
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65291
 * Status: analysis listing
 */

003398dc <_ZN4Boat17ResetBodyPositionEv>:
  3398dc:	b5f0      	push	{r4, r5, r6, r7, lr}
  3398de:	465f      	mov	r7, fp
  3398e0:	4656      	mov	r6, sl
  3398e2:	464d      	mov	r5, r9
  3398e4:	4644      	mov	r4, r8
  3398e6:	b4f0      	push	{r4, r5, r6, r7}
  3398e8:	b08f      	sub	sp, #60
  3398ea:	1c04      	adds	r4, r0, #0
  3398ec:	f765 ff18 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  3398f0:	2800      	cmp	r0, #0
  3398f2:	d100      	bne.n	3398f6 <_ZN4Boat17ResetBodyPositionEv+0x1a>
  3398f4:	e0aa      	b.n	339a4c <_ZN4Boat17ResetBodyPositionEv+0x170>
  3398f6:	ad09      	add	r5, sp, #36
  3398f8:	2300      	movs	r3, #0
  3398fa:	606b      	str	r3, [r5, #4]
  3398fc:	60ab      	str	r3, [r5, #8]
  3398fe:	9309      	str	r3, [sp, #36]
  339900:	6823      	ldr	r3, [r4, #0]
  339902:	1c20      	adds	r0, r4, #0
  339904:	ae03      	add	r6, sp, #12
  339906:	6e1b      	ldr	r3, [r3, #96]
  339908:	4798      	blx	r3
  33990a:	1c29      	adds	r1, r5, #0
  33990c:	f76c f8f0 	bl	2a5af0 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  339910:	2394      	movs	r3, #148
  339912:	009b      	lsls	r3, r3, #2
  339914:	58e3      	ldr	r3, [r4, r3]
  339916:	a806      	add	r0, sp, #24
  339918:	1c21      	adds	r1, r4, #0
  33991a:	4698      	mov	r8, r3
  33991c:	6823      	ldr	r3, [r4, #0]
  33991e:	6ddb      	ldr	r3, [r3, #92]
  339920:	4798      	blx	r3
  339922:	9806      	ldr	r0, [sp, #24]
  339924:	494d      	ldr	r1, [pc, #308]	(339a5c <_ZN4Boat17ResetBodyPositionEv+0x180>)
  339926:	f745 ebc6 	blx	27f0b4 <_stack+0x1ff0b4>
  33992a:	6823      	ldr	r3, [r4, #0]
  33992c:	1c07      	adds	r7, r0, #0
  33992e:	1c21      	adds	r1, r4, #0
  339930:	6ddb      	ldr	r3, [r3, #92]
  339932:	1c30      	adds	r0, r6, #0
  339934:	4798      	blx	r3
  339936:	6870      	ldr	r0, [r6, #4]
  339938:	4948      	ldr	r1, [pc, #288]	(339a5c <_ZN4Boat17ResetBodyPositionEv+0x180>)
  33993a:	f745 ebbc 	blx	27f0b4 <_stack+0x1ff0b4>
  33993e:	ae0c      	add	r6, sp, #48
  339940:	970c      	str	r7, [sp, #48]
  339942:	6070      	str	r0, [r6, #4]
  339944:	68a8      	ldr	r0, [r5, #8]
  339946:	4946      	ldr	r1, [pc, #280]	(339a60 <_ZN4Boat17ResetBodyPositionEv+0x184>)
  339948:	f745 ec20 	blx	27f18c <_stack+0x1ff18c>
  33994c:	1c31      	adds	r1, r6, #0
  33994e:	1c02      	adds	r2, r0, #0
  339950:	4640      	mov	r0, r8
  339952:	f22d fe07 	bl	567564 <_ZN6b2Body8SetXFormERK6b2Vec2f>
  339956:	1c20      	adds	r0, r4, #0
  339958:	f00c ff24 	bl	3467a4 <_ZN7Vehicle16resetPreviousPosEv>
  33995c:	2288      	movs	r2, #136
  33995e:	58a5      	ldr	r5, [r4, r2]
  339960:	4692      	mov	sl, r2
  339962:	6828      	ldr	r0, [r5, #0]
  339964:	2800      	cmp	r0, #0
  339966:	d06d      	beq.n	339a44 <_ZN4Boat17ResetBodyPositionEv+0x168>
  339968:	23d8      	movs	r3, #216
  33996a:	195b      	adds	r3, r3, r5
  33996c:	4699      	mov	r9, r3
  33996e:	6803      	ldr	r3, [r0, #0]
  339970:	22a0      	movs	r2, #160
  339972:	1c2e      	adds	r6, r5, #0
  339974:	589b      	ldr	r3, [r3, r2]
  339976:	4798      	blx	r3
  339978:	4a3a      	ldr	r2, [pc, #232]	(339a64 <_ZN4Boat17ResetBodyPositionEv+0x188>)
  33997a:	6843      	ldr	r3, [r0, #4]
  33997c:	3648      	adds	r6, #72
  33997e:	61aa      	str	r2, [r5, #24]
  339980:	4693      	mov	fp, r2
  339982:	4a39      	ldr	r2, [pc, #228]	(339a68 <_ZN4Boat17ResetBodyPositionEv+0x18c>)
  339984:	61eb      	str	r3, [r5, #28]
  339986:	61f3      	str	r3, [r6, #28]
  339988:	4690      	mov	r8, r2
  33998a:	622a      	str	r2, [r5, #32]
  33998c:	4a37      	ldr	r2, [pc, #220]	(339a6c <_ZN4Boat17ResetBodyPositionEv+0x190>)
  33998e:	4643      	mov	r3, r8
  339990:	6233      	str	r3, [r6, #32]
  339992:	61b2      	str	r2, [r6, #24]
  339994:	4653      	mov	r3, sl
  339996:	58e2      	ldr	r2, [r4, r3]
  339998:	2390      	movs	r3, #144
  33999a:	1c2f      	adds	r7, r5, #0
  33999c:	58d0      	ldr	r0, [r2, r3]
  33999e:	22a0      	movs	r2, #160
  3399a0:	3790      	adds	r7, #144
  3399a2:	6803      	ldr	r3, [r0, #0]
  3399a4:	589b      	ldr	r3, [r3, r2]
  3399a6:	4798      	blx	r3
  3399a8:	4642      	mov	r2, r8
  3399aa:	623a      	str	r2, [r7, #32]
  3399ac:	4a2f      	ldr	r2, [pc, #188]	(339a6c <_ZN4Boat17ResetBodyPositionEv+0x190>)
  3399ae:	6840      	ldr	r0, [r0, #4]
  3399b0:	465b      	mov	r3, fp
  3399b2:	61bb      	str	r3, [r7, #24]
  3399b4:	464b      	mov	r3, r9
  3399b6:	619a      	str	r2, [r3, #24]
  3399b8:	4642      	mov	r2, r8
  3399ba:	621a      	str	r2, [r3, #32]
  3399bc:	61f8      	str	r0, [r7, #28]
  3399be:	61d8      	str	r0, [r3, #28]
  3399c0:	2384      	movs	r3, #132
  3399c2:	4682      	mov	sl, r0
  3399c4:	58e0      	ldr	r0, [r4, r3]
  3399c6:	f745 e9e4 	blx	27ed90 <_stack+0x1fed90>
  3399ca:	1c01      	adds	r1, r0, #0
  3399cc:	20fe      	movs	r0, #254
  3399ce:	0580      	lsls	r0, r0, #22
  3399d0:	f745 eb70 	blx	27f0b4 <_stack+0x1ff0b4>
  3399d4:	69f1      	ldr	r1, [r6, #28]
  3399d6:	4681      	mov	r9, r0
  3399d8:	69e8      	ldr	r0, [r5, #28]
  3399da:	f745 eb00 	blx	27efdc <_stack+0x1fefdc>
  3399de:	69f9      	ldr	r1, [r7, #28]
  3399e0:	f745 eafc 	blx	27efdc <_stack+0x1fefdc>
  3399e4:	1c01      	adds	r1, r0, #0
  3399e6:	4650      	mov	r0, sl
  3399e8:	f745 eaf8 	blx	27efdc <_stack+0x1fefdc>
  3399ec:	4649      	mov	r1, r9
  3399ee:	f745 ebce 	blx	27f18c <_stack+0x1ff18c>
  3399f2:	9001      	str	r0, [sp, #4]
  3399f4:	6a31      	ldr	r1, [r6, #32]
  3399f6:	6a28      	ldr	r0, [r5, #32]
  3399f8:	f745 eaf0 	blx	27efdc <_stack+0x1fefdc>
  3399fc:	6a39      	ldr	r1, [r7, #32]
  3399fe:	f745 eaee 	blx	27efdc <_stack+0x1fefdc>
  339a02:	4641      	mov	r1, r8
  339a04:	f745 eaea 	blx	27efdc <_stack+0x1fefdc>
  339a08:	4649      	mov	r1, r9
  339a0a:	f745 ebc0 	blx	27f18c <_stack+0x1ff18c>
  339a0e:	238e      	movs	r3, #142
  339a10:	009a      	lsls	r2, r3, #2
  339a12:	69b1      	ldr	r1, [r6, #24]
  339a14:	4682      	mov	sl, r0
  339a16:	69a8      	ldr	r0, [r5, #24]
  339a18:	4690      	mov	r8, r2
  339a1a:	f745 eae0 	blx	27efdc <_stack+0x1fefdc>
  339a1e:	69b9      	ldr	r1, [r7, #24]
  339a20:	f745 eadc 	blx	27efdc <_stack+0x1fefdc>
  339a24:	4659      	mov	r1, fp
  339a26:	f744 ef3e 	blx	27e8a4 <_stack+0x1fe8a4>
  339a2a:	4649      	mov	r1, r9
  339a2c:	f745 ebae 	blx	27f18c <_stack+0x1ff18c>
  339a30:	4643      	mov	r3, r8
  339a32:	9a01      	ldr	r2, [sp, #4]
  339a34:	50e0      	str	r0, [r4, r3]
  339a36:	238f      	movs	r3, #143
  339a38:	009b      	lsls	r3, r3, #2
  339a3a:	50e2      	str	r2, [r4, r3]
  339a3c:	2390      	movs	r3, #144
  339a3e:	009b      	lsls	r3, r3, #2
  339a40:	4652      	mov	r2, sl
  339a42:	50e2      	str	r2, [r4, r3]
  339a44:	4a0a      	ldr	r2, [pc, #40]	(339a70 <_ZN4Boat17ResetBodyPositionEv+0x194>)
  339a46:	23ff      	movs	r3, #255
  339a48:	009b      	lsls	r3, r3, #2
  339a4a:	50e2      	str	r2, [r4, r3]
  339a4c:	b00f      	add	sp, #60
  339a4e:	bc3c      	pop	{r2, r3, r4, r5}
  339a50:	4690      	mov	r8, r2
  339a52:	4699      	mov	r9, r3
  339a54:	46a2      	mov	sl, r4
  339a56:	46ab      	mov	fp, r5
  339a58:	bdf0      	pop	{r4, r5, r6, r7, pc}
  339a5a:	46c0      	nop			(mov r8, r8)
  339a5c:	42c80000 	.word	0x42c80000
  339a60:	bc8efa35 	.word	0xbc8efa35
  339a64:	42480000 	.word	0x42480000
  339a68:	41f00000 	.word	0x41f00000
  339a6c:	c2480000 	.word	0xc2480000
  339a70:	447a0000 	.word	0x447a0000
