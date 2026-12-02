/* _ZN11CoverObject4LoadERKN7Structs11CoverObjectE
 * CoverObject::Load(Structs::CoverObject const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47772
 * Address: 0x0031dea9  Size: 0x1d8
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CoverObject
 * Source file candidate: CoverObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47772
 * Status: analysis listing
 */

0031dea8 <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE>:
  31dea8:	b5f0      	push	{r4, r5, r6, r7, lr}
  31deaa:	465f      	mov	r7, fp
  31deac:	4656      	mov	r6, sl
  31deae:	464d      	mov	r5, r9
  31deb0:	4644      	mov	r4, r8
  31deb2:	b4f0      	push	{r4, r5, r6, r7}
  31deb4:	4a6b      	ldr	r2, [pc, #428]	(31e064 <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE+0x1bc>)
  31deb6:	b0bb      	sub	sp, #236
  31deb8:	1c06      	adds	r6, r0, #0
  31deba:	4690      	mov	r8, r2
  31debc:	2200      	movs	r2, #0
  31debe:	f784 f803 	bl	2a1ec8 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE>
  31dec2:	2301      	movs	r3, #1
  31dec4:	4699      	mov	r9, r3
  31dec6:	ac1e      	add	r4, sp, #120
  31dec8:	464a      	mov	r2, r9
  31deca:	2328      	movs	r3, #40
  31decc:	2700      	movs	r7, #0
  31dece:	54e2      	strb	r2, [r4, r3]
  31ded0:	2329      	movs	r3, #41
  31ded2:	54e7      	strb	r7, [r4, r3]
  31ded4:	6930      	ldr	r0, [r6, #16]
  31ded6:	232a      	movs	r3, #42
  31ded8:	2500      	movs	r5, #0
  31deda:	54e7      	strb	r7, [r4, r3]
  31dedc:	232b      	movs	r3, #43
  31dede:	6065      	str	r5, [r4, #4]
  31dee0:	60a5      	str	r5, [r4, #8]
  31dee2:	951e      	str	r5, [sp, #120]
  31dee4:	60e5      	str	r5, [r4, #12]
  31dee6:	6127      	str	r7, [r4, #16]
  31dee8:	6165      	str	r5, [r4, #20]
  31deea:	61a5      	str	r5, [r4, #24]
  31deec:	61e5      	str	r5, [r4, #28]
  31deee:	6225      	str	r5, [r4, #32]
  31def0:	6265      	str	r5, [r4, #36]
  31def2:	54e7      	strb	r7, [r4, r3]
  31def4:	6803      	ldr	r3, [r0, #0]
  31def6:	44f8      	add	r8, pc
  31def8:	6b1b      	ldr	r3, [r3, #48]
  31defa:	4798      	blx	r3
  31defc:	6803      	ldr	r3, [r0, #0]
  31defe:	1c31      	adds	r1, r6, #0
  31df00:	9308      	str	r3, [sp, #32]
  31df02:	6842      	ldr	r2, [r0, #4]
  31df04:	9207      	str	r2, [sp, #28]
  31df06:	68c2      	ldr	r2, [r0, #12]
  31df08:	6883      	ldr	r3, [r0, #8]
  31df0a:	920a      	str	r2, [sp, #40]
  31df0c:	469b      	mov	fp, r3
  31df0e:	6903      	ldr	r3, [r0, #16]
  31df10:	aa35      	add	r2, sp, #212
  31df12:	4692      	mov	sl, r2
  31df14:	9309      	str	r3, [sp, #36]
  31df16:	6940      	ldr	r0, [r0, #20]
  31df18:	6833      	ldr	r3, [r6, #0]
  31df1a:	9006      	str	r0, [sp, #24]
  31df1c:	6ddb      	ldr	r3, [r3, #92]
  31df1e:	1c10      	adds	r0, r2, #0
  31df20:	4798      	blx	r3
  31df22:	4653      	mov	r3, sl
  31df24:	6899      	ldr	r1, [r3, #8]
  31df26:	4658      	mov	r0, fp
  31df28:	f761 e858 	blx	27efdc <_stack+0x1fefdc>
  31df2c:	6833      	ldr	r3, [r6, #0]
  31df2e:	aa32      	add	r2, sp, #200
  31df30:	900b      	str	r0, [sp, #44]
  31df32:	4692      	mov	sl, r2
  31df34:	1c10      	adds	r0, r2, #0
  31df36:	1c31      	adds	r1, r6, #0
  31df38:	6ddb      	ldr	r3, [r3, #92]
  31df3a:	4798      	blx	r3
  31df3c:	4653      	mov	r3, sl
  31df3e:	6899      	ldr	r1, [r3, #8]
  31df40:	9806      	ldr	r0, [sp, #24]
  31df42:	f761 e84c 	blx	27efdc <_stack+0x1fefdc>
  31df46:	4948      	ldr	r1, [pc, #288]	(31e068 <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE+0x1c0>)
  31df48:	9006      	str	r0, [sp, #24]
  31df4a:	2221      	movs	r2, #33
  31df4c:	4441      	add	r1, r8
  31df4e:	2300      	movs	r3, #0
  31df50:	2024      	movs	r0, #36
  31df52:	f763 fae5 	bl	281520 <_Z11CustomAllocjPKcii>
  31df56:	2201      	movs	r2, #1
  31df58:	4253      	negs	r3, r2
  31df5a:	1c31      	adds	r1, r6, #0
  31df5c:	469a      	mov	sl, r3
  31df5e:	9303      	str	r3, [sp, #12]
  31df60:	9a0b      	ldr	r2, [sp, #44]
  31df62:	9b06      	ldr	r3, [sp, #24]
  31df64:	4683      	mov	fp, r0
  31df66:	9500      	str	r5, [sp, #0]
  31df68:	9501      	str	r5, [sp, #4]
  31df6a:	9702      	str	r7, [sp, #8]
  31df6c:	9504      	str	r5, [sp, #16]
  31df6e:	9505      	str	r5, [sp, #20]
  31df70:	f770 fc24 	bl	28e7bc <_ZN13Box2DUserInfoC1EP11LevelObjectffffbPvff>
  31df74:	4b3d      	ldr	r3, [pc, #244]	(31e06c <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE+0x1c4>)
  31df76:	465a      	mov	r2, fp
  31df78:	6122      	str	r2, [r4, #16]
  31df7a:	4642      	mov	r2, r8
  31df7c:	58d3      	ldr	r3, [r2, r3]
  31df7e:	1c21      	adds	r1, r4, #0
  31df80:	ac0d      	add	r4, sp, #52
  31df82:	6818      	ldr	r0, [r3, #0]
  31df84:	f24e fe52 	bl	56cc2c <_ZN7b2World10CreateBodyEPK9b2BodyDef>
  31df88:	4b39      	ldr	r3, [pc, #228]	(31e070 <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE+0x1c8>)
  31df8a:	4652      	mov	r2, sl
  31df8c:	83a2      	strh	r2, [r4, #28]
  31df8e:	60e3      	str	r3, [r4, #12]
  31df90:	464b      	mov	r3, r9
  31df92:	8363      	strh	r3, [r4, #26]
  31df94:	2300      	movs	r3, #0
  31df96:	7623      	strb	r3, [r4, #24]
  31df98:	4b36      	ldr	r3, [pc, #216]	(31e074 <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE+0x1cc>)
  31df9a:	4642      	mov	r2, r8
  31df9c:	62f0      	str	r0, [r6, #44]
  31df9e:	58d3      	ldr	r3, [r2, r3]
  31dfa0:	980a      	ldr	r0, [sp, #40]
  31dfa2:	4935      	ldr	r1, [pc, #212]	(31e078 <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE+0x1d0>)
  31dfa4:	3308      	adds	r3, #8
  31dfa6:	930d      	str	r3, [sp, #52]
  31dfa8:	464b      	mov	r3, r9
  31dfaa:	6063      	str	r3, [r4, #4]
  31dfac:	2304      	movs	r3, #4
  31dfae:	6423      	str	r3, [r4, #64]
  31dfb0:	60a7      	str	r7, [r4, #8]
  31dfb2:	6125      	str	r5, [r4, #16]
  31dfb4:	83e7      	strh	r7, [r4, #30]
  31dfb6:	f761 e87e 	blx	27f0b4 <_stack+0x1ff0b4>
  31dfba:	492f      	ldr	r1, [pc, #188]	(31e078 <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE+0x1d0>)
  31dfbc:	4682      	mov	sl, r0
  31dfbe:	9809      	ldr	r0, [sp, #36]
  31dfc0:	f761 e878 	blx	27f0b4 <_stack+0x1ff0b4>
  31dfc4:	4652      	mov	r2, sl
  31dfc6:	6222      	str	r2, [r4, #32]
  31dfc8:	6260      	str	r0, [r4, #36]
  31dfca:	1c07      	adds	r7, r0, #0
  31dfcc:	492a      	ldr	r1, [pc, #168]	(31e078 <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE+0x1d0>)
  31dfce:	9808      	ldr	r0, [sp, #32]
  31dfd0:	f761 e870 	blx	27f0b4 <_stack+0x1ff0b4>
  31dfd4:	62e7      	str	r7, [r4, #44]
  31dfd6:	62a0      	str	r0, [r4, #40]
  31dfd8:	4680      	mov	r8, r0
  31dfda:	4927      	ldr	r1, [pc, #156]	(31e078 <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE+0x1d0>)
  31dfdc:	9807      	ldr	r0, [sp, #28]
  31dfde:	f761 e86a 	blx	27f0b4 <_stack+0x1ff0b4>
  31dfe2:	4643      	mov	r3, r8
  31dfe4:	4652      	mov	r2, sl
  31dfe6:	6323      	str	r3, [r4, #48]
  31dfe8:	af2f      	add	r7, sp, #188
  31dfea:	23fe      	movs	r3, #254
  31dfec:	63a2      	str	r2, [r4, #56]
  31dfee:	6360      	str	r0, [r4, #52]
  31dff0:	63e0      	str	r0, [r4, #60]
  31dff2:	059b      	lsls	r3, r3, #22
  31dff4:	607d      	str	r5, [r7, #4]
  31dff6:	60bd      	str	r5, [r7, #8]
  31dff8:	6163      	str	r3, [r4, #20]
  31dffa:	6833      	ldr	r3, [r6, #0]
  31dffc:	952f      	str	r5, [sp, #188]
  31dffe:	1c30      	adds	r0, r6, #0
  31e000:	6e1b      	ldr	r3, [r3, #96]
  31e002:	4798      	blx	r3
  31e004:	1c39      	adds	r1, r7, #0
  31e006:	f787 fd73 	bl	2a5af0 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  31e00a:	6af0      	ldr	r0, [r6, #44]
  31e00c:	1c21      	adds	r1, r4, #0
  31e00e:	f249 fd0b 	bl	567a28 <_ZN6b2Body11CreateShapeEP10b2ShapeDef>
  31e012:	6af3      	ldr	r3, [r6, #44]
  31e014:	1c31      	adds	r1, r6, #0
  31e016:	a82c      	add	r0, sp, #176
  31e018:	4698      	mov	r8, r3
  31e01a:	6833      	ldr	r3, [r6, #0]
  31e01c:	ac29      	add	r4, sp, #164
  31e01e:	6ddb      	ldr	r3, [r3, #92]
  31e020:	4798      	blx	r3
  31e022:	982c      	ldr	r0, [sp, #176]
  31e024:	4914      	ldr	r1, [pc, #80]	(31e078 <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE+0x1d0>)
  31e026:	f761 e846 	blx	27f0b4 <_stack+0x1ff0b4>
  31e02a:	6833      	ldr	r3, [r6, #0]
  31e02c:	1c05      	adds	r5, r0, #0
  31e02e:	1c31      	adds	r1, r6, #0
  31e030:	6ddb      	ldr	r3, [r3, #92]
  31e032:	1c20      	adds	r0, r4, #0
  31e034:	4798      	blx	r3
  31e036:	6860      	ldr	r0, [r4, #4]
  31e038:	490f      	ldr	r1, [pc, #60]	(31e078 <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE+0x1d0>)
  31e03a:	f761 e83c 	blx	27f0b4 <_stack+0x1ff0b4>
  31e03e:	ac38      	add	r4, sp, #224
  31e040:	9538      	str	r5, [sp, #224]
  31e042:	6060      	str	r0, [r4, #4]
  31e044:	68b8      	ldr	r0, [r7, #8]
  31e046:	490d      	ldr	r1, [pc, #52]	(31e07c <_ZN11CoverObject4LoadERKN7Structs11CoverObjectE+0x1d4>)
  31e048:	f761 e8a0 	blx	27f18c <_stack+0x1ff18c>
  31e04c:	1c21      	adds	r1, r4, #0
  31e04e:	1c02      	adds	r2, r0, #0
  31e050:	4640      	mov	r0, r8
  31e052:	f249 fa87 	bl	567564 <_ZN6b2Body8SetXFormERK6b2Vec2f>
  31e056:	b03b      	add	sp, #236
  31e058:	bc3c      	pop	{r2, r3, r4, r5}
  31e05a:	4690      	mov	r8, r2
  31e05c:	4699      	mov	r9, r3
  31e05e:	46a2      	mov	sl, r4
  31e060:	46ab      	mov	fp, r5
  31e062:	bdf0      	pop	{r4, r5, r6, r7, pc}
  31e064:	00355c8e 	.word	0x00355c8e
  31e068:	fff49b30 	.word	0xfff49b30
  31e06c:	000012ac 	.word	0x000012ac
  31e070:	3e4ccccd 	.word	0x3e4ccccd
  31e074:	000035ac 	.word	0x000035ac
  31e078:	42c80000 	.word	0x42c80000
  31e07c:	bc8efa35 	.word	0xbc8efa35
