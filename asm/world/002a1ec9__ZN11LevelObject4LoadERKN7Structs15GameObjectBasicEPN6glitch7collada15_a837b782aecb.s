/* _ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE
 * LevelObject::Load(Structs::GameObjectBasic const&, glitch::collada::CColladaFactory*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60953
 * Address: 0x002a1ec9  Size: 0x270
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60953
 * Status: analysis listing
 */

002a1ec8 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE>:
  2a1ec8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a1eca:	465f      	mov	r7, fp
  2a1ecc:	4656      	mov	r6, sl
  2a1ece:	464d      	mov	r5, r9
  2a1ed0:	4644      	mov	r4, r8
  2a1ed2:	b4f0      	push	{r4, r5, r6, r7}
  2a1ed4:	684b      	ldr	r3, [r1, #4]
  2a1ed6:	1c04      	adds	r4, r0, #0
  2a1ed8:	b091      	sub	sp, #68
  2a1eda:	61c3      	str	r3, [r0, #28]
  2a1edc:	1c0d      	adds	r5, r1, #0
  2a1ede:	68c9      	ldr	r1, [r1, #12]
  2a1ee0:	f7fd fb5c 	bl	29f59c <_ZN11LevelObject15setFrameActionsEi>
  2a1ee4:	6969      	ldr	r1, [r5, #20]
  2a1ee6:	1c20      	adds	r0, r4, #0
  2a1ee8:	f7fd fb2c 	bl	29f544 <_ZN11LevelObject10setMapIconEi>
  2a1eec:	68ab      	ldr	r3, [r5, #8]
  2a1eee:	1c20      	adds	r0, r4, #0
  2a1ef0:	4e8a      	ldr	r6, [pc, #552]	(2a211c <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x254>)
  2a1ef2:	80a3      	strh	r3, [r4, #4]
  2a1ef4:	f7ff fed4 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  2a1ef8:	2324      	movs	r3, #36
  2a1efa:	54e0      	strb	r0, [r4, r3]
  2a1efc:	69a8      	ldr	r0, [r5, #24]
  2a1efe:	f038 fae7 	bl	2da4d0 <_Z18GetFactoryFromNamePKc>
  2a1f02:	447e      	add	r6, pc
  2a1f04:	4680      	mov	r8, r0
  2a1f06:	f7e3 fc8b 	bl	285820 <_ZN13CLightFactory11getInstanceEv>
  2a1f0a:	4580      	cmp	r8, r0
  2a1f0c:	d100      	bne.n	2a1f10 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x48>
  2a1f0e:	e0d5      	b.n	2a20bc <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x1f4>
  2a1f10:	4883      	ldr	r0, [pc, #524]	(2a2120 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x258>)
  2a1f12:	2724      	movs	r7, #36
  2a1f14:	5de3      	ldrb	r3, [r4, r7]
  2a1f16:	5832      	ldr	r2, [r6, r0]
  2a1f18:	4682      	mov	sl, r0
  2a1f1a:	56d1      	ldrsb	r1, [r2, r3]
  2a1f1c:	3101      	adds	r1, #1
  2a1f1e:	d100      	bne.n	2a1f22 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x5a>
  2a1f20:	e0ba      	b.n	2a2098 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x1d0>
  2a1f22:	69a8      	ldr	r0, [r5, #24]
  2a1f24:	2300      	movs	r3, #0
  2a1f26:	56c3      	ldrsb	r3, [r0, r3]
  2a1f28:	2b00      	cmp	r3, #0
  2a1f2a:	d018      	beq.n	2a1f5e <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x96>
  2a1f2c:	69eb      	ldr	r3, [r5, #28]
  2a1f2e:	781b      	ldrb	r3, [r3, #0]
  2a1f30:	061b      	lsls	r3, r3, #24
  2a1f32:	161b      	asrs	r3, r3, #24
  2a1f34:	2b00      	cmp	r3, #0
  2a1f36:	d000      	beq.n	2a1f3a <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x72>
  2a1f38:	e0a2      	b.n	2a2080 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x1b8>
  2a1f3a:	88a3      	ldrh	r3, [r4, #4]
  2a1f3c:	0559      	lsls	r1, r3, #21
  2a1f3e:	d400      	bmi.n	2a1f42 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x7a>
  2a1f40:	e08d      	b.n	2a205e <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x196>
  2a1f42:	f011 fcf1 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  2a1f46:	2324      	movs	r3, #36
  2a1f48:	5ce7      	ldrb	r7, [r4, r3]
  2a1f4a:	4b76      	ldr	r3, [pc, #472]	(2a2124 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x25c>)
  2a1f4c:	69a9      	ldr	r1, [r5, #24]
  2a1f4e:	58f3      	ldr	r3, [r6, r3]
  2a1f50:	5dda      	ldrb	r2, [r3, r7]
  2a1f52:	4643      	mov	r3, r8
  2a1f54:	f012 f980 	bl	2b4258 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  2a1f58:	4b73      	ldr	r3, [pc, #460]	(2a2128 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x260>)
  2a1f5a:	58f3      	ldr	r3, [r6, r3]
  2a1f5c:	55d8      	strb	r0, [r3, r7]
  2a1f5e:	69e8      	ldr	r0, [r5, #28]
  2a1f60:	2800      	cmp	r0, #0
  2a1f62:	d001      	beq.n	2a1f68 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0xa0>
  2a1f64:	f7df fa58 	bl	281418 <_ZdaPv>
  2a1f68:	6823      	ldr	r3, [r4, #0]
  2a1f6a:	6aa8      	ldr	r0, [r5, #40]
  2a1f6c:	af0d      	add	r7, sp, #52
  2a1f6e:	6edb      	ldr	r3, [r3, #108]
  2a1f70:	9301      	str	r3, [sp, #4]
  2a1f72:	f7dc ef0e 	blx	27ed90 <_stack+0x1fed90>
  2a1f76:	4681      	mov	r9, r0
  2a1f78:	6ae8      	ldr	r0, [r5, #44]
  2a1f7a:	f7dc ef0a 	blx	27ed90 <_stack+0x1fed90>
  2a1f7e:	4683      	mov	fp, r0
  2a1f80:	6a68      	ldr	r0, [r5, #36]
  2a1f82:	f7dc ef06 	blx	27ed90 <_stack+0x1fed90>
  2a1f86:	464a      	mov	r2, r9
  2a1f88:	465b      	mov	r3, fp
  2a1f8a:	607a      	str	r2, [r7, #4]
  2a1f8c:	60bb      	str	r3, [r7, #8]
  2a1f8e:	1c39      	adds	r1, r7, #0
  2a1f90:	900d      	str	r0, [sp, #52]
  2a1f92:	9f01      	ldr	r7, [sp, #4]
  2a1f94:	1c20      	adds	r0, r4, #0
  2a1f96:	47b8      	blx	r7
  2a1f98:	6823      	ldr	r3, [r4, #0]
  2a1f9a:	6b68      	ldr	r0, [r5, #52]
  2a1f9c:	af0a      	add	r7, sp, #40
  2a1f9e:	6f1b      	ldr	r3, [r3, #112]
  2a1fa0:	9301      	str	r3, [sp, #4]
  2a1fa2:	f7dc eef6 	blx	27ed90 <_stack+0x1fed90>
  2a1fa6:	4681      	mov	r9, r0
  2a1fa8:	6ba8      	ldr	r0, [r5, #56]
  2a1faa:	f7dc eef2 	blx	27ed90 <_stack+0x1fed90>
  2a1fae:	4683      	mov	fp, r0
  2a1fb0:	6b28      	ldr	r0, [r5, #48]
  2a1fb2:	f7dc eeee 	blx	27ed90 <_stack+0x1fed90>
  2a1fb6:	4659      	mov	r1, fp
  2a1fb8:	900a      	str	r0, [sp, #40]
  2a1fba:	4648      	mov	r0, r9
  2a1fbc:	6078      	str	r0, [r7, #4]
  2a1fbe:	60b9      	str	r1, [r7, #8]
  2a1fc0:	1c20      	adds	r0, r4, #0
  2a1fc2:	1c39      	adds	r1, r7, #0
  2a1fc4:	9a01      	ldr	r2, [sp, #4]
  2a1fc6:	4790      	blx	r2
  2a1fc8:	6920      	ldr	r0, [r4, #16]
  2a1fca:	2800      	cmp	r0, #0
  2a1fcc:	d023      	beq.n	2a2016 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x14e>
  2a1fce:	6802      	ldr	r2, [r0, #0]
  2a1fd0:	2394      	movs	r3, #148
  2a1fd2:	a907      	add	r1, sp, #28
  2a1fd4:	58d3      	ldr	r3, [r2, r3]
  2a1fd6:	22fe      	movs	r2, #254
  2a1fd8:	0592      	lsls	r2, r2, #22
  2a1fda:	604a      	str	r2, [r1, #4]
  2a1fdc:	608a      	str	r2, [r1, #8]
  2a1fde:	9207      	str	r2, [sp, #28]
  2a1fe0:	4798      	blx	r3
  2a1fe2:	6920      	ldr	r0, [r4, #16]
  2a1fe4:	88a1      	ldrh	r1, [r4, #4]
  2a1fe6:	2203      	movs	r2, #3
  2a1fe8:	6803      	ldr	r3, [r0, #0]
  2a1fea:	4011      	ands	r1, r2
  2a1fec:	3903      	subs	r1, #3
  2a1fee:	424a      	negs	r2, r1
  2a1ff0:	4151      	adcs	r1, r2
  2a1ff2:	6c9b      	ldr	r3, [r3, #72]
  2a1ff4:	4798      	blx	r3
  2a1ff6:	6920      	ldr	r0, [r4, #16]
  2a1ff8:	23b8      	movs	r3, #184
  2a1ffa:	2100      	movs	r1, #0
  2a1ffc:	6802      	ldr	r2, [r0, #0]
  2a1ffe:	58d3      	ldr	r3, [r2, r3]
  2a2000:	4798      	blx	r3
  2a2002:	f7e0 fa01 	bl	282408 <_ZN11Application11GetInstanceEv>
  2a2006:	4b49      	ldr	r3, [pc, #292]	(2a212c <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x264>)
  2a2008:	6921      	ldr	r1, [r4, #16]
  2a200a:	58c3      	ldr	r3, [r0, r3]
  2a200c:	69db      	ldr	r3, [r3, #28]
  2a200e:	6858      	ldr	r0, [r3, #4]
  2a2010:	6803      	ldr	r3, [r0, #0]
  2a2012:	6ddb      	ldr	r3, [r3, #92]
  2a2014:	4798      	blx	r3
  2a2016:	4b46      	ldr	r3, [pc, #280]	(2a2130 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x268>)
  2a2018:	1c20      	adds	r0, r4, #0
  2a201a:	58f3      	ldr	r3, [r6, r3]
  2a201c:	681f      	ldr	r7, [r3, #0]
  2a201e:	f7fd fab3 	bl	29f588 <_ZNK11LevelObject15getFrameActionsEv>
  2a2022:	1c01      	adds	r1, r0, #0
  2a2024:	1c38      	adds	r0, r7, #0
  2a2026:	f7fb fc77 	bl	29d918 <_ZN17GameObjectManager13getObjectListEi>
  2a202a:	4657      	mov	r7, sl
  2a202c:	6220      	str	r0, [r4, #32]
  2a202e:	2224      	movs	r2, #36
  2a2030:	6823      	ldr	r3, [r4, #0]
  2a2032:	59f1      	ldr	r1, [r6, r7]
  2a2034:	5ca2      	ldrb	r2, [r4, r2]
  2a2036:	1c20      	adds	r0, r4, #0
  2a2038:	6cdb      	ldr	r3, [r3, #76]
  2a203a:	5689      	ldrsb	r1, [r1, r2]
  2a203c:	4798      	blx	r3
  2a203e:	69a8      	ldr	r0, [r5, #24]
  2a2040:	2800      	cmp	r0, #0
  2a2042:	d001      	beq.n	2a2048 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x180>
  2a2044:	f7df f9e8 	bl	281418 <_ZdaPv>
  2a2048:	f7e3 fbea 	bl	285820 <_ZN13CLightFactory11getInstanceEv>
  2a204c:	4580      	cmp	r8, r0
  2a204e:	d030      	beq.n	2a20b2 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x1ea>
  2a2050:	b011      	add	sp, #68
  2a2052:	bc3c      	pop	{r2, r3, r4, r5}
  2a2054:	4690      	mov	r8, r2
  2a2056:	4699      	mov	r9, r3
  2a2058:	46a2      	mov	sl, r4
  2a205a:	46ab      	mov	fp, r5
  2a205c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2a205e:	f072 fd7b 	bl	314b58 <_Z12grabAllInOnePKc>
  2a2062:	6120      	str	r0, [r4, #16]
  2a2064:	2800      	cmp	r0, #0
  2a2066:	d000      	beq.n	2a206a <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x1a2>
  2a2068:	e779      	b.n	2a1f5e <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x96>
  2a206a:	f7e0 f9cd 	bl	282408 <_ZN11Application11GetInstanceEv>
  2a206e:	4b2f      	ldr	r3, [pc, #188]	(2a212c <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x264>)
  2a2070:	69a9      	ldr	r1, [r5, #24]
  2a2072:	4642      	mov	r2, r8
  2a2074:	58c3      	ldr	r3, [r0, r3]
  2a2076:	6918      	ldr	r0, [r3, #16]
  2a2078:	f1d3 fca4 	bl	4759c4 <_ZN6glitch7collada16CColladaDatabase14constructSceneEPNS_5video12IVideoDriverEPKcPNS0_15CColladaFactoryE>
  2a207c:	6120      	str	r0, [r4, #16]
  2a207e:	e76e      	b.n	2a1f5e <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x96>
  2a2080:	f7e0 f9c2 	bl	282408 <_ZN11Application11GetInstanceEv>
  2a2084:	4b29      	ldr	r3, [pc, #164]	(2a212c <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x264>)
  2a2086:	69a9      	ldr	r1, [r5, #24]
  2a2088:	69ea      	ldr	r2, [r5, #28]
  2a208a:	58c3      	ldr	r3, [r0, r3]
  2a208c:	6918      	ldr	r0, [r3, #16]
  2a208e:	4643      	mov	r3, r8
  2a2090:	f1d4 f8bc 	bl	47620c <_ZN6glitch7collada16CColladaDatabase13constructNodeEPNS_5video12IVideoDriverEPKcS6_PNS0_15CColladaFactoryE>
  2a2094:	6120      	str	r0, [r4, #16]
  2a2096:	e762      	b.n	2a1f5e <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x96>
  2a2098:	6829      	ldr	r1, [r5, #0]
  2a209a:	54d1      	strb	r1, [r2, r3]
  2a209c:	5de0      	ldrb	r0, [r4, r7]
  2a209e:	f089 ff25 	bl	32beec <_Z11GetMetatypei>
  2a20a2:	5de3      	ldrb	r3, [r4, r7]
  2a20a4:	4298      	cmp	r0, r3
  2a20a6:	d033      	beq.n	2a2110 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x248>
  2a20a8:	4a1e      	ldr	r2, [pc, #120]	(2a2124 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x25c>)
  2a20aa:	2100      	movs	r1, #0
  2a20ac:	58b2      	ldr	r2, [r6, r2]
  2a20ae:	54d1      	strb	r1, [r2, r3]
  2a20b0:	e737      	b.n	2a1f22 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x5a>
  2a20b2:	f7e3 fbb5 	bl	285820 <_ZN13CLightFactory11getInstanceEv>
  2a20b6:	2300      	movs	r3, #0
  2a20b8:	7143      	strb	r3, [r0, #5]
  2a20ba:	e7c9      	b.n	2a2050 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x188>
  2a20bc:	f7e3 fbb0 	bl	285820 <_ZN13CLightFactory11getInstanceEv>
  2a20c0:	4a1c      	ldr	r2, [pc, #112]	(2a2134 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x26c>)
  2a20c2:	2300      	movs	r3, #0
  2a20c4:	7143      	strb	r3, [r0, #5]
  2a20c6:	1992      	adds	r2, r2, r6
  2a20c8:	a802      	add	r0, sp, #8
  2a20ca:	4682      	mov	sl, r0
  2a20cc:	ca8a      	ldmia	r2!, {r1, r3, r7}
  2a20ce:	c08a      	stmia	r0!, {r1, r3, r7}
  2a20d0:	ca0a      	ldmia	r2!, {r1, r3}
  2a20d2:	c00a      	stmia	r0!, {r1, r3}
  2a20d4:	a807      	add	r0, sp, #28
  2a20d6:	2101      	movs	r1, #1
  2a20d8:	4657      	mov	r7, sl
  2a20da:	4681      	mov	r9, r0
  2a20dc:	468b      	mov	fp, r1
  2a20de:	e003      	b.n	2a20e8 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x220>
  2a20e0:	3704      	adds	r7, #4
  2a20e2:	454f      	cmp	r7, r9
  2a20e4:	d100      	bne.n	2a20e8 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x220>
  2a20e6:	e713      	b.n	2a1f10 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x48>
  2a20e8:	69aa      	ldr	r2, [r5, #24]
  2a20ea:	6839      	ldr	r1, [r7, #0]
  2a20ec:	1c10      	adds	r0, r2, #0
  2a20ee:	4692      	mov	sl, r2
  2a20f0:	f7dc ef8c 	blx	27f00c <_stack+0x1ff00c>
  2a20f4:	2800      	cmp	r0, #0
  2a20f6:	d0f3      	beq.n	2a20e0 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x218>
  2a20f8:	4582      	cmp	sl, r0
  2a20fa:	d004      	beq.n	2a2106 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x23e>
  2a20fc:	3801      	subs	r0, #1
  2a20fe:	2300      	movs	r3, #0
  2a2100:	56c3      	ldrsb	r3, [r0, r3]
  2a2102:	2b2f      	cmp	r3, #47
  2a2104:	d1ec      	bne.n	2a20e0 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x218>
  2a2106:	f7e3 fb8b 	bl	285820 <_ZN13CLightFactory11getInstanceEv>
  2a210a:	465b      	mov	r3, fp
  2a210c:	7143      	strb	r3, [r0, #5]
  2a210e:	e7e7      	b.n	2a20e0 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x218>
  2a2110:	4b04      	ldr	r3, [pc, #16]	(2a2124 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x25c>)
  2a2112:	6a2a      	ldr	r2, [r5, #32]
  2a2114:	58f3      	ldr	r3, [r6, r3]
  2a2116:	541a      	strb	r2, [r3, r0]
  2a2118:	e703      	b.n	2a1f22 <_ZN11LevelObject4LoadERKN7Structs15GameObjectBasicEPN6glitch7collada15CColladaFactoryE+0x5a>
  2a211a:	46c0      	nop			(mov r8, r8)
  2a211c:	003d1c82 	.word	0x003d1c82
  2a2120:	000005a4 	.word	0x000005a4
  2a2124:	00002c78 	.word	0x00002c78
  2a2128:	00001e74 	.word	0x00001e74
  2a212c:	000179bc 	.word	0x000179bc
  2a2130:	000021ac 	.word	0x000021ac
  2a2134:	fffc9760 	.word	0xfffc9760
