/* _Z18GetRotationFromTriii
 * GetRotationFromTri(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65488
 * Address: 0x002afd39  Size: 0x1e0
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GetRotationFromTri; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65488
 * Status: analysis listing
 */

002afd38 <_Z18GetRotationFromTriii>:
  2afd38:	b5f0      	push	{r4, r5, r6, r7, lr}
  2afd3a:	465f      	mov	r7, fp
  2afd3c:	4656      	mov	r6, sl
  2afd3e:	464d      	mov	r5, r9
  2afd40:	4644      	mov	r4, r8
  2afd42:	b4f0      	push	{r4, r5, r6, r7}
  2afd44:	4d6f      	ldr	r5, [pc, #444]	(2aff04 <_Z18GetRotationFromTriii+0x1cc>)
  2afd46:	4b70      	ldr	r3, [pc, #448]	(2aff08 <_Z18GetRotationFromTriii+0x1d0>)
  2afd48:	0089      	lsls	r1, r1, #2
  2afd4a:	447d      	add	r5, pc
  2afd4c:	58eb      	ldr	r3, [r5, r3]
  2afd4e:	b08f      	sub	sp, #60
  2afd50:	4688      	mov	r8, r1
  2afd52:	4682      	mov	sl, r0
  2afd54:	2103      	movs	r1, #3
  2afd56:	1c10      	adds	r0, r2, #0
  2afd58:	681e      	ldr	r6, [r3, #0]
  2afd5a:	1c17      	adds	r7, r2, #0
  2afd5c:	f7ce ed4e 	blx	27e7fc <_stack+0x1fe7fc>
  2afd60:	4446      	add	r6, r8
  2afd62:	6833      	ldr	r3, [r6, #0]
  2afd64:	ac0b      	add	r4, sp, #44
  2afd66:	2203      	movs	r2, #3
  2afd68:	5c19      	ldrb	r1, [r3, r0]
  2afd6a:	2300      	movs	r3, #0
  2afd6c:	930b      	str	r3, [sp, #44]
  2afd6e:	1109      	asrs	r1, r1, #4
  2afd70:	6063      	str	r3, [r4, #4]
  2afd72:	60a3      	str	r3, [r4, #8]
  2afd74:	4011      	ands	r1, r2
  2afd76:	d100      	bne.n	2afd7a <_Z18GetRotationFromTriii+0x42>
  2afd78:	e07b      	b.n	2afe72 <_Z18GetRotationFromTriii+0x13a>
  2afd7a:	1c48      	adds	r0, r1, #1
  2afd7c:	2103      	movs	r1, #3
  2afd7e:	f7ce efd8 	blx	27ed30 <_stack+0x1fed30>
  2afd82:	4b62      	ldr	r3, [pc, #392]	(2aff0c <_Z18GetRotationFromTriii+0x1d4>)
  2afd84:	4640      	mov	r0, r8
  2afd86:	58eb      	ldr	r3, [r5, r3]
  2afd88:	681b      	ldr	r3, [r3, #0]
  2afd8a:	4699      	mov	r9, r3
  2afd8c:	4b60      	ldr	r3, [pc, #384]	(2aff10 <_Z18GetRotationFromTriii+0x1d8>)
  2afd8e:	58eb      	ldr	r3, [r5, r3]
  2afd90:	681b      	ldr	r3, [r3, #0]
  2afd92:	581d      	ldr	r5, [r3, r0]
  2afd94:	19cb      	adds	r3, r1, r7
  2afd96:	005b      	lsls	r3, r3, #1
  2afd98:	5b5b      	ldrh	r3, [r3, r5]
  2afd9a:	1c48      	adds	r0, r1, #1
  2afd9c:	2103      	movs	r1, #3
  2afd9e:	005e      	lsls	r6, r3, #1
  2afda0:	18f6      	adds	r6, r6, r3
  2afda2:	f7ce efc6 	blx	27ed30 <_stack+0x1fed30>
  2afda6:	0076      	lsls	r6, r6, #1
  2afda8:	19cf      	adds	r7, r1, r7
  2afdaa:	444e      	add	r6, r9
  2afdac:	007f      	lsls	r7, r7, #1
  2afdae:	5b7b      	ldrh	r3, [r7, r5]
  2afdb0:	2102      	movs	r1, #2
  2afdb2:	5e70      	ldrsh	r0, [r6, r1]
  2afdb4:	005d      	lsls	r5, r3, #1
  2afdb6:	0080      	lsls	r0, r0, #2
  2afdb8:	18ed      	adds	r5, r5, r3
  2afdba:	f7ce efea 	blx	27ed90 <_stack+0x1fed90>
  2afdbe:	006d      	lsls	r5, r5, #1
  2afdc0:	444d      	add	r5, r9
  2afdc2:	1c07      	adds	r7, r0, #0
  2afdc4:	2202      	movs	r2, #2
  2afdc6:	5ea8      	ldrsh	r0, [r5, r2]
  2afdc8:	0080      	lsls	r0, r0, #2
  2afdca:	f7ce efe2 	blx	27ed90 <_stack+0x1fed90>
  2afdce:	1c01      	adds	r1, r0, #0
  2afdd0:	1c38      	adds	r0, r7, #0
  2afdd2:	f7ce ed68 	blx	27e8a4 <_stack+0x1fe8a4>
  2afdd6:	1c07      	adds	r7, r0, #0
  2afdd8:	2300      	movs	r3, #0
  2afdda:	5ef0      	ldrsh	r0, [r6, r3]
  2afddc:	0080      	lsls	r0, r0, #2
  2afdde:	f7ce efd8 	blx	27ed90 <_stack+0x1fed90>
  2afde2:	1c06      	adds	r6, r0, #0
  2afde4:	2100      	movs	r1, #0
  2afde6:	5e68      	ldrsh	r0, [r5, r1]
  2afde8:	0080      	lsls	r0, r0, #2
  2afdea:	f7ce efd2 	blx	27ed90 <_stack+0x1fed90>
  2afdee:	1c01      	adds	r1, r0, #0
  2afdf0:	1c30      	adds	r0, r6, #0
  2afdf2:	f7ce ed58 	blx	27e8a4 <_stack+0x1fe8a4>
  2afdf6:	6067      	str	r7, [r4, #4]
  2afdf8:	900b      	str	r0, [sp, #44]
  2afdfa:	22fe      	movs	r2, #254
  2afdfc:	2300      	movs	r3, #0
  2afdfe:	ad04      	add	r5, sp, #16
  2afe00:	a908      	add	r1, sp, #32
  2afe02:	0592      	lsls	r2, r2, #22
  2afe04:	606b      	str	r3, [r5, #4]
  2afe06:	60ab      	str	r3, [r5, #8]
  2afe08:	60ea      	str	r2, [r5, #12]
  2afe0a:	60a3      	str	r3, [r4, #8]
  2afe0c:	9304      	str	r3, [sp, #16]
  2afe0e:	1c28      	adds	r0, r5, #0
  2afe10:	608b      	str	r3, [r1, #8]
  2afe12:	604a      	str	r2, [r1, #4]
  2afe14:	1c22      	adds	r2, r4, #0
  2afe16:	9308      	str	r3, [sp, #32]
  2afe18:	f7f8 fdae 	bl	2a8978 <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  2afe1c:	1c28      	adds	r0, r5, #0
  2afe1e:	1c21      	adds	r1, r4, #0
  2afe20:	f7f5 fe66 	bl	2a5af0 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  2afe24:	68a6      	ldr	r6, [r4, #8]
  2afe26:	2380      	movs	r3, #128
  2afe28:	061b      	lsls	r3, r3, #24
  2afe2a:	18f6      	adds	r6, r6, r3
  2afe2c:	60a6      	str	r6, [r4, #8]
  2afe2e:	980b      	ldr	r0, [sp, #44]
  2afe30:	4938      	ldr	r1, [pc, #224]	(2aff14 <_Z18GetRotationFromTriii+0x1dc>)
  2afe32:	f7cf e9ac 	blx	27f18c <_stack+0x1ff18c>
  2afe36:	4937      	ldr	r1, [pc, #220]	(2aff14 <_Z18GetRotationFromTriii+0x1dc>)
  2afe38:	1c07      	adds	r7, r0, #0
  2afe3a:	6860      	ldr	r0, [r4, #4]
  2afe3c:	f7cf e9a6 	blx	27f18c <_stack+0x1ff18c>
  2afe40:	4934      	ldr	r1, [pc, #208]	(2aff14 <_Z18GetRotationFromTriii+0x1dc>)
  2afe42:	1c04      	adds	r4, r0, #0
  2afe44:	1c30      	adds	r0, r6, #0
  2afe46:	f7cf e9a2 	blx	27f18c <_stack+0x1ff18c>
  2afe4a:	1c22      	adds	r2, r4, #0
  2afe4c:	1c03      	adds	r3, r0, #0
  2afe4e:	1c39      	adds	r1, r7, #0
  2afe50:	4668      	mov	r0, sp
  2afe52:	f7ef fd69 	bl	29f928 <_ZN6glitch4core10quaternion3setEfff>
  2afe56:	466d      	mov	r5, sp
  2afe58:	4653      	mov	r3, sl
  2afe5a:	cd07      	ldmia	r5!, {r0, r1, r2}
  2afe5c:	c307      	stmia	r3!, {r0, r1, r2}
  2afe5e:	682a      	ldr	r2, [r5, #0]
  2afe60:	601a      	str	r2, [r3, #0]
  2afe62:	b00f      	add	sp, #60
  2afe64:	4650      	mov	r0, sl
  2afe66:	bc3c      	pop	{r2, r3, r4, r5}
  2afe68:	4690      	mov	r8, r2
  2afe6a:	4699      	mov	r9, r3
  2afe6c:	46a2      	mov	sl, r4
  2afe6e:	46ab      	mov	fp, r5
  2afe70:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2afe72:	6831      	ldr	r1, [r6, #0]
  2afe74:	5c08      	ldrb	r0, [r1, r0]
  2afe76:	4010      	ands	r0, r2
  2afe78:	1e42      	subs	r2, r0, #1
  2afe7a:	4693      	mov	fp, r2
  2afe7c:	d33b      	bcc.n	2afef6 <_Z18GetRotationFromTriii+0x1be>
  2afe7e:	4b23      	ldr	r3, [pc, #140]	(2aff0c <_Z18GetRotationFromTriii+0x1d4>)
  2afe80:	4641      	mov	r1, r8
  2afe82:	58eb      	ldr	r3, [r5, r3]
  2afe84:	681b      	ldr	r3, [r3, #0]
  2afe86:	4699      	mov	r9, r3
  2afe88:	4b21      	ldr	r3, [pc, #132]	(2aff10 <_Z18GetRotationFromTriii+0x1d8>)
  2afe8a:	58eb      	ldr	r3, [r5, r3]
  2afe8c:	681b      	ldr	r3, [r3, #0]
  2afe8e:	585d      	ldr	r5, [r3, r1]
  2afe90:	2103      	movs	r1, #3
  2afe92:	f7ce ef4e 	blx	27ed30 <_stack+0x1fed30>
  2afe96:	19c9      	adds	r1, r1, r7
  2afe98:	0049      	lsls	r1, r1, #1
  2afe9a:	5b4b      	ldrh	r3, [r1, r5]
  2afe9c:	445f      	add	r7, fp
  2afe9e:	007f      	lsls	r7, r7, #1
  2afea0:	005e      	lsls	r6, r3, #1
  2afea2:	18f6      	adds	r6, r6, r3
  2afea4:	0076      	lsls	r6, r6, #1
  2afea6:	444e      	add	r6, r9
  2afea8:	5b7b      	ldrh	r3, [r7, r5]
  2afeaa:	2202      	movs	r2, #2
  2afeac:	5eb0      	ldrsh	r0, [r6, r2]
  2afeae:	005d      	lsls	r5, r3, #1
  2afeb0:	0080      	lsls	r0, r0, #2
  2afeb2:	18ed      	adds	r5, r5, r3
  2afeb4:	f7ce ef6c 	blx	27ed90 <_stack+0x1fed90>
  2afeb8:	006d      	lsls	r5, r5, #1
  2afeba:	444d      	add	r5, r9
  2afebc:	1c07      	adds	r7, r0, #0
  2afebe:	2302      	movs	r3, #2
  2afec0:	5ee8      	ldrsh	r0, [r5, r3]
  2afec2:	0080      	lsls	r0, r0, #2
  2afec4:	f7ce ef64 	blx	27ed90 <_stack+0x1fed90>
  2afec8:	1c01      	adds	r1, r0, #0
  2afeca:	1c38      	adds	r0, r7, #0
  2afecc:	f7ce ecea 	blx	27e8a4 <_stack+0x1fe8a4>
  2afed0:	1c07      	adds	r7, r0, #0
  2afed2:	2100      	movs	r1, #0
  2afed4:	5e70      	ldrsh	r0, [r6, r1]
  2afed6:	0080      	lsls	r0, r0, #2
  2afed8:	f7ce ef5a 	blx	27ed90 <_stack+0x1fed90>
  2afedc:	1c06      	adds	r6, r0, #0
  2afede:	2200      	movs	r2, #0
  2afee0:	5ea8      	ldrsh	r0, [r5, r2]
  2afee2:	0080      	lsls	r0, r0, #2
  2afee4:	f7ce ef54 	blx	27ed90 <_stack+0x1fed90>
  2afee8:	1c01      	adds	r1, r0, #0
  2afeea:	1c30      	adds	r0, r6, #0
  2afeec:	f7ce ecda 	blx	27e8a4 <_stack+0x1fe8a4>
  2afef0:	6067      	str	r7, [r4, #4]
  2afef2:	6020      	str	r0, [r4, #0]
  2afef4:	e781      	b.n	2afdfa <_Z18GetRotationFromTriii+0xc2>
  2afef6:	4650      	mov	r0, sl
  2afef8:	1c19      	adds	r1, r3, #0
  2afefa:	1c1a      	adds	r2, r3, #0
  2afefc:	f7ef fd14 	bl	29f928 <_ZN6glitch4core10quaternion3setEfff>
  2aff00:	e7af      	b.n	2afe62 <_Z18GetRotationFromTriii+0x12a>
  2aff02:	46c0      	nop			(mov r8, r8)
  2aff04:	003c3e3a 	.word	0x003c3e3a
  2aff08:	00001f88 	.word	0x00001f88
  2aff0c:	0000250c 	.word	0x0000250c
  2aff10:	000024c4 	.word	0x000024c4
  2aff14:	3c8efa35 	.word	0x3c8efa35
