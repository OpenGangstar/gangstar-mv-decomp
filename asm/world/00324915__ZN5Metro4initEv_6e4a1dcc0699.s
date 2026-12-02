/* _ZN5Metro4initEv
 * Metro::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67589
 * Address: 0x00324915  Size: 0x34c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Metro
 * Source file candidate: Metro.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67589
 * Status: analysis listing
 */

00324914 <_ZN5Metro4initEv>:
  324914:	b5f0      	push	{r4, r5, r6, r7, lr}
  324916:	465f      	mov	r7, fp
  324918:	4656      	mov	r6, sl
  32491a:	464d      	mov	r5, r9
  32491c:	4644      	mov	r4, r8
  32491e:	b4f0      	push	{r4, r5, r6, r7}
  324920:	b0cf      	sub	sp, #316
  324922:	a932      	add	r1, sp, #200
  324924:	2600      	movs	r6, #0
  324926:	2329      	movs	r3, #41
  324928:	54ce      	strb	r6, [r1, r3]
  32492a:	4ac3      	ldr	r2, [pc, #780]	(324c38 <_ZN5Metro4initEv+0x324>)
  32492c:	232a      	movs	r3, #42
  32492e:	54ce      	strb	r6, [r1, r3]
  324930:	232b      	movs	r3, #43
  324932:	54ce      	strb	r6, [r1, r3]
  324934:	2328      	movs	r3, #40
  324936:	54ce      	strb	r6, [r1, r3]
  324938:	4691      	mov	r9, r2
  32493a:	4bc0      	ldr	r3, [pc, #768]	(324c3c <_ZN5Metro4initEv+0x328>)
  32493c:	44f9      	add	r9, pc
  32493e:	464f      	mov	r7, r9
  324940:	58fb      	ldr	r3, [r7, r3]
  324942:	2500      	movs	r5, #0
  324944:	1c04      	adds	r4, r0, #0
  324946:	610e      	str	r6, [r1, #16]
  324948:	604d      	str	r5, [r1, #4]
  32494a:	608d      	str	r5, [r1, #8]
  32494c:	60cd      	str	r5, [r1, #12]
  32494e:	614d      	str	r5, [r1, #20]
  324950:	618d      	str	r5, [r1, #24]
  324952:	61cd      	str	r5, [r1, #28]
  324954:	620d      	str	r5, [r1, #32]
  324956:	624d      	str	r5, [r1, #36]
  324958:	6818      	ldr	r0, [r3, #0]
  32495a:	9532      	str	r5, [sp, #200]
  32495c:	f248 f966 	bl	56cc2c <_ZN7b2World10CreateBodyEPK9b2BodyDef>
  324960:	2290      	movs	r2, #144
  324962:	62e0      	str	r0, [r4, #44]
  324964:	5086      	str	r6, [r0, r2]
  324966:	6920      	ldr	r0, [r4, #16]
  324968:	6803      	ldr	r3, [r0, #0]
  32496a:	6b1b      	ldr	r3, [r3, #48]
  32496c:	4798      	blx	r3
  32496e:	6803      	ldr	r3, [r0, #0]
  324970:	9308      	str	r3, [sp, #32]
  324972:	6847      	ldr	r7, [r0, #4]
  324974:	9707      	str	r7, [sp, #28]
  324976:	af49      	add	r7, sp, #292
  324978:	68c2      	ldr	r2, [r0, #12]
  32497a:	60bd      	str	r5, [r7, #8]
  32497c:	6900      	ldr	r0, [r0, #16]
  32497e:	607d      	str	r5, [r7, #4]
  324980:	6823      	ldr	r3, [r4, #0]
  324982:	9549      	str	r5, [sp, #292]
  324984:	4682      	mov	sl, r0
  324986:	6e1b      	ldr	r3, [r3, #96]
  324988:	1c20      	adds	r0, r4, #0
  32498a:	4690      	mov	r8, r2
  32498c:	4798      	blx	r3
  32498e:	1c39      	adds	r1, r7, #0
  324990:	f781 f8ae 	bl	2a5af0 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  324994:	9b49      	ldr	r3, [sp, #292]
  324996:	1c21      	adds	r1, r4, #0
  324998:	64a3      	str	r3, [r4, #72]
  32499a:	687b      	ldr	r3, [r7, #4]
  32499c:	64e3      	str	r3, [r4, #76]
  32499e:	68bb      	ldr	r3, [r7, #8]
  3249a0:	af46      	add	r7, sp, #280
  3249a2:	1c38      	adds	r0, r7, #0
  3249a4:	6523      	str	r3, [r4, #80]
  3249a6:	6823      	ldr	r3, [r4, #0]
  3249a8:	6ddb      	ldr	r3, [r3, #92]
  3249aa:	4798      	blx	r3
  3249ac:	9946      	ldr	r1, [sp, #280]
  3249ae:	4640      	mov	r0, r8
  3249b0:	f759 ef78 	blx	27e8a4 <_stack+0x1fe8a4>
  3249b4:	6879      	ldr	r1, [r7, #4]
  3249b6:	4680      	mov	r8, r0
  3249b8:	4650      	mov	r0, sl
  3249ba:	f759 ef74 	blx	27e8a4 <_stack+0x1fe8a4>
  3249be:	6823      	ldr	r3, [r4, #0]
  3249c0:	af43      	add	r7, sp, #268
  3249c2:	4683      	mov	fp, r0
  3249c4:	6ddb      	ldr	r3, [r3, #92]
  3249c6:	1c38      	adds	r0, r7, #0
  3249c8:	1c21      	adds	r1, r4, #0
  3249ca:	4798      	blx	r3
  3249cc:	9943      	ldr	r1, [sp, #268]
  3249ce:	9808      	ldr	r0, [sp, #32]
  3249d0:	f759 ef68 	blx	27e8a4 <_stack+0x1fe8a4>
  3249d4:	6879      	ldr	r1, [r7, #4]
  3249d6:	4682      	mov	sl, r0
  3249d8:	9807      	ldr	r0, [sp, #28]
  3249da:	f759 ef64 	blx	27e8a4 <_stack+0x1fe8a4>
  3249de:	1c07      	adds	r7, r0, #0
  3249e0:	1c39      	adds	r1, r7, #0
  3249e2:	4658      	mov	r0, fp
  3249e4:	f759 ef5e 	blx	27e8a4 <_stack+0x1fe8a4>
  3249e8:	4651      	mov	r1, sl
  3249ea:	6420      	str	r0, [r4, #64]
  3249ec:	4640      	mov	r0, r8
  3249ee:	f759 ef5a 	blx	27e8a4 <_stack+0x1fe8a4>
  3249f2:	4993      	ldr	r1, [pc, #588]	(324c40 <_ZN5Metro4initEv+0x32c>)
  3249f4:	6460      	str	r0, [r4, #68]
  3249f6:	4640      	mov	r0, r8
  3249f8:	f75a eb5c 	blx	27f0b4 <_stack+0x1ff0b4>
  3249fc:	4990      	ldr	r1, [pc, #576]	(324c40 <_ZN5Metro4initEv+0x32c>)
  3249fe:	4682      	mov	sl, r0
  324a00:	1c38      	adds	r0, r7, #0
  324a02:	f75a eb58 	blx	27f0b4 <_stack+0x1ff0b4>
  324a06:	1c01      	adds	r1, r0, #0
  324a08:	4650      	mov	r0, sl
  324a0a:	f75a eae8 	blx	27efdc <_stack+0x1fefdc>
  324a0e:	498c      	ldr	r1, [pc, #560]	(324c40 <_ZN5Metro4initEv+0x32c>)
  324a10:	9007      	str	r0, [sp, #28]
  324a12:	4658      	mov	r0, fp
  324a14:	f75a eb4e 	blx	27f0b4 <_stack+0x1ff0b4>
  324a18:	4651      	mov	r1, sl
  324a1a:	f759 ef44 	blx	27e8a4 <_stack+0x1fe8a4>
  324a1e:	2301      	movs	r3, #1
  324a20:	425b      	negs	r3, r3
  324a22:	9308      	str	r3, [sp, #32]
  324a24:	466f      	mov	r7, sp
  324a26:	2220      	movs	r2, #32
  324a28:	5bd7      	ldrh	r7, [r2, r7]
  324a2a:	4b86      	ldr	r3, [pc, #536]	(324c44 <_ZN5Metro4initEv+0x330>)
  324a2c:	a90b      	add	r1, sp, #44
  324a2e:	838f      	strh	r7, [r1, #28]
  324a30:	464f      	mov	r7, r9
  324a32:	58fb      	ldr	r3, [r7, r3]
  324a34:	2200      	movs	r2, #0
  324a36:	760a      	strb	r2, [r1, #24]
  324a38:	3308      	adds	r3, #8
  324a3a:	930b      	str	r3, [sp, #44]
  324a3c:	2280      	movs	r2, #128
  324a3e:	2301      	movs	r3, #1
  324a40:	604b      	str	r3, [r1, #4]
  324a42:	0612      	lsls	r2, r2, #24
  324a44:	2304      	movs	r3, #4
  324a46:	640b      	str	r3, [r1, #64]
  324a48:	1c13      	adds	r3, r2, #0
  324a4a:	4453      	add	r3, sl
  324a4c:	620b      	str	r3, [r1, #32]
  324a4e:	9f07      	ldr	r7, [sp, #28]
  324a50:	4683      	mov	fp, r0
  324a52:	4652      	mov	r2, sl
  324a54:	487c      	ldr	r0, [pc, #496]	(324c48 <_ZN5Metro4initEv+0x334>)
  324a56:	628a      	str	r2, [r1, #40]
  324a58:	630a      	str	r2, [r1, #48]
  324a5a:	22fe      	movs	r2, #254
  324a5c:	624f      	str	r7, [r1, #36]
  324a5e:	62cf      	str	r7, [r1, #44]
  324a60:	0592      	lsls	r2, r2, #22
  324a62:	465f      	mov	r7, fp
  324a64:	608e      	str	r6, [r1, #8]
  324a66:	83ce      	strh	r6, [r1, #30]
  324a68:	60c8      	str	r0, [r1, #12]
  324a6a:	610d      	str	r5, [r1, #16]
  324a6c:	634f      	str	r7, [r1, #52]
  324a6e:	638b      	str	r3, [r1, #56]
  324a70:	63cf      	str	r7, [r1, #60]
  324a72:	614a      	str	r2, [r1, #20]
  324a74:	4a75      	ldr	r2, [pc, #468]	(324c4c <_ZN5Metro4initEv+0x338>)
  324a76:	2708      	movs	r7, #8
  324a78:	834f      	strh	r7, [r1, #26]
  324a7a:	2300      	movs	r3, #0
  324a7c:	af27      	add	r7, sp, #156
  324a7e:	763b      	strb	r3, [r7, #24]
  324a80:	4694      	mov	ip, r2
  324a82:	464b      	mov	r3, r9
  324a84:	4463      	add	r3, ip
  324a86:	681b      	ldr	r3, [r3, #0]
  324a88:	60be      	str	r6, [r7, #8]
  324a8a:	607e      	str	r6, [r7, #4]
  324a8c:	1c1a      	adds	r2, r3, #0
  324a8e:	3208      	adds	r2, #8
  324a90:	9209      	str	r2, [sp, #36]
  324a92:	9227      	str	r2, [sp, #156]
  324a94:	2246      	movs	r2, #70
  324a96:	446a      	add	r2, sp
  324a98:	23fe      	movs	r3, #254
  324a9a:	8812      	ldrh	r2, [r2, #0]
  324a9c:	059b      	lsls	r3, r3, #22
  324a9e:	617b      	str	r3, [r7, #20]
  324aa0:	23b6      	movs	r3, #182
  324aa2:	446b      	add	r3, sp
  324aa4:	801a      	strh	r2, [r3, #0]
  324aa6:	ab2e      	add	r3, sp, #184
  324aa8:	aa12      	add	r2, sp, #72
  324aaa:	4698      	mov	r8, r3
  324aac:	8813      	ldrh	r3, [r2, #0]
  324aae:	4642      	mov	r2, r8
  324ab0:	60f8      	str	r0, [r7, #12]
  324ab2:	8013      	strh	r3, [r2, #0]
  324ab4:	22ba      	movs	r2, #186
  324ab6:	234a      	movs	r3, #74
  324ab8:	446a      	add	r2, sp
  324aba:	446b      	add	r3, sp
  324abc:	4690      	mov	r8, r2
  324abe:	881a      	ldrh	r2, [r3, #0]
  324ac0:	4643      	mov	r3, r8
  324ac2:	613d      	str	r5, [r7, #16]
  324ac4:	4694      	mov	ip, r2
  324ac6:	801a      	strh	r2, [r3, #0]
  324ac8:	4653      	mov	r3, sl
  324aca:	465a      	mov	r2, fp
  324acc:	62bb      	str	r3, [r7, #40]
  324ace:	627a      	str	r2, [r7, #36]
  324ad0:	ab1c      	add	r3, sp, #112
  324ad2:	2200      	movs	r2, #0
  324ad4:	4698      	mov	r8, r3
  324ad6:	609e      	str	r6, [r3, #8]
  324ad8:	60d8      	str	r0, [r3, #12]
  324ada:	611d      	str	r5, [r3, #16]
  324adc:	761a      	strb	r2, [r3, #24]
  324ade:	9b09      	ldr	r3, [sp, #36]
  324ae0:	4642      	mov	r2, r8
  324ae2:	6056      	str	r6, [r2, #4]
  324ae4:	931c      	str	r3, [sp, #112]
  324ae6:	23fe      	movs	r3, #254
  324ae8:	059b      	lsls	r3, r3, #22
  324aea:	6153      	str	r3, [r2, #20]
  324aec:	3a2a      	subs	r2, #42
  324aee:	8812      	ldrh	r2, [r2, #0]
  324af0:	466b      	mov	r3, sp
  324af2:	338a      	adds	r3, #138
  324af4:	801a      	strh	r2, [r3, #0]
  324af6:	aa12      	add	r2, sp, #72
  324af8:	8812      	ldrh	r2, [r2, #0]
  324afa:	ab23      	add	r3, sp, #140
  324afc:	623d      	str	r5, [r7, #32]
  324afe:	801a      	strh	r2, [r3, #0]
  324b00:	4662      	mov	r2, ip
  324b02:	3302      	adds	r3, #2
  324b04:	801a      	strh	r2, [r3, #0]
  324b06:	4643      	mov	r3, r8
  324b08:	4652      	mov	r2, sl
  324b0a:	629a      	str	r2, [r3, #40]
  324b0c:	9a07      	ldr	r2, [sp, #28]
  324b0e:	621d      	str	r5, [r3, #32]
  324b10:	625a      	str	r2, [r3, #36]
  324b12:	6ae0      	ldr	r0, [r4, #44]
  324b14:	f242 ff88 	bl	567a28 <_ZN6b2Body11CreateShapeEP10b2ShapeDef>
  324b18:	1c39      	adds	r1, r7, #0
  324b1a:	6ae0      	ldr	r0, [r4, #44]
  324b1c:	f242 ff84 	bl	567a28 <_ZN6b2Body11CreateShapeEP10b2ShapeDef>
  324b20:	4641      	mov	r1, r8
  324b22:	6ae0      	ldr	r0, [r4, #44]
  324b24:	f242 ff80 	bl	567a28 <_ZN6b2Body11CreateShapeEP10b2ShapeDef>
  324b28:	6ae3      	ldr	r3, [r4, #44]
  324b2a:	a840      	add	r0, sp, #256
  324b2c:	1c21      	adds	r1, r4, #0
  324b2e:	9309      	str	r3, [sp, #36]
  324b30:	6823      	ldr	r3, [r4, #0]
  324b32:	af3d      	add	r7, sp, #244
  324b34:	6ddb      	ldr	r3, [r3, #92]
  324b36:	4798      	blx	r3
  324b38:	9840      	ldr	r0, [sp, #256]
  324b3a:	4941      	ldr	r1, [pc, #260]	(324c40 <_ZN5Metro4initEv+0x32c>)
  324b3c:	f75a eaba 	blx	27f0b4 <_stack+0x1ff0b4>
  324b40:	6823      	ldr	r3, [r4, #0]
  324b42:	4680      	mov	r8, r0
  324b44:	1c21      	adds	r1, r4, #0
  324b46:	6ddb      	ldr	r3, [r3, #92]
  324b48:	1c38      	adds	r0, r7, #0
  324b4a:	4798      	blx	r3
  324b4c:	6878      	ldr	r0, [r7, #4]
  324b4e:	493c      	ldr	r1, [pc, #240]	(324c40 <_ZN5Metro4initEv+0x32c>)
  324b50:	f75a eab0 	blx	27f0b4 <_stack+0x1ff0b4>
  324b54:	af4c      	add	r7, sp, #304
  324b56:	6078      	str	r0, [r7, #4]
  324b58:	4642      	mov	r2, r8
  324b5a:	6d20      	ldr	r0, [r4, #80]
  324b5c:	493c      	ldr	r1, [pc, #240]	(324c50 <_ZN5Metro4initEv+0x33c>)
  324b5e:	924c      	str	r2, [sp, #304]
  324b60:	f75a eb14 	blx	27f18c <_stack+0x1ff18c>
  324b64:	1c39      	adds	r1, r7, #0
  324b66:	1c02      	adds	r2, r0, #0
  324b68:	9809      	ldr	r0, [sp, #36]
  324b6a:	f242 fcfb 	bl	567564 <_ZN6b2Body8SetXFormERK6b2Vec2f>
  324b6e:	6ae0      	ldr	r0, [r4, #44]
  324b70:	f242 fd8e 	bl	567690 <_ZN6b2Body17SetMassFromShapesEv>
  324b74:	4651      	mov	r1, sl
  324b76:	4650      	mov	r0, sl
  324b78:	f75a ea30 	blx	27efdc <_stack+0x1fefdc>
  324b7c:	9907      	ldr	r1, [sp, #28]
  324b7e:	4680      	mov	r8, r0
  324b80:	4658      	mov	r0, fp
  324b82:	f759 ee90 	blx	27e8a4 <_stack+0x1fe8a4>
  324b86:	1c01      	adds	r1, r0, #0
  324b88:	4640      	mov	r0, r8
  324b8a:	f75a ea28 	blx	27efdc <_stack+0x1fefdc>
  324b8e:	4651      	mov	r1, sl
  324b90:	1c07      	adds	r7, r0, #0
  324b92:	4640      	mov	r0, r8
  324b94:	f75a eafa 	blx	27f18c <_stack+0x1ff18c>
  324b98:	1c01      	adds	r1, r0, #0
  324b9a:	f75a ea20 	blx	27efdc <_stack+0x1fefdc>
  324b9e:	1c39      	adds	r1, r7, #0
  324ba0:	4680      	mov	r8, r0
  324ba2:	1c38      	adds	r0, r7, #0
  324ba4:	f75a eaf2 	blx	27f18c <_stack+0x1ff18c>
  324ba8:	1c01      	adds	r1, r0, #0
  324baa:	4640      	mov	r0, r8
  324bac:	f75a ea16 	blx	27efdc <_stack+0x1fefdc>
  324bb0:	4928      	ldr	r1, [pc, #160]	(324c54 <_ZN5Metro4initEv+0x340>)
  324bb2:	f75a eaec 	blx	27f18c <_stack+0x1ff18c>
  324bb6:	4928      	ldr	r1, [pc, #160]	(324c58 <_ZN5Metro4initEv+0x344>)
  324bb8:	f75a ea7c 	blx	27f0b4 <_stack+0x1ff0b4>
  324bbc:	4b25      	ldr	r3, [pc, #148]	(324c54 <_ZN5Metro4initEv+0x340>)
  324bbe:	1c21      	adds	r1, r4, #0
  324bc0:	63e0      	str	r0, [r4, #60]
  324bc2:	6365      	str	r5, [r4, #52]
  324bc4:	63a5      	str	r5, [r4, #56]
  324bc6:	6323      	str	r3, [r4, #48]
  324bc8:	6ae0      	ldr	r0, [r4, #44]
  324bca:	3130      	adds	r1, #48
  324bcc:	f242 fe64 	bl	567898 <_ZN6b2Body7SetMassEPK10b2MassData>
  324bd0:	6ae3      	ldr	r3, [r4, #44]
  324bd2:	2299      	movs	r2, #153
  324bd4:	2024      	movs	r0, #36
  324bd6:	4698      	mov	r8, r3
  324bd8:	4b20      	ldr	r3, [pc, #128]	(324c5c <_ZN5Metro4initEv+0x348>)
  324bda:	4499      	add	r9, r3
  324bdc:	4649      	mov	r1, r9
  324bde:	2300      	movs	r3, #0
  324be0:	f75c fc9e 	bl	281520 <_Z11CustomAllocjPKcii>
  324be4:	9a08      	ldr	r2, [sp, #32]
  324be6:	1c2b      	adds	r3, r5, #0
  324be8:	1c21      	adds	r1, r4, #0
  324bea:	9203      	str	r2, [sp, #12]
  324bec:	1c2a      	adds	r2, r5, #0
  324bee:	1c07      	adds	r7, r0, #0
  324bf0:	9602      	str	r6, [sp, #8]
  324bf2:	9500      	str	r5, [sp, #0]
  324bf4:	9501      	str	r5, [sp, #4]
  324bf6:	9504      	str	r5, [sp, #16]
  324bf8:	9505      	str	r5, [sp, #20]
  324bfa:	f769 fddf 	bl	28e7bc <_ZN13Box2DUserInfoC1EP11LevelObjectffffbPvff>
  324bfe:	4643      	mov	r3, r8
  324c00:	2290      	movs	r2, #144
  324c02:	509f      	str	r7, [r3, r2]
  324c04:	4649      	mov	r1, r9
  324c06:	229b      	movs	r2, #155
  324c08:	2301      	movs	r3, #1
  324c0a:	2058      	movs	r0, #88
  324c0c:	f75c fc88 	bl	281520 <_Z11CustomAllocjPKcii>
  324c10:	2301      	movs	r3, #1
  324c12:	1c05      	adds	r5, r0, #0
  324c14:	6ae2      	ldr	r2, [r4, #44]
  324c16:	2101      	movs	r1, #1
  324c18:	f783 fcea 	bl	2a85f0 <_ZN16PhysicAttributesC1EiP6b2Bodyb>
  324c1c:	61a5      	str	r5, [r4, #24]
  324c1e:	1c28      	adds	r0, r5, #0
  324c20:	2100      	movs	r1, #0
  324c22:	2200      	movs	r2, #0
  324c24:	f77e fe0c 	bl	2a3840 <_ZN16PhysicAttributes13SetIsOnGroundEib>
  324c28:	b04f      	add	sp, #316
  324c2a:	bc3c      	pop	{r2, r3, r4, r5}
  324c2c:	4690      	mov	r8, r2
  324c2e:	4699      	mov	r9, r3
  324c30:	46a2      	mov	sl, r4
  324c32:	46ab      	mov	fp, r5
  324c34:	bdf0      	pop	{r4, r5, r6, r7, pc}
  324c36:	46c0      	nop			(mov r8, r8)
  324c38:	0034f248 	.word	0x0034f248
  324c3c:	000012ac 	.word	0x000012ac
  324c40:	42c80000 	.word	0x42c80000
  324c44:	000035ac 	.word	0x000035ac
  324c48:	3e4ccccd 	.word	0x3e4ccccd
  324c4c:	00002cec 	.word	0x00002cec
  324c50:	bc8efa35 	.word	0xbc8efa35
  324c54:	461c4000 	.word	0x461c4000
  324c58:	41400000 	.word	0x41400000
  324c5c:	fff4a180 	.word	0xfff4a180
