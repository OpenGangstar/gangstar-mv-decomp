/* _ZN16PhysicAttributes18AddCollisionShapesEit
 * PhysicAttributes::AddCollisionShapes(int, unsigned short)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64754
 * Address: 0x002acae9  Size: 0x75c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64754
 * Status: analysis listing
 */

002acae8 <_ZN16PhysicAttributes18AddCollisionShapesEit>:
  2acae8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2acaea:	465f      	mov	r7, fp
  2acaec:	4656      	mov	r6, sl
  2acaee:	464d      	mov	r5, r9
  2acaf0:	4644      	mov	r4, r8
  2acaf2:	b4f0      	push	{r4, r5, r6, r7}
  2acaf4:	4be8      	ldr	r3, [pc, #928]	(2ace98 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x3b0>)
  2acaf6:	b0cd      	sub	sp, #308
  2acaf8:	9216      	str	r2, [sp, #88]
  2acafa:	447b      	add	r3, pc
  2acafc:	930a      	str	r3, [sp, #40]
  2acafe:	9c0a      	ldr	r4, [sp, #40]
  2acb00:	4be6      	ldr	r3, [pc, #920]	(2ace9c <_ZN16PhysicAttributes18AddCollisionShapesEit+0x3b4>)
  2acb02:	0092      	lsls	r2, r2, #2
  2acb04:	900c      	str	r0, [sp, #48]
  2acb06:	58e3      	ldr	r3, [r4, r3]
  2acb08:	3202      	adds	r2, #2
  2acb0a:	9816      	ldr	r0, [sp, #88]
  2acb0c:	681b      	ldr	r3, [r3, #0]
  2acb0e:	5ad2      	ldrh	r2, [r2, r3]
  2acb10:	921c      	str	r2, [sp, #112]
  2acb12:	0082      	lsls	r2, r0, #2
  2acb14:	5ad2      	ldrh	r2, [r2, r3]
  2acb16:	9b1c      	ldr	r3, [sp, #112]
  2acb18:	2b00      	cmp	r3, #0
  2acb1a:	d100      	bne.n	2acb1e <_ZN16PhysicAttributes18AddCollisionShapesEit+0x36>
  2acb1c:	e364      	b.n	2ad1e8 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x700>
  2acb1e:	4668      	mov	r0, sp
  2acb20:	3019      	adds	r0, #25
  2acb22:	2300      	movs	r3, #0
  2acb24:	30ff      	adds	r0, #255
  2acb26:	466c      	mov	r4, sp
  2acb28:	6043      	str	r3, [r0, #4]
  2acb2a:	6083      	str	r3, [r0, #8]
  2acb2c:	3425      	adds	r4, #37
  2acb2e:	900e      	str	r0, [sp, #56]
  2acb30:	2080      	movs	r0, #128
  2acb32:	34ff      	adds	r4, #255
  2acb34:	0040      	lsls	r0, r0, #1
  2acb36:	4468      	add	r0, sp
  2acb38:	6063      	str	r3, [r4, #4]
  2acb3a:	60a3      	str	r3, [r4, #8]
  2acb3c:	9408      	str	r4, [sp, #32]
  2acb3e:	3c18      	subs	r4, #24
  2acb40:	6063      	str	r3, [r4, #4]
  2acb42:	60a3      	str	r3, [r4, #8]
  2acb44:	6043      	str	r3, [r0, #4]
  2acb46:	6083      	str	r3, [r0, #8]
  2acb48:	9349      	str	r3, [sp, #292]
  2acb4a:	9346      	str	r3, [sp, #280]
  2acb4c:	9343      	str	r3, [sp, #268]
  2acb4e:	4683      	mov	fp, r0
  2acb50:	9340      	str	r3, [sp, #256]
  2acb52:	20d0      	movs	r0, #208
  2acb54:	2300      	movs	r3, #0
  2acb56:	940d      	str	r4, [sp, #52]
  2acb58:	9315      	str	r3, [sp, #84]
  2acb5a:	1c04      	adds	r4, r0, #0
  2acb5c:	434c      	muls	r4, r1
  2acb5e:	4bd0      	ldr	r3, [pc, #832]	(2acea0 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x3b8>)
  2acb60:	990a      	ldr	r1, [sp, #40]
  2acb62:	48d0      	ldr	r0, [pc, #832]	(2acea4 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x3bc>)
  2acb64:	0052      	lsls	r2, r2, #1
  2acb66:	18cb      	adds	r3, r1, r3
  2acb68:	941d      	str	r4, [sp, #116]
  2acb6a:	9214      	str	r2, [sp, #80]
  2acb6c:	901e      	str	r0, [sp, #120]
  2acb6e:	931f      	str	r3, [sp, #124]
  2acb70:	9a0a      	ldr	r2, [sp, #40]
  2acb72:	9c1e      	ldr	r4, [sp, #120]
  2acb74:	9814      	ldr	r0, [sp, #80]
  2acb76:	5913      	ldr	r3, [r2, r4]
  2acb78:	681b      	ldr	r3, [r3, #0]
  2acb7a:	5a1f      	ldrh	r7, [r3, r0]
  2acb7c:	4bca      	ldr	r3, [pc, #808]	(2acea8 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x3c0>)
  2acb7e:	429f      	cmp	r7, r3
  2acb80:	d100      	bne.n	2acb84 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x9c>
  2acb82:	e327      	b.n	2ad1d4 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x6ec>
  2acb84:	49c9      	ldr	r1, [pc, #804]	(2aceac <_ZN16PhysicAttributes18AddCollisionShapesEit+0x3c4>)
  2acb86:	9c0a      	ldr	r4, [sp, #40]
  2acb88:	2500      	movs	r5, #0
  2acb8a:	5853      	ldr	r3, [r2, r1]
  2acb8c:	4ac8      	ldr	r2, [pc, #800]	(2aceb0 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x3c8>)
  2acb8e:	9111      	str	r1, [sp, #68]
  2acb90:	681b      	ldr	r3, [r3, #0]
  2acb92:	58a2      	ldr	r2, [r4, r2]
  2acb94:	009b      	lsls	r3, r3, #2
  2acb96:	6814      	ldr	r4, [r2, #0]
  2acb98:	18e4      	adds	r4, r4, r3
  2acb9a:	6822      	ldr	r2, [r4, #0]
  2acb9c:	007b      	lsls	r3, r7, #1
  2acb9e:	18d3      	adds	r3, r2, r3
  2acba0:	8819      	ldrh	r1, [r3, #0]
  2acba2:	9816      	ldr	r0, [sp, #88]
  2acba4:	4281      	cmp	r1, r0
  2acba6:	d003      	beq.n	2acbb0 <_ZN16PhysicAttributes18AddCollisionShapesEit+0xc8>
  2acba8:	3501      	adds	r5, #1
  2acbaa:	3302      	adds	r3, #2
  2acbac:	2d03      	cmp	r5, #3
  2acbae:	d1f7      	bne.n	2acba0 <_ZN16PhysicAttributes18AddCollisionShapesEit+0xb8>
  2acbb0:	990a      	ldr	r1, [sp, #40]
  2acbb2:	4bc0      	ldr	r3, [pc, #768]	(2aceb4 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x3cc>)
  2acbb4:	58cb      	ldr	r3, [r1, r3]
  2acbb6:	681b      	ldr	r3, [r3, #0]
  2acbb8:	4698      	mov	r8, r3
  2acbba:	197b      	adds	r3, r7, r5
  2acbbc:	005b      	lsls	r3, r3, #1
  2acbbe:	5a9b      	ldrh	r3, [r3, r2]
  2acbc0:	005a      	lsls	r2, r3, #1
  2acbc2:	18d6      	adds	r6, r2, r3
  2acbc4:	0076      	lsls	r6, r6, #1
  2acbc6:	4446      	add	r6, r8
  2acbc8:	2200      	movs	r2, #0
  2acbca:	5eb0      	ldrsh	r0, [r6, r2]
  2acbcc:	0080      	lsls	r0, r0, #2
  2acbce:	f7d2 e8e0 	blx	27ed90 <_stack+0x1fed90>
  2acbd2:	900b      	str	r0, [sp, #44]
  2acbd4:	2302      	movs	r3, #2
  2acbd6:	5ef0      	ldrsh	r0, [r6, r3]
  2acbd8:	0080      	lsls	r0, r0, #2
  2acbda:	f7d2 e8da 	blx	27ed90 <_stack+0x1fed90>
  2acbde:	9009      	str	r0, [sp, #36]
  2acbe0:	2104      	movs	r1, #4
  2acbe2:	5e70      	ldrsh	r0, [r6, r1]
  2acbe4:	f7d2 e8d4 	blx	27ed90 <_stack+0x1fed90>
  2acbe8:	9006      	str	r0, [sp, #24]
  2acbea:	9a08      	ldr	r2, [sp, #32]
  2acbec:	9b0b      	ldr	r3, [sp, #44]
  2acbee:	9809      	ldr	r0, [sp, #36]
  2acbf0:	9906      	ldr	r1, [sp, #24]
  2acbf2:	6013      	str	r3, [r2, #0]
  2acbf4:	6050      	str	r0, [r2, #4]
  2acbf6:	6091      	str	r1, [r2, #8]
  2acbf8:	1c68      	adds	r0, r5, #1
  2acbfa:	2103      	movs	r1, #3
  2acbfc:	f7d2 e898 	blx	27ed30 <_stack+0x1fed30>
  2acc00:	6822      	ldr	r2, [r4, #0]
  2acc02:	19cb      	adds	r3, r1, r7
  2acc04:	005b      	lsls	r3, r3, #1
  2acc06:	5a9b      	ldrh	r3, [r3, r2]
  2acc08:	005a      	lsls	r2, r3, #1
  2acc0a:	18d6      	adds	r6, r2, r3
  2acc0c:	0076      	lsls	r6, r6, #1
  2acc0e:	4446      	add	r6, r8
  2acc10:	2200      	movs	r2, #0
  2acc12:	5eb0      	ldrsh	r0, [r6, r2]
  2acc14:	0080      	lsls	r0, r0, #2
  2acc16:	f7d2 e8bc 	blx	27ed90 <_stack+0x1fed90>
  2acc1a:	4682      	mov	sl, r0
  2acc1c:	2302      	movs	r3, #2
  2acc1e:	5ef0      	ldrsh	r0, [r6, r3]
  2acc20:	0080      	lsls	r0, r0, #2
  2acc22:	f7d2 e8b6 	blx	27ed90 <_stack+0x1fed90>
  2acc26:	4681      	mov	r9, r0
  2acc28:	2104      	movs	r1, #4
  2acc2a:	5e70      	ldrsh	r0, [r6, r1]
  2acc2c:	f7d2 e8b0 	blx	27ed90 <_stack+0x1fed90>
  2acc30:	9a0e      	ldr	r2, [sp, #56]
  2acc32:	1c06      	adds	r6, r0, #0
  2acc34:	4653      	mov	r3, sl
  2acc36:	4648      	mov	r0, r9
  2acc38:	6013      	str	r3, [r2, #0]
  2acc3a:	6050      	str	r0, [r2, #4]
  2acc3c:	6096      	str	r6, [r2, #8]
  2acc3e:	1ca8      	adds	r0, r5, #2
  2acc40:	2103      	movs	r1, #3
  2acc42:	f7d2 e876 	blx	27ed30 <_stack+0x1fed30>
  2acc46:	910f      	str	r1, [sp, #60]
  2acc48:	6822      	ldr	r2, [r4, #0]
  2acc4a:	19cb      	adds	r3, r1, r7
  2acc4c:	005b      	lsls	r3, r3, #1
  2acc4e:	5a9b      	ldrh	r3, [r3, r2]
  2acc50:	005a      	lsls	r2, r3, #1
  2acc52:	18d4      	adds	r4, r2, r3
  2acc54:	0064      	lsls	r4, r4, #1
  2acc56:	4444      	add	r4, r8
  2acc58:	2100      	movs	r1, #0
  2acc5a:	5e60      	ldrsh	r0, [r4, r1]
  2acc5c:	0080      	lsls	r0, r0, #2
  2acc5e:	f7d2 e898 	blx	27ed90 <_stack+0x1fed90>
  2acc62:	4680      	mov	r8, r0
  2acc64:	2202      	movs	r2, #2
  2acc66:	5ea0      	ldrsh	r0, [r4, r2]
  2acc68:	0080      	lsls	r0, r0, #2
  2acc6a:	f7d2 e892 	blx	27ed90 <_stack+0x1fed90>
  2acc6e:	9007      	str	r0, [sp, #28]
  2acc70:	2304      	movs	r3, #4
  2acc72:	5ee0      	ldrsh	r0, [r4, r3]
  2acc74:	f7d2 e88c 	blx	27ed90 <_stack+0x1fed90>
  2acc78:	1c04      	adds	r4, r0, #0
  2acc7a:	980d      	ldr	r0, [sp, #52]
  2acc7c:	4641      	mov	r1, r8
  2acc7e:	6001      	str	r1, [r0, #0]
  2acc80:	9a07      	ldr	r2, [sp, #28]
  2acc82:	6084      	str	r4, [r0, #8]
  2acc84:	4651      	mov	r1, sl
  2acc86:	6042      	str	r2, [r0, #4]
  2acc88:	980b      	ldr	r0, [sp, #44]
  2acc8a:	f7d1 ee0c 	blx	27e8a4 <_stack+0x1fe8a4>
  2acc8e:	4649      	mov	r1, r9
  2acc90:	900b      	str	r0, [sp, #44]
  2acc92:	9809      	ldr	r0, [sp, #36]
  2acc94:	f7d1 ee06 	blx	27e8a4 <_stack+0x1fe8a4>
  2acc98:	1c31      	adds	r1, r6, #0
  2acc9a:	9009      	str	r0, [sp, #36]
  2acc9c:	9806      	ldr	r0, [sp, #24]
  2acc9e:	f7d1 ee02 	blx	27e8a4 <_stack+0x1fe8a4>
  2acca2:	4651      	mov	r1, sl
  2acca4:	9006      	str	r0, [sp, #24]
  2acca6:	4640      	mov	r0, r8
  2acca8:	f7d1 edfc 	blx	27e8a4 <_stack+0x1fe8a4>
  2accac:	4649      	mov	r1, r9
  2accae:	4682      	mov	sl, r0
  2accb0:	9807      	ldr	r0, [sp, #28]
  2accb2:	f7d1 edf8 	blx	27e8a4 <_stack+0x1fe8a4>
  2accb6:	1c31      	adds	r1, r6, #0
  2accb8:	4680      	mov	r8, r0
  2accba:	1c20      	adds	r0, r4, #0
  2accbc:	f7d1 edf2 	blx	27e8a4 <_stack+0x1fe8a4>
  2accc0:	9b09      	ldr	r3, [sp, #36]
  2accc2:	1c06      	adds	r6, r0, #0
  2accc4:	2080      	movs	r0, #128
  2accc6:	0600      	lsls	r0, r0, #24
  2accc8:	1819      	adds	r1, r3, r0
  2accca:	1c30      	adds	r0, r6, #0
  2acccc:	f7d2 ea5e 	blx	27f18c <_stack+0x1ff18c>
  2accd0:	4641      	mov	r1, r8
  2accd2:	4681      	mov	r9, r0
  2accd4:	9806      	ldr	r0, [sp, #24]
  2accd6:	f7d2 ea5a 	blx	27f18c <_stack+0x1ff18c>
  2accda:	1c01      	adds	r1, r0, #0
  2accdc:	4648      	mov	r0, r9
  2accde:	f7d2 e97e 	blx	27efdc <_stack+0x1fefdc>
  2acce2:	9a06      	ldr	r2, [sp, #24]
  2acce4:	2380      	movs	r3, #128
  2acce6:	061b      	lsls	r3, r3, #24
  2acce8:	18d1      	adds	r1, r2, r3
  2accea:	903d      	str	r0, [sp, #244]
  2accec:	4650      	mov	r0, sl
  2accee:	f7d2 ea4e 	blx	27f18c <_stack+0x1ff18c>
  2accf2:	1c31      	adds	r1, r6, #0
  2accf4:	4681      	mov	r9, r0
  2accf6:	980b      	ldr	r0, [sp, #44]
  2accf8:	f7d2 ea48 	blx	27f18c <_stack+0x1ff18c>
  2accfc:	1c01      	adds	r1, r0, #0
  2accfe:	4648      	mov	r0, r9
  2acd00:	f7d2 e96c 	blx	27efdc <_stack+0x1fefdc>
  2acd04:	ac3d      	add	r4, sp, #244
  2acd06:	6060      	str	r0, [r4, #4]
  2acd08:	980b      	ldr	r0, [sp, #44]
  2acd0a:	2280      	movs	r2, #128
  2acd0c:	0612      	lsls	r2, r2, #24
  2acd0e:	1881      	adds	r1, r0, r2
  2acd10:	4640      	mov	r0, r8
  2acd12:	f7d2 ea3c 	blx	27f18c <_stack+0x1ff18c>
  2acd16:	4651      	mov	r1, sl
  2acd18:	1c06      	adds	r6, r0, #0
  2acd1a:	9809      	ldr	r0, [sp, #36]
  2acd1c:	f7d2 ea36 	blx	27f18c <_stack+0x1ff18c>
  2acd20:	1c01      	adds	r1, r0, #0
  2acd22:	1c30      	adds	r0, r6, #0
  2acd24:	f7d2 e95a 	blx	27efdc <_stack+0x1fefdc>
  2acd28:	60a0      	str	r0, [r4, #8]
  2acd2a:	1c20      	adds	r0, r4, #0
  2acd2c:	f7e3 f8a4 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2acd30:	6803      	ldr	r3, [r0, #0]
  2acd32:	9a08      	ldr	r2, [sp, #32]
  2acd34:	991d      	ldr	r1, [sp, #116]
  2acd36:	9317      	str	r3, [sp, #92]
  2acd38:	6844      	ldr	r4, [r0, #4]
  2acd3a:	6812      	ldr	r2, [r2, #0]
  2acd3c:	9418      	str	r4, [sp, #96]
  2acd3e:	6880      	ldr	r0, [r0, #8]
  2acd40:	9019      	str	r0, [sp, #100]
  2acd42:	980c      	ldr	r0, [sp, #48]
  2acd44:	6b03      	ldr	r3, [r0, #48]
  2acd46:	9206      	str	r2, [sp, #24]
  2acd48:	18c9      	adds	r1, r1, r3
  2acd4a:	9b08      	ldr	r3, [sp, #32]
  2acd4c:	4688      	mov	r8, r1
  2acd4e:	6c48      	ldr	r0, [r1, #68]
  2acd50:	1c11      	adds	r1, r2, #0
  2acd52:	685c      	ldr	r4, [r3, #4]
  2acd54:	689e      	ldr	r6, [r3, #8]
  2acd56:	f7d1 eda6 	blx	27e8a4 <_stack+0x1fe8a4>
  2acd5a:	1c01      	adds	r1, r0, #0
  2acd5c:	9817      	ldr	r0, [sp, #92]
  2acd5e:	f7d2 ea16 	blx	27f18c <_stack+0x1ff18c>
  2acd62:	4641      	mov	r1, r8
  2acd64:	4682      	mov	sl, r0
  2acd66:	6c88      	ldr	r0, [r1, #72]
  2acd68:	1c21      	adds	r1, r4, #0
  2acd6a:	f7d1 ed9c 	blx	27e8a4 <_stack+0x1fe8a4>
  2acd6e:	1c01      	adds	r1, r0, #0
  2acd70:	9818      	ldr	r0, [sp, #96]
  2acd72:	f7d2 ea0c 	blx	27f18c <_stack+0x1ff18c>
  2acd76:	1c01      	adds	r1, r0, #0
  2acd78:	4650      	mov	r0, sl
  2acd7a:	f7d2 e930 	blx	27efdc <_stack+0x1fefdc>
  2acd7e:	4642      	mov	r2, r8
  2acd80:	4682      	mov	sl, r0
  2acd82:	1c31      	adds	r1, r6, #0
  2acd84:	6cd0      	ldr	r0, [r2, #76]
  2acd86:	f7d1 ed8e 	blx	27e8a4 <_stack+0x1fe8a4>
  2acd8a:	1c01      	adds	r1, r0, #0
  2acd8c:	9819      	ldr	r0, [sp, #100]
  2acd8e:	f7d2 e9fe 	blx	27f18c <_stack+0x1ff18c>
  2acd92:	1c01      	adds	r1, r0, #0
  2acd94:	4650      	mov	r0, sl
  2acd96:	f7d2 e922 	blx	27efdc <_stack+0x1fefdc>
  2acd9a:	2100      	movs	r1, #0
  2acd9c:	f7d1 ef20 	blx	27ebe0 <_stack+0x1febe0>
  2acda0:	2800      	cmp	r0, #0
  2acda2:	d000      	beq.n	2acda6 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x2be>
  2acda4:	e216      	b.n	2ad1d4 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x6ec>
  2acda6:	980c      	ldr	r0, [sp, #48]
  2acda8:	6843      	ldr	r3, [r0, #4]
  2acdaa:	2b00      	cmp	r3, #0
  2acdac:	d01d      	beq.n	2acdea <_ZN16PhysicAttributes18AddCollisionShapesEit+0x302>
  2acdae:	6c19      	ldr	r1, [r3, #64]
  2acdb0:	6c5b      	ldr	r3, [r3, #68]
  2acdb2:	9817      	ldr	r0, [sp, #92]
  2acdb4:	4698      	mov	r8, r3
  2acdb6:	f7d2 e9ea 	blx	27f18c <_stack+0x1ff18c>
  2acdba:	4641      	mov	r1, r8
  2acdbc:	4682      	mov	sl, r0
  2acdbe:	9818      	ldr	r0, [sp, #96]
  2acdc0:	f7d2 e9e4 	blx	27f18c <_stack+0x1ff18c>
  2acdc4:	1c01      	adds	r1, r0, #0
  2acdc6:	4650      	mov	r0, sl
  2acdc8:	f7d2 e908 	blx	27efdc <_stack+0x1fefdc>
  2acdcc:	2100      	movs	r1, #0
  2acdce:	4680      	mov	r8, r0
  2acdd0:	9819      	ldr	r0, [sp, #100]
  2acdd2:	f7d2 e9dc 	blx	27f18c <_stack+0x1ff18c>
  2acdd6:	1c01      	adds	r1, r0, #0
  2acdd8:	4640      	mov	r0, r8
  2acdda:	f7d2 e900 	blx	27efdc <_stack+0x1fefdc>
  2acdde:	2100      	movs	r1, #0
  2acde0:	f7d1 ed2a 	blx	27e838 <_stack+0x1fe838>
  2acde4:	2800      	cmp	r0, #0
  2acde6:	d000      	beq.n	2acdea <_ZN16PhysicAttributes18AddCollisionShapesEit+0x302>
  2acde8:	e1f4      	b.n	2ad1d4 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x6ec>
  2acdea:	990f      	ldr	r1, [sp, #60]
  2acdec:	1c38      	adds	r0, r7, #0
  2acdee:	00ad      	lsls	r5, r5, #2
  2acdf0:	0089      	lsls	r1, r1, #2
  2acdf2:	911a      	str	r1, [sp, #104]
  2acdf4:	2103      	movs	r1, #3
  2acdf6:	f7d2 e934 	blx	27f060 <_stack+0x1ff060>
  2acdfa:	2200      	movs	r2, #0
  2acdfc:	0400      	lsls	r0, r0, #16
  2acdfe:	0bc0      	lsrs	r0, r0, #15
  2ace00:	9207      	str	r2, [sp, #28]
  2ace02:	9012      	str	r0, [sp, #72]
  2ace04:	4b2c      	ldr	r3, [pc, #176]	(2aceb8 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x3d0>)
  2ace06:	9807      	ldr	r0, [sp, #28]
  2ace08:	951b      	str	r5, [sp, #108]
  2ace0a:	9313      	str	r3, [sp, #76]
  2ace0c:	1c31      	adds	r1, r6, #0
  2ace0e:	2801      	cmp	r0, #1
  2ace10:	d075      	beq.n	2acefe <_ZN16PhysicAttributes18AddCollisionShapesEit+0x416>
  2ace12:	9a0e      	ldr	r2, [sp, #56]
  2ace14:	1c08      	adds	r0, r1, #0
  2ace16:	6853      	ldr	r3, [r2, #4]
  2ace18:	6891      	ldr	r1, [r2, #8]
  2ace1a:	6815      	ldr	r5, [r2, #0]
  2ace1c:	9309      	str	r3, [sp, #36]
  2ace1e:	f7d1 ed42 	blx	27e8a4 <_stack+0x1fe8a4>
  2ace22:	1c29      	adds	r1, r5, #0
  2ace24:	1c06      	adds	r6, r0, #0
  2ace26:	9806      	ldr	r0, [sp, #24]
  2ace28:	f7d1 ed3c 	blx	27e8a4 <_stack+0x1fe8a4>
  2ace2c:	4659      	mov	r1, fp
  2ace2e:	6008      	str	r0, [r1, #0]
  2ace30:	9909      	ldr	r1, [sp, #36]
  2ace32:	1c20      	adds	r0, r4, #0
  2ace34:	f7d1 ed36 	blx	27e8a4 <_stack+0x1fe8a4>
  2ace38:	465a      	mov	r2, fp
  2ace3a:	6050      	str	r0, [r2, #4]
  2ace3c:	9911      	ldr	r1, [sp, #68]
  2ace3e:	980a      	ldr	r0, [sp, #40]
  2ace40:	6096      	str	r6, [r2, #8]
  2ace42:	5843      	ldr	r3, [r0, r1]
  2ace44:	9913      	ldr	r1, [sp, #76]
  2ace46:	681b      	ldr	r3, [r3, #0]
  2ace48:	5842      	ldr	r2, [r0, r1]
  2ace4a:	981b      	ldr	r0, [sp, #108]
  2ace4c:	0099      	lsls	r1, r3, #2
  2ace4e:	6812      	ldr	r2, [r2, #0]
  2ace50:	588a      	ldr	r2, [r1, r2]
  2ace52:	9912      	ldr	r1, [sp, #72]
  2ace54:	5812      	ldr	r2, [r2, r0]
  2ace56:	5a52      	ldrh	r2, [r2, r1]
  2ace58:	0b52      	lsrs	r2, r2, #13
  2ace5a:	4293      	cmp	r3, r2
  2ace5c:	d040      	beq.n	2acee0 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x3f8>
  2ace5e:	9a06      	ldr	r2, [sp, #24]
  2ace60:	9410      	str	r4, [sp, #64]
  2ace62:	9506      	str	r5, [sp, #24]
  2ace64:	920f      	str	r2, [sp, #60]
  2ace66:	4915      	ldr	r1, [pc, #84]	(2acebc <_ZN16PhysicAttributes18AddCollisionShapesEit+0x3d4>)
  2ace68:	9806      	ldr	r0, [sp, #24]
  2ace6a:	f7d2 e924 	blx	27f0b4 <_stack+0x1ff0b4>
  2ace6e:	4913      	ldr	r1, [pc, #76]	(2acebc <_ZN16PhysicAttributes18AddCollisionShapesEit+0x3d4>)
  2ace70:	1c07      	adds	r7, r0, #0
  2ace72:	9809      	ldr	r0, [sp, #36]
  2ace74:	f7d2 e91e 	blx	27f0b4 <_stack+0x1ff0b4>
  2ace78:	9a0c      	ldr	r2, [sp, #48]
  2ace7a:	4680      	mov	r8, r0
  2ace7c:	6b52      	ldr	r2, [r2, #52]
  2ace7e:	4691      	mov	r9, r2
  2ace80:	2a00      	cmp	r2, #0
  2ace82:	dc00      	bgt.n	2ace86 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x39e>
  2ace84:	e1b9      	b.n	2ad1fa <_ZN16PhysicAttributes18AddCollisionShapesEit+0x712>
  2ace86:	9c0c      	ldr	r4, [sp, #48]
  2ace88:	2000      	movs	r0, #0
  2ace8a:	4682      	mov	sl, r0
  2ace8c:	6b24      	ldr	r4, [r4, #48]
  2ace8e:	940b      	str	r4, [sp, #44]
  2ace90:	1c26      	adds	r6, r4, #0
  2ace92:	2400      	movs	r4, #0
  2ace94:	e014      	b.n	2acec0 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x3d8>
  2ace96:	46c0      	nop			(mov r8, r8)
  2ace98:	003c708a 	.word	0x003c708a
  2ace9c:	00001388 	.word	0x00001388
  2acea0:	fff459bc 	.word	0xfff459bc
  2acea4:	000009ec 	.word	0x000009ec
  2acea8:	0000ffff 	.word	0x0000ffff
  2aceac:	000034bc 	.word	0x000034bc
  2aceb0:	000024c4 	.word	0x000024c4
  2aceb4:	0000250c 	.word	0x0000250c
  2aceb8:	00003640 	.word	0x00003640
  2acebc:	42c80000 	.word	0x42c80000
  2acec0:	1933      	adds	r3, r6, r4
  2acec2:	6ddd      	ldr	r5, [r3, #92]
  2acec4:	2d00      	cmp	r5, #0
  2acec6:	d048      	beq.n	2acf5a <_ZN16PhysicAttributes18AddCollisionShapesEit+0x472>
  2acec8:	1c38      	adds	r0, r7, #0
  2aceca:	6869      	ldr	r1, [r5, #4]
  2acecc:	f7d1 eb58 	blx	27e580 <_stack+0x1fe580>
  2aced0:	2800      	cmp	r0, #0
  2aced2:	d03f      	beq.n	2acf54 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x46c>
  2aced4:	4640      	mov	r0, r8
  2aced6:	68a9      	ldr	r1, [r5, #8]
  2aced8:	f7d1 eb52 	blx	27e580 <_stack+0x1fe580>
  2acedc:	2800      	cmp	r0, #0
  2acede:	d039      	beq.n	2acf54 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x46c>
  2acee0:	9907      	ldr	r1, [sp, #28]
  2acee2:	3101      	adds	r1, #1
  2acee4:	9107      	str	r1, [sp, #28]
  2acee6:	2902      	cmp	r1, #2
  2acee8:	d100      	bne.n	2aceec <_ZN16PhysicAttributes18AddCollisionShapesEit+0x404>
  2aceea:	e173      	b.n	2ad1d4 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x6ec>
  2aceec:	9a08      	ldr	r2, [sp, #32]
  2aceee:	9b08      	ldr	r3, [sp, #32]
  2acef0:	9807      	ldr	r0, [sp, #28]
  2acef2:	6812      	ldr	r2, [r2, #0]
  2acef4:	685c      	ldr	r4, [r3, #4]
  2acef6:	6899      	ldr	r1, [r3, #8]
  2acef8:	9206      	str	r2, [sp, #24]
  2acefa:	2801      	cmp	r0, #1
  2acefc:	d189      	bne.n	2ace12 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x32a>
  2acefe:	980d      	ldr	r0, [sp, #52]
  2acf00:	9b0d      	ldr	r3, [sp, #52]
  2acf02:	9a0d      	ldr	r2, [sp, #52]
  2acf04:	6840      	ldr	r0, [r0, #4]
  2acf06:	681b      	ldr	r3, [r3, #0]
  2acf08:	9010      	str	r0, [sp, #64]
  2acf0a:	6890      	ldr	r0, [r2, #8]
  2acf0c:	930f      	str	r3, [sp, #60]
  2acf0e:	f7d1 ecca 	blx	27e8a4 <_stack+0x1fe8a4>
  2acf12:	9906      	ldr	r1, [sp, #24]
  2acf14:	1c05      	adds	r5, r0, #0
  2acf16:	980f      	ldr	r0, [sp, #60]
  2acf18:	f7d1 ecc4 	blx	27e8a4 <_stack+0x1fe8a4>
  2acf1c:	465b      	mov	r3, fp
  2acf1e:	6018      	str	r0, [r3, #0]
  2acf20:	1c21      	adds	r1, r4, #0
  2acf22:	9810      	ldr	r0, [sp, #64]
  2acf24:	f7d1 ecbe 	blx	27e8a4 <_stack+0x1fe8a4>
  2acf28:	4659      	mov	r1, fp
  2acf2a:	6048      	str	r0, [r1, #4]
  2acf2c:	9a0a      	ldr	r2, [sp, #40]
  2acf2e:	9811      	ldr	r0, [sp, #68]
  2acf30:	608d      	str	r5, [r1, #8]
  2acf32:	9913      	ldr	r1, [sp, #76]
  2acf34:	5813      	ldr	r3, [r2, r0]
  2acf36:	981a      	ldr	r0, [sp, #104]
  2acf38:	5852      	ldr	r2, [r2, r1]
  2acf3a:	681b      	ldr	r3, [r3, #0]
  2acf3c:	6812      	ldr	r2, [r2, #0]
  2acf3e:	0099      	lsls	r1, r3, #2
  2acf40:	588a      	ldr	r2, [r1, r2]
  2acf42:	9912      	ldr	r1, [sp, #72]
  2acf44:	5812      	ldr	r2, [r2, r0]
  2acf46:	5a52      	ldrh	r2, [r2, r1]
  2acf48:	0b52      	lsrs	r2, r2, #13
  2acf4a:	4293      	cmp	r3, r2
  2acf4c:	d100      	bne.n	2acf50 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x468>
  2acf4e:	e141      	b.n	2ad1d4 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x6ec>
  2acf50:	9409      	str	r4, [sp, #36]
  2acf52:	e788      	b.n	2ace66 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x37e>
  2acf54:	3404      	adds	r4, #4
  2acf56:	2c30      	cmp	r4, #48
  2acf58:	d1b2      	bne.n	2acec0 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x3d8>
  2acf5a:	2101      	movs	r1, #1
  2acf5c:	448a      	add	sl, r1
  2acf5e:	36d0      	adds	r6, #208
  2acf60:	45ca      	cmp	sl, r9
  2acf62:	db96      	blt.n	2ace92 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x3aa>
  2acf64:	465a      	mov	r2, fp
  2acf66:	6813      	ldr	r3, [r2, #0]
  2acf68:	6852      	ldr	r2, [r2, #4]
  2acf6a:	2480      	movs	r4, #128
  2acf6c:	0624      	lsls	r4, r4, #24
  2acf6e:	1912      	adds	r2, r2, r4
  2acf70:	4658      	mov	r0, fp
  2acf72:	2100      	movs	r1, #0
  2acf74:	6002      	str	r2, [r0, #0]
  2acf76:	6043      	str	r3, [r0, #4]
  2acf78:	6081      	str	r1, [r0, #8]
  2acf7a:	f7e2 ff7d 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2acf7e:	9906      	ldr	r1, [sp, #24]
  2acf80:	980f      	ldr	r0, [sp, #60]
  2acf82:	f7d1 ec90 	blx	27e8a4 <_stack+0x1fe8a4>
  2acf86:	9909      	ldr	r1, [sp, #36]
  2acf88:	1c06      	adds	r6, r0, #0
  2acf8a:	9810      	ldr	r0, [sp, #64]
  2acf8c:	f7d1 ec8a 	blx	27e8a4 <_stack+0x1fe8a4>
  2acf90:	9a0c      	ldr	r2, [sp, #48]
  2acf92:	1c05      	adds	r5, r0, #0
  2acf94:	6b53      	ldr	r3, [r2, #52]
  2acf96:	2b01      	cmp	r3, #1
  2acf98:	dc00      	bgt.n	2acf9c <_ZN16PhysicAttributes18AddCollisionShapesEit+0x4b4>
  2acf9a:	e12c      	b.n	2ad1f6 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x70e>
  2acf9c:	4c9f      	ldr	r4, [pc, #636]	(2ad21c <_ZN16PhysicAttributes18AddCollisionShapesEit+0x734>)
  2acf9e:	1c31      	adds	r1, r6, #0
  2acfa0:	1c30      	adds	r0, r6, #0
  2acfa2:	f7d2 e8f4 	blx	27f18c <_stack+0x1ff18c>
  2acfa6:	1c29      	adds	r1, r5, #0
  2acfa8:	4682      	mov	sl, r0
  2acfaa:	1c28      	adds	r0, r5, #0
  2acfac:	f7d2 e8ee 	blx	27f18c <_stack+0x1ff18c>
  2acfb0:	1c01      	adds	r1, r0, #0
  2acfb2:	4650      	mov	r0, sl
  2acfb4:	f7d2 e812 	blx	27efdc <_stack+0x1fefdc>
  2acfb8:	4999      	ldr	r1, [pc, #612]	(2ad220 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x738>)
  2acfba:	f7d2 e87c 	blx	27f0b4 <_stack+0x1ff0b4>
  2acfbe:	4999      	ldr	r1, [pc, #612]	(2ad224 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x73c>)
  2acfc0:	f7d1 ec3a 	blx	27e838 <_stack+0x1fe838>
  2acfc4:	2800      	cmp	r0, #0
  2acfc6:	d08b      	beq.n	2acee0 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x3f8>
  2acfc8:	981d      	ldr	r0, [sp, #116]
  2acfca:	9b0b      	ldr	r3, [sp, #44]
  2acfcc:	465a      	mov	r2, fp
  2acfce:	6811      	ldr	r1, [r2, #0]
  2acfd0:	181b      	adds	r3, r3, r0
  2acfd2:	9817      	ldr	r0, [sp, #92]
  2acfd4:	9306      	str	r3, [sp, #24]
  2acfd6:	f7d2 e8da 	blx	27f18c <_stack+0x1ff18c>
  2acfda:	465b      	mov	r3, fp
  2acfdc:	6859      	ldr	r1, [r3, #4]
  2acfde:	4682      	mov	sl, r0
  2acfe0:	9818      	ldr	r0, [sp, #96]
  2acfe2:	f7d2 e8d4 	blx	27f18c <_stack+0x1ff18c>
  2acfe6:	1c01      	adds	r1, r0, #0
  2acfe8:	4650      	mov	r0, sl
  2acfea:	f7d1 eff8 	blx	27efdc <_stack+0x1fefdc>
  2acfee:	465a      	mov	r2, fp
  2acff0:	6891      	ldr	r1, [r2, #8]
  2acff2:	4682      	mov	sl, r0
  2acff4:	9819      	ldr	r0, [sp, #100]
  2acff6:	f7d2 e8ca 	blx	27f18c <_stack+0x1ff18c>
  2acffa:	1c01      	adds	r1, r0, #0
  2acffc:	4650      	mov	r0, sl
  2acffe:	f7d1 efee 	blx	27efdc <_stack+0x1fefdc>
  2ad002:	2100      	movs	r1, #0
  2ad004:	f7d1 ec18 	blx	27e838 <_stack+0x1fe838>
  2ad008:	2800      	cmp	r0, #0
  2ad00a:	d100      	bne.n	2ad00e <_ZN16PhysicAttributes18AddCollisionShapesEit+0x526>
  2ad00c:	e768      	b.n	2acee0 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x3f8>
  2ad00e:	2300      	movs	r3, #0
  2ad010:	46a2      	mov	sl, r4
  2ad012:	ac32      	add	r4, sp, #200
  2ad014:	2201      	movs	r2, #1
  2ad016:	6063      	str	r3, [r4, #4]
  2ad018:	60a3      	str	r3, [r4, #8]
  2ad01a:	9332      	str	r3, [sp, #200]
  2ad01c:	60e3      	str	r3, [r4, #12]
  2ad01e:	61e3      	str	r3, [r4, #28]
  2ad020:	6223      	str	r3, [r4, #32]
  2ad022:	6263      	str	r3, [r4, #36]
  2ad024:	2328      	movs	r3, #40
  2ad026:	2000      	movs	r0, #0
  2ad028:	54e2      	strb	r2, [r4, r3]
  2ad02a:	2329      	movs	r3, #41
  2ad02c:	2100      	movs	r1, #0
  2ad02e:	54e0      	strb	r0, [r4, r3]
  2ad030:	232a      	movs	r3, #42
  2ad032:	54e1      	strb	r1, [r4, r3]
  2ad034:	232b      	movs	r3, #43
  2ad036:	54e1      	strb	r1, [r4, r3]
  2ad038:	6120      	str	r0, [r4, #16]
  2ad03a:	9b0e      	ldr	r3, [sp, #56]
  2ad03c:	9808      	ldr	r0, [sp, #32]
  2ad03e:	6167      	str	r7, [r4, #20]
  2ad040:	689b      	ldr	r3, [r3, #8]
  2ad042:	6887      	ldr	r7, [r0, #8]
  2ad044:	4642      	mov	r2, r8
  2ad046:	61a2      	str	r2, [r4, #24]
  2ad048:	1c18      	adds	r0, r3, #0
  2ad04a:	1c39      	adds	r1, r7, #0
  2ad04c:	4698      	mov	r8, r3
  2ad04e:	f7d1 edc8 	blx	27ebe0 <_stack+0x1febe0>
  2ad052:	2800      	cmp	r0, #0
  2ad054:	d100      	bne.n	2ad058 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x570>
  2ad056:	e0d4      	b.n	2ad202 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x71a>
  2ad058:	2190      	movs	r1, #144
  2ad05a:	0049      	lsls	r1, r1, #1
  2ad05c:	4469      	add	r1, sp
  2ad05e:	4640      	mov	r0, r8
  2ad060:	4689      	mov	r9, r1
  2ad062:	9b0d      	ldr	r3, [sp, #52]
  2ad064:	689b      	ldr	r3, [r3, #8]
  2ad066:	1c19      	adds	r1, r3, #0
  2ad068:	9307      	str	r3, [sp, #28]
  2ad06a:	f7d1 edba 	blx	27ebe0 <_stack+0x1febe0>
  2ad06e:	2800      	cmp	r0, #0
  2ad070:	d103      	bne.n	2ad07a <_ZN16PhysicAttributes18AddCollisionShapesEit+0x592>
  2ad072:	208a      	movs	r0, #138
  2ad074:	0040      	lsls	r0, r0, #1
  2ad076:	4468      	add	r0, sp
  2ad078:	4681      	mov	r9, r0
  2ad07a:	4649      	mov	r1, r9
  2ad07c:	6809      	ldr	r1, [r1, #0]
  2ad07e:	4640      	mov	r0, r8
  2ad080:	9109      	str	r1, [sp, #36]
  2ad082:	1c39      	adds	r1, r7, #0
  2ad084:	f7d1 ebd8 	blx	27e838 <_stack+0x1fe838>
  2ad088:	2296      	movs	r2, #150
  2ad08a:	0052      	lsls	r2, r2, #1
  2ad08c:	446a      	add	r2, sp
  2ad08e:	4691      	mov	r9, r2
  2ad090:	2800      	cmp	r0, #0
  2ad092:	d004      	beq.n	2ad09e <_ZN16PhysicAttributes18AddCollisionShapesEit+0x5b6>
  2ad094:	2390      	movs	r3, #144
  2ad096:	005b      	lsls	r3, r3, #1
  2ad098:	446b      	add	r3, sp
  2ad09a:	4647      	mov	r7, r8
  2ad09c:	4699      	mov	r9, r3
  2ad09e:	9807      	ldr	r0, [sp, #28]
  2ad0a0:	1c39      	adds	r1, r7, #0
  2ad0a2:	f7d1 ed9e 	blx	27ebe0 <_stack+0x1febe0>
  2ad0a6:	2800      	cmp	r0, #0
  2ad0a8:	d103      	bne.n	2ad0b2 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x5ca>
  2ad0aa:	208a      	movs	r0, #138
  2ad0ac:	0040      	lsls	r0, r0, #1
  2ad0ae:	4468      	add	r0, sp
  2ad0b0:	4681      	mov	r9, r0
  2ad0b2:	4649      	mov	r1, r9
  2ad0b4:	6809      	ldr	r1, [r1, #0]
  2ad0b6:	4a5c      	ldr	r2, [pc, #368]	(2ad228 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x740>)
  2ad0b8:	2300      	movs	r3, #0
  2ad0ba:	4689      	mov	r9, r1
  2ad0bc:	2024      	movs	r0, #36
  2ad0be:	991f      	ldr	r1, [sp, #124]
  2ad0c0:	f7d4 fa2e 	bl	281520 <_Z11CustomAllocjPKcii>
  2ad0c4:	2701      	movs	r7, #1
  2ad0c6:	2200      	movs	r2, #0
  2ad0c8:	2300      	movs	r3, #0
  2ad0ca:	427f      	negs	r7, r7
  2ad0cc:	9200      	str	r2, [sp, #0]
  2ad0ce:	9201      	str	r2, [sp, #4]
  2ad0d0:	9302      	str	r3, [sp, #8]
  2ad0d2:	9204      	str	r2, [sp, #16]
  2ad0d4:	464b      	mov	r3, r9
  2ad0d6:	9205      	str	r2, [sp, #20]
  2ad0d8:	2100      	movs	r1, #0
  2ad0da:	9a09      	ldr	r2, [sp, #36]
  2ad0dc:	4680      	mov	r8, r0
  2ad0de:	9703      	str	r7, [sp, #12]
  2ad0e0:	f7e1 fb6c 	bl	28e7bc <_ZN13Box2DUserInfoC1EP11LevelObjectffffbPvff>
  2ad0e4:	990a      	ldr	r1, [sp, #40]
  2ad0e6:	4b51      	ldr	r3, [pc, #324]	(2ad22c <_ZN16PhysicAttributes18AddCollisionShapesEit+0x744>)
  2ad0e8:	4640      	mov	r0, r8
  2ad0ea:	6120      	str	r0, [r4, #16]
  2ad0ec:	58cb      	ldr	r3, [r1, r3]
  2ad0ee:	1c21      	adds	r1, r4, #0
  2ad0f0:	ac21      	add	r4, sp, #132
  2ad0f2:	6818      	ldr	r0, [r3, #0]
  2ad0f4:	f2bf fd9a 	bl	56cc2c <_ZN7b2World10CreateBodyEPK9b2BodyDef>
  2ad0f8:	4b4d      	ldr	r3, [pc, #308]	(2ad230 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x748>)
  2ad0fa:	4680      	mov	r8, r0
  2ad0fc:	980a      	ldr	r0, [sp, #40]
  2ad0fe:	60e3      	str	r3, [r4, #12]
  2ad100:	2300      	movs	r3, #0
  2ad102:	6123      	str	r3, [r4, #16]
  2ad104:	2300      	movs	r3, #0
  2ad106:	7623      	strb	r3, [r4, #24]
  2ad108:	4b4a      	ldr	r3, [pc, #296]	(2ad234 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x74c>)
  2ad10a:	2100      	movs	r1, #0
  2ad10c:	2200      	movs	r2, #0
  2ad10e:	58c3      	ldr	r3, [r0, r3]
  2ad110:	60a2      	str	r2, [r4, #8]
  2ad112:	465a      	mov	r2, fp
  2ad114:	3308      	adds	r3, #8
  2ad116:	9321      	str	r3, [sp, #132]
  2ad118:	6221      	str	r1, [r4, #32]
  2ad11a:	6261      	str	r1, [r4, #36]
  2ad11c:	83a7      	strh	r7, [r4, #28]
  2ad11e:	6817      	ldr	r7, [r2, #0]
  2ad120:	2080      	movs	r0, #128
  2ad122:	2301      	movs	r3, #1
  2ad124:	0600      	lsls	r0, r0, #24
  2ad126:	6063      	str	r3, [r4, #4]
  2ad128:	1839      	adds	r1, r7, r0
  2ad12a:	4650      	mov	r0, sl
  2ad12c:	f7d2 e82e 	blx	27f18c <_stack+0x1ff18c>
  2ad130:	4941      	ldr	r1, [pc, #260]	(2ad238 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x750>)
  2ad132:	f7d1 efc0 	blx	27f0b4 <_stack+0x1ff0b4>
  2ad136:	4659      	mov	r1, fp
  2ad138:	62a0      	str	r0, [r4, #40]
  2ad13a:	6849      	ldr	r1, [r1, #4]
  2ad13c:	2280      	movs	r2, #128
  2ad13e:	0612      	lsls	r2, r2, #24
  2ad140:	4689      	mov	r9, r1
  2ad142:	1c11      	adds	r1, r2, #0
  2ad144:	4449      	add	r1, r9
  2ad146:	4650      	mov	r0, sl
  2ad148:	f7d2 e820 	blx	27f18c <_stack+0x1ff18c>
  2ad14c:	493a      	ldr	r1, [pc, #232]	(2ad238 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x750>)
  2ad14e:	f7d1 efb2 	blx	27f0b4 <_stack+0x1ff0b4>
  2ad152:	1c39      	adds	r1, r7, #0
  2ad154:	62e0      	str	r0, [r4, #44]
  2ad156:	4650      	mov	r0, sl
  2ad158:	f7d2 e818 	blx	27f18c <_stack+0x1ff18c>
  2ad15c:	1c01      	adds	r1, r0, #0
  2ad15e:	1c30      	adds	r0, r6, #0
  2ad160:	f7d1 eba0 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad164:	4934      	ldr	r1, [pc, #208]	(2ad238 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x750>)
  2ad166:	f7d1 efa6 	blx	27f0b4 <_stack+0x1ff0b4>
  2ad16a:	4649      	mov	r1, r9
  2ad16c:	6320      	str	r0, [r4, #48]
  2ad16e:	4650      	mov	r0, sl
  2ad170:	f7d2 e80c 	blx	27f18c <_stack+0x1ff18c>
  2ad174:	1c01      	adds	r1, r0, #0
  2ad176:	1c28      	adds	r0, r5, #0
  2ad178:	f7d1 eb94 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad17c:	492e      	ldr	r1, [pc, #184]	(2ad238 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x750>)
  2ad17e:	f7d1 ef9a 	blx	27f0b4 <_stack+0x1ff0b4>
  2ad182:	492d      	ldr	r1, [pc, #180]	(2ad238 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x750>)
  2ad184:	6360      	str	r0, [r4, #52]
  2ad186:	1c30      	adds	r0, r6, #0
  2ad188:	f7d1 ef94 	blx	27f0b4 <_stack+0x1ff0b4>
  2ad18c:	492a      	ldr	r1, [pc, #168]	(2ad238 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x750>)
  2ad18e:	63a0      	str	r0, [r4, #56]
  2ad190:	1c28      	adds	r0, r5, #0
  2ad192:	f7d1 ef90 	blx	27f0b4 <_stack+0x1ff0b4>
  2ad196:	2304      	movs	r3, #4
  2ad198:	63e0      	str	r0, [r4, #60]
  2ad19a:	6423      	str	r3, [r4, #64]
  2ad19c:	23fe      	movs	r3, #254
  2ad19e:	980c      	ldr	r0, [sp, #48]
  2ad1a0:	059b      	lsls	r3, r3, #22
  2ad1a2:	6163      	str	r3, [r4, #20]
  2ad1a4:	2300      	movs	r3, #0
  2ad1a6:	8363      	strh	r3, [r4, #26]
  2ad1a8:	6803      	ldr	r3, [r0, #0]
  2ad1aa:	1c21      	adds	r1, r4, #0
  2ad1ac:	4640      	mov	r0, r8
  2ad1ae:	3301      	adds	r3, #1
  2ad1b0:	83e3      	strh	r3, [r4, #30]
  2ad1b2:	f2ba fc39 	bl	567a28 <_ZN6b2Body11CreateShapeEP10b2ShapeDef>
  2ad1b6:	9a06      	ldr	r2, [sp, #24]
  2ad1b8:	2300      	movs	r3, #0
  2ad1ba:	325c      	adds	r2, #92
  2ad1bc:	6811      	ldr	r1, [r2, #0]
  2ad1be:	2900      	cmp	r1, #0
  2ad1c0:	d025      	beq.n	2ad20e <_ZN16PhysicAttributes18AddCollisionShapesEit+0x726>
  2ad1c2:	3301      	adds	r3, #1
  2ad1c4:	3204      	adds	r2, #4
  2ad1c6:	2b0c      	cmp	r3, #12
  2ad1c8:	d1f8      	bne.n	2ad1bc <_ZN16PhysicAttributes18AddCollisionShapesEit+0x6d4>
  2ad1ca:	4b1c      	ldr	r3, [pc, #112]	(2ad23c <_ZN16PhysicAttributes18AddCollisionShapesEit+0x754>)
  2ad1cc:	980a      	ldr	r0, [sp, #40]
  2ad1ce:	58c3      	ldr	r3, [r0, r3]
  2ad1d0:	3308      	adds	r3, #8
  2ad1d2:	6023      	str	r3, [r4, #0]
  2ad1d4:	9c15      	ldr	r4, [sp, #84]
  2ad1d6:	9814      	ldr	r0, [sp, #80]
  2ad1d8:	991c      	ldr	r1, [sp, #112]
  2ad1da:	3401      	adds	r4, #1
  2ad1dc:	3002      	adds	r0, #2
  2ad1de:	9415      	str	r4, [sp, #84]
  2ad1e0:	9014      	str	r0, [sp, #80]
  2ad1e2:	42a1      	cmp	r1, r4
  2ad1e4:	dd00      	ble.n	2ad1e8 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x700>
  2ad1e6:	e4c3      	b.n	2acb70 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x88>
  2ad1e8:	b04d      	add	sp, #308
  2ad1ea:	bc3c      	pop	{r2, r3, r4, r5}
  2ad1ec:	4690      	mov	r8, r2
  2ad1ee:	4699      	mov	r9, r3
  2ad1f0:	46a2      	mov	sl, r4
  2ad1f2:	46ab      	mov	fp, r5
  2ad1f4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2ad1f6:	4c12      	ldr	r4, [pc, #72]	(2ad240 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x758>)
  2ad1f8:	e6d1      	b.n	2acf9e <_ZN16PhysicAttributes18AddCollisionShapesEit+0x4b6>
  2ad1fa:	9b0c      	ldr	r3, [sp, #48]
  2ad1fc:	6b1b      	ldr	r3, [r3, #48]
  2ad1fe:	930b      	str	r3, [sp, #44]
  2ad200:	e6b0      	b.n	2acf64 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x47c>
  2ad202:	2296      	movs	r2, #150
  2ad204:	0052      	lsls	r2, r2, #1
  2ad206:	446a      	add	r2, sp
  2ad208:	1c38      	adds	r0, r7, #0
  2ad20a:	4691      	mov	r9, r2
  2ad20c:	e729      	b.n	2ad062 <_ZN16PhysicAttributes18AddCollisionShapesEit+0x57a>
  2ad20e:	9906      	ldr	r1, [sp, #24]
  2ad210:	3316      	adds	r3, #22
  2ad212:	009b      	lsls	r3, r3, #2
  2ad214:	18cb      	adds	r3, r1, r3
  2ad216:	4642      	mov	r2, r8
  2ad218:	605a      	str	r2, [r3, #4]
  2ad21a:	e7d6      	b.n	2ad1ca <_ZN16PhysicAttributes18AddCollisionShapesEit+0x6e2>
  2ad21c:	43960000 	.word	0x43960000
  2ad220:	461c4000 	.word	0x461c4000
  2ad224:	39d1b717 	.word	0x39d1b717
  2ad228:	00000db4 	.word	0x00000db4
  2ad22c:	000012ac 	.word	0x000012ac
  2ad230:	3e4ccccd 	.word	0x3e4ccccd
  2ad234:	000035ac 	.word	0x000035ac
  2ad238:	42c80000 	.word	0x42c80000
  2ad23c:	000028c0 	.word	0x000028c0
  2ad240:	43480000 	.word	0x43480000
