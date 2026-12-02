/* _ZN9Character10initPhysicEv
 * Character::initPhysic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54906
 * Address: 0x00310f4d  Size: 0x1e8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54906
 * Status: analysis listing
 */

00310f4c <_ZN9Character10initPhysicEv>:
  310f4c:	b5f0      	push	{r4, r5, r6, r7, lr}
  310f4e:	465f      	mov	r7, fp
  310f50:	4656      	mov	r6, sl
  310f52:	464d      	mov	r5, r9
  310f54:	4644      	mov	r4, r8
  310f56:	b4f0      	push	{r4, r5, r6, r7}
  310f58:	23aa      	movs	r3, #170
  310f5a:	00db      	lsls	r3, r3, #3
  310f5c:	4d69      	ldr	r5, [pc, #420]	(311104 <_ZN9Character10initPhysicEv+0x1b8>)
  310f5e:	58c3      	ldr	r3, [r0, r3]
  310f60:	b0a5      	sub	sp, #148
  310f62:	447d      	add	r5, pc
  310f64:	1c04      	adds	r4, r0, #0
  310f66:	2b00      	cmp	r3, #0
  310f68:	d009      	beq.n	310f7e <_ZN9Character10initPhysicEv+0x32>
  310f6a:	1c20      	adds	r0, r4, #0
  310f6c:	f7ff fdaa 	bl	310ac4 <_ZN9Character15resetCollisionsEv>
  310f70:	b025      	add	sp, #148
  310f72:	bc3c      	pop	{r2, r3, r4, r5}
  310f74:	4690      	mov	r8, r2
  310f76:	4699      	mov	r9, r3
  310f78:	46a2      	mov	sl, r4
  310f7a:	46ab      	mov	fp, r5
  310f7c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  310f7e:	6983      	ldr	r3, [r0, #24]
  310f80:	2b00      	cmp	r3, #0
  310f82:	d100      	bne.n	310f86 <_ZN9Character10initPhysicEv+0x3a>
  310f84:	e0ad      	b.n	3110e2 <_ZN9Character10initPhysicEv+0x196>
  310f86:	4860      	ldr	r0, [pc, #384]	(311108 <_ZN9Character10initPhysicEv+0x1bc>)
  310f88:	9007      	str	r0, [sp, #28]
  310f8a:	23ab      	movs	r3, #171
  310f8c:	00db      	lsls	r3, r3, #3
  310f8e:	58e3      	ldr	r3, [r4, r3]
  310f90:	2b00      	cmp	r3, #0
  310f92:	d005      	beq.n	310fa0 <_ZN9Character10initPhysicEv+0x54>
  310f94:	6999      	ldr	r1, [r3, #24]
  310f96:	69a0      	ldr	r0, [r4, #24]
  310f98:	2200      	movs	r2, #0
  310f9a:	2300      	movs	r3, #0
  310f9c:	f79c fa90 	bl	2ad4c0 <_ZN16PhysicAttributes13SetPhysicInfoERKS_ii>
  310fa0:	ae13      	add	r6, sp, #76
  310fa2:	2300      	movs	r3, #0
  310fa4:	4698      	mov	r8, r3
  310fa6:	6133      	str	r3, [r6, #16]
  310fa8:	2028      	movs	r0, #40
  310faa:	2301      	movs	r3, #1
  310fac:	4642      	mov	r2, r8
  310fae:	5433      	strb	r3, [r6, r0]
  310fb0:	2329      	movs	r3, #41
  310fb2:	54f2      	strb	r2, [r6, r3]
  310fb4:	232a      	movs	r3, #42
  310fb6:	2700      	movs	r7, #0
  310fb8:	54f2      	strb	r2, [r6, r3]
  310fba:	232b      	movs	r3, #43
  310fbc:	54f2      	strb	r2, [r6, r3]
  310fbe:	6077      	str	r7, [r6, #4]
  310fc0:	60b7      	str	r7, [r6, #8]
  310fc2:	60f7      	str	r7, [r6, #12]
  310fc4:	6177      	str	r7, [r6, #20]
  310fc6:	61b7      	str	r7, [r6, #24]
  310fc8:	61f7      	str	r7, [r6, #28]
  310fca:	6237      	str	r7, [r6, #32]
  310fcc:	6277      	str	r7, [r6, #36]
  310fce:	6823      	ldr	r3, [r4, #0]
  310fd0:	9713      	str	r7, [sp, #76]
  310fd2:	4681      	mov	r9, r0
  310fd4:	6ddb      	ldr	r3, [r3, #92]
  310fd6:	a821      	add	r0, sp, #132
  310fd8:	1c21      	adds	r1, r4, #0
  310fda:	4798      	blx	r3
  310fdc:	9821      	ldr	r0, [sp, #132]
  310fde:	494b      	ldr	r1, [pc, #300]	(31110c <_ZN9Character10initPhysicEv+0x1c0>)
  310fe0:	f76e e868 	blx	27f0b4 <_stack+0x1ff0b4>
  310fe4:	ab1e      	add	r3, sp, #120
  310fe6:	469a      	mov	sl, r3
  310fe8:	6823      	ldr	r3, [r4, #0]
  310fea:	4683      	mov	fp, r0
  310fec:	1c21      	adds	r1, r4, #0
  310fee:	6ddb      	ldr	r3, [r3, #92]
  310ff0:	4650      	mov	r0, sl
  310ff2:	4798      	blx	r3
  310ff4:	4652      	mov	r2, sl
  310ff6:	6850      	ldr	r0, [r2, #4]
  310ff8:	4944      	ldr	r1, [pc, #272]	(31110c <_ZN9Character10initPhysicEv+0x1c0>)
  310ffa:	f76e e85c 	blx	27f0b4 <_stack+0x1ff0b4>
  310ffe:	465b      	mov	r3, fp
  311000:	6173      	str	r3, [r6, #20]
  311002:	4b43      	ldr	r3, [pc, #268]	(311110 <_ZN9Character10initPhysicEv+0x1c4>)
  311004:	4642      	mov	r2, r8
  311006:	61b0      	str	r0, [r6, #24]
  311008:	58eb      	ldr	r3, [r5, r3]
  31100a:	4648      	mov	r0, r9
  31100c:	5432      	strb	r2, [r6, r0]
  31100e:	1c31      	adds	r1, r6, #0
  311010:	6818      	ldr	r0, [r3, #0]
  311012:	f25b fe0b 	bl	56cc2c <_ZN7b2World10CreateBodyEPK9b2BodyDef>
  311016:	23aa      	movs	r3, #170
  311018:	00db      	lsls	r3, r3, #3
  31101a:	50e0      	str	r0, [r4, r3]
  31101c:	a908      	add	r1, sp, #32
  31101e:	4643      	mov	r3, r8
  311020:	608b      	str	r3, [r1, #8]
  311022:	2301      	movs	r3, #1
  311024:	425b      	negs	r3, r3
  311026:	838b      	strh	r3, [r1, #28]
  311028:	2300      	movs	r3, #0
  31102a:	760b      	strb	r3, [r1, #24]
  31102c:	4b39      	ldr	r3, [pc, #228]	(311114 <_ZN9Character10initPhysicEv+0x1c8>)
  31102e:	4642      	mov	r2, r8
  311030:	604a      	str	r2, [r1, #4]
  311032:	58eb      	ldr	r3, [r5, r3]
  311034:	22fe      	movs	r2, #254
  311036:	0592      	lsls	r2, r2, #22
  311038:	3308      	adds	r3, #8
  31103a:	9308      	str	r3, [sp, #32]
  31103c:	4b36      	ldr	r3, [pc, #216]	(311118 <_ZN9Character10initPhysicEv+0x1cc>)
  31103e:	614a      	str	r2, [r1, #20]
  311040:	4640      	mov	r0, r8
  311042:	628b      	str	r3, [r1, #40]
  311044:	60cb      	str	r3, [r1, #12]
  311046:	4b35      	ldr	r3, [pc, #212]	(31111c <_ZN9Character10initPhysicEv+0x1d0>)
  311048:	83c8      	strh	r0, [r1, #30]
  31104a:	610f      	str	r7, [r1, #16]
  31104c:	58eb      	ldr	r3, [r5, r3]
  31104e:	620f      	str	r7, [r1, #32]
  311050:	624f      	str	r7, [r1, #36]
  311052:	681a      	ldr	r2, [r3, #0]
  311054:	1d13      	adds	r3, r2, #4
  311056:	1e50      	subs	r0, r2, #1
  311058:	4182      	sbcs	r2, r0
  31105a:	4252      	negs	r2, r2
  31105c:	4013      	ands	r3, r2
  31105e:	42a3      	cmp	r3, r4
  311060:	d03c      	beq.n	3110dc <_ZN9Character10initPhysicEv+0x190>
  311062:	2304      	movs	r3, #4
  311064:	834b      	strh	r3, [r1, #26]
  311066:	69a3      	ldr	r3, [r4, #24]
  311068:	466a      	mov	r2, sp
  31106a:	482d      	ldr	r0, [pc, #180]	(311120 <_ZN9Character10initPhysicEv+0x1d4>)
  31106c:	681b      	ldr	r3, [r3, #0]
  31106e:	323a      	adds	r2, #58
  311070:	8812      	ldrh	r2, [r2, #0]
  311072:	3301      	adds	r3, #1
  311074:	83cb      	strh	r3, [r1, #30]
  311076:	1823      	adds	r3, r4, r0
  311078:	801a      	strh	r2, [r3, #0]
  31107a:	4a2a      	ldr	r2, [pc, #168]	(311124 <_ZN9Character10initPhysicEv+0x1d8>)
  31107c:	3004      	adds	r0, #4
  31107e:	26aa      	movs	r6, #170
  311080:	18a3      	adds	r3, r4, r2
  311082:	aa0f      	add	r2, sp, #60
  311084:	8812      	ldrh	r2, [r2, #0]
  311086:	00f6      	lsls	r6, r6, #3
  311088:	801a      	strh	r2, [r3, #0]
  31108a:	466a      	mov	r2, sp
  31108c:	323e      	adds	r2, #62
  31108e:	8812      	ldrh	r2, [r2, #0]
  311090:	1823      	adds	r3, r4, r0
  311092:	59a0      	ldr	r0, [r4, r6]
  311094:	801a      	strh	r2, [r3, #0]
  311096:	f256 fcc7 	bl	567a28 <_ZN6b2Body11CreateShapeEP10b2ShapeDef>
  31109a:	59a0      	ldr	r0, [r4, r6]
  31109c:	f256 faf8 	bl	567690 <_ZN6b2Body17SetMassFromShapesEv>
  3110a0:	9a07      	ldr	r2, [sp, #28]
  3110a2:	2300      	movs	r3, #0
  3110a4:	2024      	movs	r0, #36
  3110a6:	18a9      	adds	r1, r5, r2
  3110a8:	4a1f      	ldr	r2, [pc, #124]	(311128 <_ZN9Character10initPhysicEv+0x1dc>)
  3110aa:	59a7      	ldr	r7, [r4, r6]
  3110ac:	f770 fa38 	bl	281520 <_Z11CustomAllocjPKcii>
  3110b0:	2200      	movs	r2, #0
  3110b2:	9202      	str	r2, [sp, #8]
  3110b4:	2201      	movs	r2, #1
  3110b6:	2300      	movs	r3, #0
  3110b8:	4252      	negs	r2, r2
  3110ba:	9203      	str	r2, [sp, #12]
  3110bc:	1c21      	adds	r1, r4, #0
  3110be:	1c1a      	adds	r2, r3, #0
  3110c0:	1c06      	adds	r6, r0, #0
  3110c2:	9300      	str	r3, [sp, #0]
  3110c4:	9301      	str	r3, [sp, #4]
  3110c6:	9304      	str	r3, [sp, #16]
  3110c8:	9305      	str	r3, [sp, #20]
  3110ca:	f77d fb77 	bl	28e7bc <_ZN13Box2DUserInfoC1EP11LevelObjectffffbPvff>
  3110ce:	2390      	movs	r3, #144
  3110d0:	50fe      	str	r6, [r7, r3]
  3110d2:	4b16      	ldr	r3, [pc, #88]	(31112c <_ZN9Character10initPhysicEv+0x1e0>)
  3110d4:	58eb      	ldr	r3, [r5, r3]
  3110d6:	3308      	adds	r3, #8
  3110d8:	9308      	str	r3, [sp, #32]
  3110da:	e746      	b.n	310f6a <_ZN9Character10initPhysicEv+0x1e>
  3110dc:	2302      	movs	r3, #2
  3110de:	834b      	strh	r3, [r1, #26]
  3110e0:	e7c1      	b.n	311066 <_ZN9Character10initPhysicEv+0x11a>
  3110e2:	4a09      	ldr	r2, [pc, #36]	(311108 <_ZN9Character10initPhysicEv+0x1bc>)
  3110e4:	2301      	movs	r3, #1
  3110e6:	2058      	movs	r0, #88
  3110e8:	18a9      	adds	r1, r5, r2
  3110ea:	9207      	str	r2, [sp, #28]
  3110ec:	4a10      	ldr	r2, [pc, #64]	(311130 <_ZN9Character10initPhysicEv+0x1e4>)
  3110ee:	f770 fa17 	bl	281520 <_Z11CustomAllocjPKcii>
  3110f2:	2101      	movs	r1, #1
  3110f4:	1c06      	adds	r6, r0, #0
  3110f6:	2200      	movs	r2, #0
  3110f8:	2301      	movs	r3, #1
  3110fa:	f797 fa79 	bl	2a85f0 <_ZN16PhysicAttributesC1EiP6b2Bodyb>
  3110fe:	61a6      	str	r6, [r4, #24]
  311100:	e743      	b.n	310f8a <_ZN9Character10initPhysicEv+0x3e>
  311102:	46c0      	nop			(mov r8, r8)
  311104:	00362c22 	.word	0x00362c22
  311108:	fff49878 	.word	0xfff49878
  31110c:	42c80000 	.word	0x42c80000
  311110:	000012ac 	.word	0x000012ac
  311114:	00002cec 	.word	0x00002cec
  311118:	3e99999a 	.word	0x3e99999a
  31111c:	00002844 	.word	0x00002844
  311120:	000004f4 	.word	0x000004f4
  311124:	000004f6 	.word	0x000004f6
  311128:	00000f73 	.word	0x00000f73
  31112c:	000028c0 	.word	0x000028c0
  311130:	00000f51 	.word	0x00000f51
