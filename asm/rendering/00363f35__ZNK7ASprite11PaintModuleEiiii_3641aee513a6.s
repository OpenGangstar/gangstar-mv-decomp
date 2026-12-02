/* _ZNK7ASprite11PaintModuleEiiii
 * ASprite::PaintModule(int, int, int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68196
 * Address: 0x00363f35  Size: 0x74c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68196
 * Status: analysis listing
 */

00363f34 <_ZNK7ASprite11PaintModuleEiiii>:
  363f34:	b5f0      	push	{r4, r5, r6, r7, lr}
  363f36:	465f      	mov	r7, fp
  363f38:	4656      	mov	r6, sl
  363f3a:	464d      	mov	r5, r9
  363f3c:	4644      	mov	r4, r8
  363f3e:	b4f0      	push	{r4, r5, r6, r7}
  363f40:	4d69      	ldr	r5, [pc, #420]	(3640e8 <_ZNK7ASprite11PaintModuleEiiii+0x1b4>)
  363f42:	469a      	mov	sl, r3
  363f44:	68c3      	ldr	r3, [r0, #12]
  363f46:	447d      	add	r5, pc
  363f48:	b0b7      	sub	sp, #220
  363f4a:	1c04      	adds	r4, r0, #0
  363f4c:	1c0e      	adds	r6, r1, #0
  363f4e:	4690      	mov	r8, r2
  363f50:	2b00      	cmp	r3, #0
  363f52:	d100      	bne.n	363f56 <_ZNK7ASprite11PaintModuleEiiii+0x22>
  363f54:	e094      	b.n	364080 <_ZNK7ASprite11PaintModuleEiiii+0x14c>
  363f56:	f71e fa57 	bl	282408 <_ZN11Application11GetInstanceEv>
  363f5a:	9009      	str	r0, [sp, #36]
  363f5c:	6863      	ldr	r3, [r4, #4]
  363f5e:	6a1a      	ldr	r2, [r3, #32]
  363f60:	189b      	adds	r3, r3, r2
  363f62:	00b2      	lsls	r2, r6, #2
  363f64:	1996      	adds	r6, r2, r6
  363f66:	0076      	lsls	r6, r6, #1
  363f68:	199e      	adds	r6, r3, r6
  363f6a:	78f0      	ldrb	r0, [r6, #3]
  363f6c:	78b3      	ldrb	r3, [r6, #2]
  363f6e:	7971      	ldrb	r1, [r6, #5]
  363f70:	0200      	lsls	r0, r0, #8
  363f72:	4318      	orrs	r0, r3
  363f74:	7933      	ldrb	r3, [r6, #4]
  363f76:	0209      	lsls	r1, r1, #8
  363f78:	79f2      	ldrb	r2, [r6, #7]
  363f7a:	4319      	orrs	r1, r3
  363f7c:	79b3      	ldrb	r3, [r6, #6]
  363f7e:	0212      	lsls	r2, r2, #8
  363f80:	7a37      	ldrb	r7, [r6, #8]
  363f82:	431a      	orrs	r2, r3
  363f84:	7a73      	ldrb	r3, [r6, #9]
  363f86:	0412      	lsls	r2, r2, #16
  363f88:	1412      	asrs	r2, r2, #16
  363f8a:	021b      	lsls	r3, r3, #8
  363f8c:	433b      	orrs	r3, r7
  363f8e:	2720      	movs	r7, #32
  363f90:	5de7      	ldrb	r7, [r4, r7]
  363f92:	041b      	lsls	r3, r3, #16
  363f94:	141b      	asrs	r3, r3, #16
  363f96:	2f00      	cmp	r7, #0
  363f98:	d000      	beq.n	363f9c <_ZNK7ASprite11PaintModuleEiiii+0x68>
  363f9a:	e078      	b.n	36408e <_ZNK7ASprite11PaintModuleEiiii+0x15a>
  363f9c:	7836      	ldrb	r6, [r6, #0]
  363f9e:	2e05      	cmp	r6, #5
  363fa0:	d06e      	beq.n	364080 <_ZNK7ASprite11PaintModuleEiiii+0x14c>
  363fa2:	2621      	movs	r6, #33
  363fa4:	5da6      	ldrb	r6, [r4, r6]
  363fa6:	2e00      	cmp	r6, #0
  363fa8:	d001      	beq.n	363fae <_ZNK7ASprite11PaintModuleEiiii+0x7a>
  363faa:	2678      	movs	r6, #120
  363fac:	44b0      	add	r8, r6
  363fae:	6ae6      	ldr	r6, [r4, #44]
  363fb0:	2e00      	cmp	r6, #0
  363fb2:	da00      	bge.n	363fb6 <_ZNK7ASprite11PaintModuleEiiii+0x82>
  363fb4:	e353      	b.n	36465e <_ZNK7ASprite11PaintModuleEiiii+0x72a>
  363fb6:	6b27      	ldr	r7, [r4, #48]
  363fb8:	46bb      	mov	fp, r7
  363fba:	2f00      	cmp	r7, #0
  363fbc:	da00      	bge.n	363fc0 <_ZNK7ASprite11PaintModuleEiiii+0x8c>
  363fbe:	e34c      	b.n	36465a <_ZNK7ASprite11PaintModuleEiiii+0x726>
  363fc0:	6aa7      	ldr	r7, [r4, #40]
  363fc2:	4446      	add	r6, r8
  363fc4:	9605      	str	r6, [sp, #20]
  363fc6:	46bc      	mov	ip, r7
  363fc8:	44d4      	add	ip, sl
  363fca:	4667      	mov	r7, ip
  363fcc:	9706      	str	r7, [sp, #24]
  363fce:	6a67      	ldr	r7, [r4, #36]
  363fd0:	ae2f      	add	r6, sp, #188
  363fd2:	46b1      	mov	r9, r6
  363fd4:	46bc      	mov	ip, r7
  363fd6:	44c4      	add	ip, r8
  363fd8:	9f06      	ldr	r7, [sp, #24]
  363fda:	4666      	mov	r6, ip
  363fdc:	962f      	str	r6, [sp, #188]
  363fde:	464e      	mov	r6, r9
  363fe0:	6077      	str	r7, [r6, #4]
  363fe2:	9f05      	ldr	r7, [sp, #20]
  363fe4:	44d3      	add	fp, sl
  363fe6:	0400      	lsls	r0, r0, #16
  363fe8:	0409      	lsls	r1, r1, #16
  363fea:	1409      	asrs	r1, r1, #16
  363fec:	60b7      	str	r7, [r6, #8]
  363fee:	1400      	asrs	r0, r0, #16
  363ff0:	465f      	mov	r7, fp
  363ff2:	60f7      	str	r7, [r6, #12]
  363ff4:	185b      	adds	r3, r3, r1
  363ff6:	af2b      	add	r7, sp, #172
  363ff8:	1812      	adds	r2, r2, r0
  363ffa:	6079      	str	r1, [r7, #4]
  363ffc:	60ba      	str	r2, [r7, #8]
  363ffe:	60fb      	str	r3, [r7, #12]
  364000:	9940      	ldr	r1, [sp, #256]
  364002:	902b      	str	r0, [sp, #172]
  364004:	06c9      	lsls	r1, r1, #27
  364006:	d501      	bpl.n	36400c <_ZNK7ASprite11PaintModuleEiiii+0xd8>
  364008:	60b8      	str	r0, [r7, #8]
  36400a:	922b      	str	r2, [sp, #172]
  36400c:	9a40      	ldr	r2, [sp, #256]
  36400e:	0692      	lsls	r2, r2, #26
  364010:	d503      	bpl.n	36401a <_ZNK7ASprite11PaintModuleEiiii+0xe6>
  364012:	68fb      	ldr	r3, [r7, #12]
  364014:	687a      	ldr	r2, [r7, #4]
  364016:	607b      	str	r3, [r7, #4]
  364018:	60fa      	str	r2, [r7, #12]
  36401a:	4b34      	ldr	r3, [pc, #208]	(3640ec <_ZNK7ASprite11PaintModuleEiiii+0x1b8>)
  36401c:	58eb      	ldr	r3, [r5, r3]
  36401e:	781b      	ldrb	r3, [r3, #0]
  364020:	2b00      	cmp	r3, #0
  364022:	d100      	bne.n	364026 <_ZNK7ASprite11PaintModuleEiiii+0xf2>
  364024:	e068      	b.n	3640f8 <_ZNK7ASprite11PaintModuleEiiii+0x1c4>
  364026:	4b32      	ldr	r3, [pc, #200]	(3640f0 <_ZNK7ASprite11PaintModuleEiiii+0x1bc>)
  364028:	469b      	mov	fp, r3
  36402a:	58eb      	ldr	r3, [r5, r3]
  36402c:	681b      	ldr	r3, [r3, #0]
  36402e:	2b00      	cmp	r3, #0
  364030:	d062      	beq.n	3640f8 <_ZNK7ASprite11PaintModuleEiiii+0x1c4>
  364032:	6858      	ldr	r0, [r3, #4]
  364034:	2800      	cmp	r0, #0
  364036:	d100      	bne.n	36403a <_ZNK7ASprite11PaintModuleEiiii+0x106>
  364038:	e319      	b.n	36466e <_ZNK7ASprite11PaintModuleEiiii+0x73a>
  36403a:	6843      	ldr	r3, [r0, #4]
  36403c:	3301      	adds	r3, #1
  36403e:	6043      	str	r3, [r0, #4]
  364040:	68e6      	ldr	r6, [r4, #12]
  364042:	1b86      	subs	r6, r0, r6
  364044:	4273      	negs	r3, r6
  364046:	415e      	adcs	r6, r3
  364048:	f71e f850 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  36404c:	2e00      	cmp	r6, #0
  36404e:	d053      	beq.n	3640f8 <_ZNK7ASprite11PaintModuleEiiii+0x1c4>
  364050:	2301      	movs	r3, #1
  364052:	425b      	negs	r3, r3
  364054:	ac35      	add	r4, sp, #212
  364056:	7023      	strb	r3, [r4, #0]
  364058:	7063      	strb	r3, [r4, #1]
  36405a:	70a3      	strb	r3, [r4, #2]
  36405c:	70e3      	strb	r3, [r4, #3]
  36405e:	4b25      	ldr	r3, [pc, #148]	(3640f4 <_ZNK7ASprite11PaintModuleEiiii+0x1c0>)
  364060:	58eb      	ldr	r3, [r5, r3]
  364062:	6819      	ldr	r1, [r3, #0]
  364064:	2900      	cmp	r1, #0
  364066:	d003      	beq.n	364070 <_ZNK7ASprite11PaintModuleEiiii+0x13c>
  364068:	1c20      	adds	r0, r4, #0
  36406a:	2204      	movs	r2, #4
  36406c:	f71a ee1e 	blx	27ecac <_stack+0x1fecac>
  364070:	465e      	mov	r6, fp
  364072:	59ab      	ldr	r3, [r5, r6]
  364074:	4649      	mov	r1, r9
  364076:	1c3a      	adds	r2, r7, #0
  364078:	6818      	ldr	r0, [r3, #0]
  36407a:	1c23      	adds	r3, r4, #0
  36407c:	f7ff fde4 	bl	363c48 <_ZN7ASprite8Renderer10AppendQuadERKN6glitch4core4rectIiEES6_RKNS1_5video6SColorE>
  364080:	b037      	add	sp, #220
  364082:	bc3c      	pop	{r2, r3, r4, r5}
  364084:	4690      	mov	r8, r2
  364086:	4699      	mov	r9, r3
  364088:	46a2      	mov	sl, r4
  36408a:	46ab      	mov	fp, r5
  36408c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36408e:	6920      	ldr	r0, [r4, #16]
  364090:	4641      	mov	r1, r8
  364092:	4580      	cmp	r8, r0
  364094:	dc21      	bgt.n	3640da <_ZNK7ASprite11PaintModuleEiiii+0x1a6>
  364096:	69a0      	ldr	r0, [r4, #24]
  364098:	6121      	str	r1, [r4, #16]
  36409a:	4651      	mov	r1, sl
  36409c:	4582      	cmp	sl, r0
  36409e:	dc15      	bgt.n	3640cc <_ZNK7ASprite11PaintModuleEiiii+0x198>
  3640a0:	61a1      	str	r1, [r4, #24]
  3640a2:	6961      	ldr	r1, [r4, #20]
  3640a4:	4442      	add	r2, r8
  3640a6:	428a      	cmp	r2, r1
  3640a8:	db09      	blt.n	3640be <_ZNK7ASprite11PaintModuleEiiii+0x18a>
  3640aa:	6162      	str	r2, [r4, #20]
  3640ac:	69e2      	ldr	r2, [r4, #28]
  3640ae:	4453      	add	r3, sl
  3640b0:	4293      	cmp	r3, r2
  3640b2:	db01      	blt.n	3640b8 <_ZNK7ASprite11PaintModuleEiiii+0x184>
  3640b4:	61e3      	str	r3, [r4, #28]
  3640b6:	e7e3      	b.n	364080 <_ZNK7ASprite11PaintModuleEiiii+0x14c>
  3640b8:	1c13      	adds	r3, r2, #0
  3640ba:	61e3      	str	r3, [r4, #28]
  3640bc:	e7e0      	b.n	364080 <_ZNK7ASprite11PaintModuleEiiii+0x14c>
  3640be:	1c0a      	adds	r2, r1, #0
  3640c0:	6162      	str	r2, [r4, #20]
  3640c2:	69e2      	ldr	r2, [r4, #28]
  3640c4:	4453      	add	r3, sl
  3640c6:	4293      	cmp	r3, r2
  3640c8:	daf4      	bge.n	3640b4 <_ZNK7ASprite11PaintModuleEiiii+0x180>
  3640ca:	e7f5      	b.n	3640b8 <_ZNK7ASprite11PaintModuleEiiii+0x184>
  3640cc:	1c01      	adds	r1, r0, #0
  3640ce:	61a1      	str	r1, [r4, #24]
  3640d0:	6961      	ldr	r1, [r4, #20]
  3640d2:	4442      	add	r2, r8
  3640d4:	428a      	cmp	r2, r1
  3640d6:	dae8      	bge.n	3640aa <_ZNK7ASprite11PaintModuleEiiii+0x176>
  3640d8:	e7f1      	b.n	3640be <_ZNK7ASprite11PaintModuleEiiii+0x18a>
  3640da:	1c01      	adds	r1, r0, #0
  3640dc:	69a0      	ldr	r0, [r4, #24]
  3640de:	6121      	str	r1, [r4, #16]
  3640e0:	4651      	mov	r1, sl
  3640e2:	4582      	cmp	sl, r0
  3640e4:	dddc      	ble.n	3640a0 <_ZNK7ASprite11PaintModuleEiiii+0x16c>
  3640e6:	e7f1      	b.n	3640cc <_ZNK7ASprite11PaintModuleEiiii+0x198>
  3640e8:	0030fc3e 	.word	0x0030fc3e
  3640ec:	00000748 	.word	0x00000748
  3640f0:	0000267c 	.word	0x0000267c
  3640f4:	000017cc 	.word	0x000017cc
  3640f8:	ae16      	add	r6, sp, #88
  3640fa:	2300      	movs	r3, #0
  3640fc:	2100      	movs	r1, #0
  3640fe:	2240      	movs	r2, #64
  364100:	1c30      	adds	r0, r6, #0
  364102:	9334      	str	r3, [sp, #208]
  364104:	9333      	str	r3, [sp, #204]
  364106:	f71a ec28 	blx	27e958 <_stack+0x1fe958>
  36410a:	21fe      	movs	r1, #254
  36410c:	0589      	lsls	r1, r1, #22
  36410e:	2340      	movs	r3, #64
  364110:	2201      	movs	r2, #1
  364112:	54f2      	strb	r2, [r6, r3]
  364114:	9116      	str	r1, [sp, #88]
  364116:	6171      	str	r1, [r6, #20]
  364118:	62b1      	str	r1, [r6, #40]
  36411a:	63f1      	str	r1, [r6, #60]
  36411c:	468b      	mov	fp, r1
  36411e:	9809      	ldr	r0, [sp, #36]
  364120:	a934      	add	r1, sp, #208
  364122:	aa33      	add	r2, sp, #204
  364124:	f71f fae0 	bl	2836e8 <_ZNK11Application21GetScreenScaleFactorsERfS0_>
  364128:	4b13      	ldr	r3, [pc, #76]	(364178 <_ZNK7ASprite11PaintModuleEiiii+0x244>)
  36412a:	58eb      	ldr	r3, [r5, r3]
  36412c:	781b      	ldrb	r3, [r3, #0]
  36412e:	2b00      	cmp	r3, #0
  364130:	d000      	beq.n	364134 <_ZNK7ASprite11PaintModuleEiiii+0x200>
  364132:	e296      	b.n	364662 <_ZNK7ASprite11PaintModuleEiiii+0x72e>
  364134:	4b11      	ldr	r3, [pc, #68]	(36417c <_ZNK7ASprite11PaintModuleEiiii+0x248>)
  364136:	9934      	ldr	r1, [sp, #208]
  364138:	58eb      	ldr	r3, [r5, r3]
  36413a:	681b      	ldr	r3, [r3, #0]
  36413c:	1c18      	adds	r0, r3, #0
  36413e:	469b      	mov	fp, r3
  364140:	f71b e824 	blx	27f18c <_stack+0x1ff18c>
  364144:	9933      	ldr	r1, [sp, #204]
  364146:	900c      	str	r0, [sp, #48]
  364148:	9034      	str	r0, [sp, #208]
  36414a:	4658      	mov	r0, fp
  36414c:	f71b e81e 	blx	27f18c <_stack+0x1ff18c>
  364150:	9005      	str	r0, [sp, #20]
  364152:	9033      	str	r0, [sp, #204]
  364154:	2340      	movs	r3, #64
  364156:	2200      	movs	r2, #0
  364158:	54f2      	strb	r2, [r6, r3]
  36415a:	9a0c      	ldr	r2, [sp, #48]
  36415c:	9905      	ldr	r1, [sp, #20]
  36415e:	9216      	str	r2, [sp, #88]
  364160:	22fe      	movs	r2, #254
  364162:	0592      	lsls	r2, r2, #22
  364164:	62b2      	str	r2, [r6, #40]
  364166:	4a06      	ldr	r2, [pc, #24]	(364180 <_ZNK7ASprite11PaintModuleEiiii+0x24c>)
  364168:	6171      	str	r1, [r6, #20]
  36416a:	58aa      	ldr	r2, [r5, r2]
  36416c:	5cd3      	ldrb	r3, [r2, r3]
  36416e:	4693      	mov	fp, r2
  364170:	2b00      	cmp	r3, #0
  364172:	d000      	beq.n	364176 <_ZNK7ASprite11PaintModuleEiiii+0x242>
  364174:	e240      	b.n	3645f8 <_ZNK7ASprite11PaintModuleEiiii+0x6c4>
  364176:	e005      	b.n	364184 <_ZNK7ASprite11PaintModuleEiiii+0x250>
  364178:	000025e0 	.word	0x000025e0
  36417c:	0000174c 	.word	0x0000174c
  364180:	00001020 	.word	0x00001020
  364184:	6af2      	ldr	r2, [r6, #44]
  364186:	68f1      	ldr	r1, [r6, #12]
  364188:	69f3      	ldr	r3, [r6, #28]
  36418a:	9215      	str	r2, [sp, #84]
  36418c:	69b2      	ldr	r2, [r6, #24]
  36418e:	9113      	str	r1, [sp, #76]
  364190:	6a71      	ldr	r1, [r6, #36]
  364192:	9314      	str	r3, [sp, #80]
  364194:	68b3      	ldr	r3, [r6, #8]
  364196:	9212      	str	r2, [sp, #72]
  364198:	6872      	ldr	r2, [r6, #4]
  36419a:	9110      	str	r1, [sp, #64]
  36419c:	6a31      	ldr	r1, [r6, #32]
  36419e:	9311      	str	r3, [sp, #68]
  3641a0:	6933      	ldr	r3, [r6, #16]
  3641a2:	920f      	str	r2, [sp, #60]
  3641a4:	465a      	mov	r2, fp
  3641a6:	6810      	ldr	r0, [r2, #0]
  3641a8:	910e      	str	r1, [sp, #56]
  3641aa:	990c      	ldr	r1, [sp, #48]
  3641ac:	930d      	str	r3, [sp, #52]
  3641ae:	f71a efee 	blx	27f18c <_stack+0x1ff18c>
  3641b2:	465b      	mov	r3, fp
  3641b4:	990d      	ldr	r1, [sp, #52]
  3641b6:	9006      	str	r0, [sp, #24]
  3641b8:	6858      	ldr	r0, [r3, #4]
  3641ba:	f71a efe8 	blx	27f18c <_stack+0x1ff18c>
  3641be:	1c01      	adds	r1, r0, #0
  3641c0:	9806      	ldr	r0, [sp, #24]
  3641c2:	f71a ef0c 	blx	27efdc <_stack+0x1fefdc>
  3641c6:	4659      	mov	r1, fp
  3641c8:	9006      	str	r0, [sp, #24]
  3641ca:	6888      	ldr	r0, [r1, #8]
  3641cc:	990e      	ldr	r1, [sp, #56]
  3641ce:	f71a efde 	blx	27f18c <_stack+0x1ff18c>
  3641d2:	1c01      	adds	r1, r0, #0
  3641d4:	9806      	ldr	r0, [sp, #24]
  3641d6:	f71a ef02 	blx	27efdc <_stack+0x1fefdc>
  3641da:	465a      	mov	r2, fp
  3641dc:	6b31      	ldr	r1, [r6, #48]
  3641de:	9006      	str	r0, [sp, #24]
  3641e0:	68d0      	ldr	r0, [r2, #12]
  3641e2:	f71a efd4 	blx	27f18c <_stack+0x1ff18c>
  3641e6:	1c01      	adds	r1, r0, #0
  3641e8:	9806      	ldr	r0, [sp, #24]
  3641ea:	f71a eef8 	blx	27efdc <_stack+0x1fefdc>
  3641ee:	465b      	mov	r3, fp
  3641f0:	6819      	ldr	r1, [r3, #0]
  3641f2:	9016      	str	r0, [sp, #88]
  3641f4:	980f      	ldr	r0, [sp, #60]
  3641f6:	f71a efca 	blx	27f18c <_stack+0x1ff18c>
  3641fa:	4659      	mov	r1, fp
  3641fc:	9006      	str	r0, [sp, #24]
  3641fe:	6848      	ldr	r0, [r1, #4]
  364200:	9905      	ldr	r1, [sp, #20]
  364202:	f71a efc4 	blx	27f18c <_stack+0x1ff18c>
  364206:	1c01      	adds	r1, r0, #0
  364208:	9806      	ldr	r0, [sp, #24]
  36420a:	f71a eee8 	blx	27efdc <_stack+0x1fefdc>
  36420e:	465a      	mov	r2, fp
  364210:	9006      	str	r0, [sp, #24]
  364212:	6891      	ldr	r1, [r2, #8]
  364214:	9810      	ldr	r0, [sp, #64]
  364216:	f71a efba 	blx	27f18c <_stack+0x1ff18c>
  36421a:	1c01      	adds	r1, r0, #0
  36421c:	9806      	ldr	r0, [sp, #24]
  36421e:	f71a eede 	blx	27efdc <_stack+0x1fefdc>
  364222:	465b      	mov	r3, fp
  364224:	68d9      	ldr	r1, [r3, #12]
  364226:	9006      	str	r0, [sp, #24]
  364228:	6b70      	ldr	r0, [r6, #52]
  36422a:	f71a efb0 	blx	27f18c <_stack+0x1ff18c>
  36422e:	1c01      	adds	r1, r0, #0
  364230:	9806      	ldr	r0, [sp, #24]
  364232:	f71a eed4 	blx	27efdc <_stack+0x1fefdc>
  364236:	465a      	mov	r2, fp
  364238:	6811      	ldr	r1, [r2, #0]
  36423a:	6070      	str	r0, [r6, #4]
  36423c:	9811      	ldr	r0, [sp, #68]
  36423e:	f71a efa6 	blx	27f18c <_stack+0x1ff18c>
  364242:	465b      	mov	r3, fp
  364244:	6859      	ldr	r1, [r3, #4]
  364246:	9006      	str	r0, [sp, #24]
  364248:	9812      	ldr	r0, [sp, #72]
  36424a:	f71a efa0 	blx	27f18c <_stack+0x1ff18c>
  36424e:	1c01      	adds	r1, r0, #0
  364250:	9806      	ldr	r0, [sp, #24]
  364252:	f71a eec4 	blx	27efdc <_stack+0x1fefdc>
  364256:	465a      	mov	r2, fp
  364258:	1c01      	adds	r1, r0, #0
  36425a:	6890      	ldr	r0, [r2, #8]
  36425c:	f71a eebe 	blx	27efdc <_stack+0x1fefdc>
  364260:	465b      	mov	r3, fp
  364262:	6bb1      	ldr	r1, [r6, #56]
  364264:	9006      	str	r0, [sp, #24]
  364266:	68d8      	ldr	r0, [r3, #12]
  364268:	f71a ef90 	blx	27f18c <_stack+0x1ff18c>
  36426c:	1c01      	adds	r1, r0, #0
  36426e:	9806      	ldr	r0, [sp, #24]
  364270:	f71a eeb4 	blx	27efdc <_stack+0x1fefdc>
  364274:	4659      	mov	r1, fp
  364276:	60b0      	str	r0, [r6, #8]
  364278:	6808      	ldr	r0, [r1, #0]
  36427a:	9913      	ldr	r1, [sp, #76]
  36427c:	f71a ef86 	blx	27f18c <_stack+0x1ff18c>
  364280:	465a      	mov	r2, fp
  364282:	6851      	ldr	r1, [r2, #4]
  364284:	900a      	str	r0, [sp, #40]
  364286:	9814      	ldr	r0, [sp, #80]
  364288:	f71a ef80 	blx	27f18c <_stack+0x1ff18c>
  36428c:	1c01      	adds	r1, r0, #0
  36428e:	980a      	ldr	r0, [sp, #40]
  364290:	f71a eea4 	blx	27efdc <_stack+0x1fefdc>
  364294:	465b      	mov	r3, fp
  364296:	9008      	str	r0, [sp, #32]
  364298:	6899      	ldr	r1, [r3, #8]
  36429a:	9815      	ldr	r0, [sp, #84]
  36429c:	f71a ef76 	blx	27f18c <_stack+0x1ff18c>
  3642a0:	1c01      	adds	r1, r0, #0
  3642a2:	9808      	ldr	r0, [sp, #32]
  3642a4:	f71a ee9a 	blx	27efdc <_stack+0x1fefdc>
  3642a8:	465a      	mov	r2, fp
  3642aa:	68d1      	ldr	r1, [r2, #12]
  3642ac:	9007      	str	r0, [sp, #28]
  3642ae:	6bf0      	ldr	r0, [r6, #60]
  3642b0:	f71a ef6c 	blx	27f18c <_stack+0x1ff18c>
  3642b4:	1c01      	adds	r1, r0, #0
  3642b6:	9807      	ldr	r0, [sp, #28]
  3642b8:	f71a ee90 	blx	27efdc <_stack+0x1fefdc>
  3642bc:	465b      	mov	r3, fp
  3642be:	6919      	ldr	r1, [r3, #16]
  3642c0:	60f0      	str	r0, [r6, #12]
  3642c2:	980c      	ldr	r0, [sp, #48]
  3642c4:	f71a ef62 	blx	27f18c <_stack+0x1ff18c>
  3642c8:	465a      	mov	r2, fp
  3642ca:	6951      	ldr	r1, [r2, #20]
  3642cc:	9006      	str	r0, [sp, #24]
  3642ce:	980d      	ldr	r0, [sp, #52]
  3642d0:	f71a ef5c 	blx	27f18c <_stack+0x1ff18c>
  3642d4:	1c01      	adds	r1, r0, #0
  3642d6:	9806      	ldr	r0, [sp, #24]
  3642d8:	f71a ee80 	blx	27efdc <_stack+0x1fefdc>
  3642dc:	465b      	mov	r3, fp
  3642de:	6999      	ldr	r1, [r3, #24]
  3642e0:	9006      	str	r0, [sp, #24]
  3642e2:	980e      	ldr	r0, [sp, #56]
  3642e4:	f71a ef52 	blx	27f18c <_stack+0x1ff18c>
  3642e8:	1c01      	adds	r1, r0, #0
  3642ea:	9806      	ldr	r0, [sp, #24]
  3642ec:	f71a ee76 	blx	27efdc <_stack+0x1fefdc>
  3642f0:	465a      	mov	r2, fp
  3642f2:	69d1      	ldr	r1, [r2, #28]
  3642f4:	9006      	str	r0, [sp, #24]
  3642f6:	6b30      	ldr	r0, [r6, #48]
  3642f8:	f71a ef48 	blx	27f18c <_stack+0x1ff18c>
  3642fc:	1c01      	adds	r1, r0, #0
  3642fe:	9806      	ldr	r0, [sp, #24]
  364300:	f71a ee6c 	blx	27efdc <_stack+0x1fefdc>
  364304:	465b      	mov	r3, fp
  364306:	6919      	ldr	r1, [r3, #16]
  364308:	6130      	str	r0, [r6, #16]
  36430a:	980f      	ldr	r0, [sp, #60]
  36430c:	f71a ef3e 	blx	27f18c <_stack+0x1ff18c>
  364310:	465a      	mov	r2, fp
  364312:	6951      	ldr	r1, [r2, #20]
  364314:	9006      	str	r0, [sp, #24]
  364316:	9805      	ldr	r0, [sp, #20]
  364318:	f71a ef38 	blx	27f18c <_stack+0x1ff18c>
  36431c:	1c01      	adds	r1, r0, #0
  36431e:	9806      	ldr	r0, [sp, #24]
  364320:	f71a ee5c 	blx	27efdc <_stack+0x1fefdc>
  364324:	465b      	mov	r3, fp
  364326:	9006      	str	r0, [sp, #24]
  364328:	6999      	ldr	r1, [r3, #24]
  36432a:	9810      	ldr	r0, [sp, #64]
  36432c:	f71a ef2e 	blx	27f18c <_stack+0x1ff18c>
  364330:	1c01      	adds	r1, r0, #0
  364332:	9806      	ldr	r0, [sp, #24]
  364334:	f71a ee52 	blx	27efdc <_stack+0x1fefdc>
  364338:	465a      	mov	r2, fp
  36433a:	69d1      	ldr	r1, [r2, #28]
  36433c:	9006      	str	r0, [sp, #24]
  36433e:	6b70      	ldr	r0, [r6, #52]
  364340:	f71a ef24 	blx	27f18c <_stack+0x1ff18c>
  364344:	1c01      	adds	r1, r0, #0
  364346:	9806      	ldr	r0, [sp, #24]
  364348:	f71a ee48 	blx	27efdc <_stack+0x1fefdc>
  36434c:	465b      	mov	r3, fp
  36434e:	6919      	ldr	r1, [r3, #16]
  364350:	6170      	str	r0, [r6, #20]
  364352:	9811      	ldr	r0, [sp, #68]
  364354:	f71a ef1a 	blx	27f18c <_stack+0x1ff18c>
  364358:	465a      	mov	r2, fp
  36435a:	6951      	ldr	r1, [r2, #20]
  36435c:	9006      	str	r0, [sp, #24]
  36435e:	9812      	ldr	r0, [sp, #72]
  364360:	f71a ef14 	blx	27f18c <_stack+0x1ff18c>
  364364:	1c01      	adds	r1, r0, #0
  364366:	9806      	ldr	r0, [sp, #24]
  364368:	f71a ee38 	blx	27efdc <_stack+0x1fefdc>
  36436c:	465b      	mov	r3, fp
  36436e:	1c01      	adds	r1, r0, #0
  364370:	6998      	ldr	r0, [r3, #24]
  364372:	f71a ee34 	blx	27efdc <_stack+0x1fefdc>
  364376:	4659      	mov	r1, fp
  364378:	9006      	str	r0, [sp, #24]
  36437a:	69c8      	ldr	r0, [r1, #28]
  36437c:	6bb1      	ldr	r1, [r6, #56]
  36437e:	f71a ef06 	blx	27f18c <_stack+0x1ff18c>
  364382:	1c01      	adds	r1, r0, #0
  364384:	9806      	ldr	r0, [sp, #24]
  364386:	f71a ee2a 	blx	27efdc <_stack+0x1fefdc>
  36438a:	465a      	mov	r2, fp
  36438c:	9913      	ldr	r1, [sp, #76]
  36438e:	61b0      	str	r0, [r6, #24]
  364390:	6910      	ldr	r0, [r2, #16]
  364392:	f71a eefc 	blx	27f18c <_stack+0x1ff18c>
  364396:	465b      	mov	r3, fp
  364398:	6959      	ldr	r1, [r3, #20]
  36439a:	900a      	str	r0, [sp, #40]
  36439c:	9814      	ldr	r0, [sp, #80]
  36439e:	f71a eef6 	blx	27f18c <_stack+0x1ff18c>
  3643a2:	1c01      	adds	r1, r0, #0
  3643a4:	980a      	ldr	r0, [sp, #40]
  3643a6:	f71a ee1a 	blx	27efdc <_stack+0x1fefdc>
  3643aa:	465a      	mov	r2, fp
  3643ac:	9008      	str	r0, [sp, #32]
  3643ae:	6991      	ldr	r1, [r2, #24]
  3643b0:	9815      	ldr	r0, [sp, #84]
  3643b2:	f71a eeec 	blx	27f18c <_stack+0x1ff18c>
  3643b6:	1c01      	adds	r1, r0, #0
  3643b8:	9808      	ldr	r0, [sp, #32]
  3643ba:	f71a ee10 	blx	27efdc <_stack+0x1fefdc>
  3643be:	465b      	mov	r3, fp
  3643c0:	69d9      	ldr	r1, [r3, #28]
  3643c2:	9007      	str	r0, [sp, #28]
  3643c4:	6bf0      	ldr	r0, [r6, #60]
  3643c6:	f71a eee2 	blx	27f18c <_stack+0x1ff18c>
  3643ca:	1c01      	adds	r1, r0, #0
  3643cc:	9807      	ldr	r0, [sp, #28]
  3643ce:	f71a ee06 	blx	27efdc <_stack+0x1fefdc>
  3643d2:	465a      	mov	r2, fp
  3643d4:	6a11      	ldr	r1, [r2, #32]
  3643d6:	61f0      	str	r0, [r6, #28]
  3643d8:	980c      	ldr	r0, [sp, #48]
  3643da:	f71a eed8 	blx	27f18c <_stack+0x1ff18c>
  3643de:	465b      	mov	r3, fp
  3643e0:	6a59      	ldr	r1, [r3, #36]
  3643e2:	9006      	str	r0, [sp, #24]
  3643e4:	980d      	ldr	r0, [sp, #52]
  3643e6:	f71a eed2 	blx	27f18c <_stack+0x1ff18c>
  3643ea:	1c01      	adds	r1, r0, #0
  3643ec:	9806      	ldr	r0, [sp, #24]
  3643ee:	f71a edf6 	blx	27efdc <_stack+0x1fefdc>
  3643f2:	465a      	mov	r2, fp
  3643f4:	6a91      	ldr	r1, [r2, #40]
  3643f6:	9006      	str	r0, [sp, #24]
  3643f8:	980e      	ldr	r0, [sp, #56]
  3643fa:	f71a eec8 	blx	27f18c <_stack+0x1ff18c>
  3643fe:	1c01      	adds	r1, r0, #0
  364400:	9806      	ldr	r0, [sp, #24]
  364402:	f71a edec 	blx	27efdc <_stack+0x1fefdc>
  364406:	465b      	mov	r3, fp
  364408:	6ad9      	ldr	r1, [r3, #44]
  36440a:	9006      	str	r0, [sp, #24]
  36440c:	6b30      	ldr	r0, [r6, #48]
  36440e:	f71a eebe 	blx	27f18c <_stack+0x1ff18c>
  364412:	1c01      	adds	r1, r0, #0
  364414:	9806      	ldr	r0, [sp, #24]
  364416:	f71a ede2 	blx	27efdc <_stack+0x1fefdc>
  36441a:	465a      	mov	r2, fp
  36441c:	6a11      	ldr	r1, [r2, #32]
  36441e:	6230      	str	r0, [r6, #32]
  364420:	980f      	ldr	r0, [sp, #60]
  364422:	f71a eeb4 	blx	27f18c <_stack+0x1ff18c>
  364426:	465b      	mov	r3, fp
  364428:	6a59      	ldr	r1, [r3, #36]
  36442a:	9006      	str	r0, [sp, #24]
  36442c:	9805      	ldr	r0, [sp, #20]
  36442e:	f71a eeae 	blx	27f18c <_stack+0x1ff18c>
  364432:	1c01      	adds	r1, r0, #0
  364434:	9806      	ldr	r0, [sp, #24]
  364436:	f71a edd2 	blx	27efdc <_stack+0x1fefdc>
  36443a:	465a      	mov	r2, fp
  36443c:	9006      	str	r0, [sp, #24]
  36443e:	6a91      	ldr	r1, [r2, #40]
  364440:	9810      	ldr	r0, [sp, #64]
  364442:	f71a eea4 	blx	27f18c <_stack+0x1ff18c>
  364446:	1c01      	adds	r1, r0, #0
  364448:	9806      	ldr	r0, [sp, #24]
  36444a:	f71a edc8 	blx	27efdc <_stack+0x1fefdc>
  36444e:	465b      	mov	r3, fp
  364450:	6ad9      	ldr	r1, [r3, #44]
  364452:	9006      	str	r0, [sp, #24]
  364454:	6b70      	ldr	r0, [r6, #52]
  364456:	f71a ee9a 	blx	27f18c <_stack+0x1ff18c>
  36445a:	1c01      	adds	r1, r0, #0
  36445c:	9806      	ldr	r0, [sp, #24]
  36445e:	f71a edbe 	blx	27efdc <_stack+0x1fefdc>
  364462:	465a      	mov	r2, fp
  364464:	6a11      	ldr	r1, [r2, #32]
  364466:	6270      	str	r0, [r6, #36]
  364468:	9811      	ldr	r0, [sp, #68]
  36446a:	f71a ee90 	blx	27f18c <_stack+0x1ff18c>
  36446e:	465b      	mov	r3, fp
  364470:	6a59      	ldr	r1, [r3, #36]
  364472:	9006      	str	r0, [sp, #24]
  364474:	9812      	ldr	r0, [sp, #72]
  364476:	f71a ee8a 	blx	27f18c <_stack+0x1ff18c>
  36447a:	1c01      	adds	r1, r0, #0
  36447c:	9806      	ldr	r0, [sp, #24]
  36447e:	f71a edae 	blx	27efdc <_stack+0x1fefdc>
  364482:	465a      	mov	r2, fp
  364484:	1c01      	adds	r1, r0, #0
  364486:	6a90      	ldr	r0, [r2, #40]
  364488:	f71a eda8 	blx	27efdc <_stack+0x1fefdc>
  36448c:	465b      	mov	r3, fp
  36448e:	6ad9      	ldr	r1, [r3, #44]
  364490:	9006      	str	r0, [sp, #24]
  364492:	6bb0      	ldr	r0, [r6, #56]
  364494:	f71a ee7a 	blx	27f18c <_stack+0x1ff18c>
  364498:	1c01      	adds	r1, r0, #0
  36449a:	9806      	ldr	r0, [sp, #24]
  36449c:	f71a ed9e 	blx	27efdc <_stack+0x1fefdc>
  3644a0:	465a      	mov	r2, fp
  3644a2:	6a11      	ldr	r1, [r2, #32]
  3644a4:	62b0      	str	r0, [r6, #40]
  3644a6:	9813      	ldr	r0, [sp, #76]
  3644a8:	f71a ee70 	blx	27f18c <_stack+0x1ff18c>
  3644ac:	465b      	mov	r3, fp
  3644ae:	6a59      	ldr	r1, [r3, #36]
  3644b0:	900a      	str	r0, [sp, #40]
  3644b2:	9814      	ldr	r0, [sp, #80]
  3644b4:	f71a ee6a 	blx	27f18c <_stack+0x1ff18c>
  3644b8:	1c01      	adds	r1, r0, #0
  3644ba:	980a      	ldr	r0, [sp, #40]
  3644bc:	f71a ed8e 	blx	27efdc <_stack+0x1fefdc>
  3644c0:	465a      	mov	r2, fp
  3644c2:	9008      	str	r0, [sp, #32]
  3644c4:	6a91      	ldr	r1, [r2, #40]
  3644c6:	9815      	ldr	r0, [sp, #84]
  3644c8:	f71a ee60 	blx	27f18c <_stack+0x1ff18c>
  3644cc:	1c01      	adds	r1, r0, #0
  3644ce:	9808      	ldr	r0, [sp, #32]
  3644d0:	f71a ed84 	blx	27efdc <_stack+0x1fefdc>
  3644d4:	465b      	mov	r3, fp
  3644d6:	6ad9      	ldr	r1, [r3, #44]
  3644d8:	9007      	str	r0, [sp, #28]
  3644da:	6bf0      	ldr	r0, [r6, #60]
  3644dc:	f71a ee56 	blx	27f18c <_stack+0x1ff18c>
  3644e0:	1c01      	adds	r1, r0, #0
  3644e2:	9807      	ldr	r0, [sp, #28]
  3644e4:	f71a ed7a 	blx	27efdc <_stack+0x1fefdc>
  3644e8:	4659      	mov	r1, fp
  3644ea:	6b49      	ldr	r1, [r1, #52]
  3644ec:	465a      	mov	r2, fp
  3644ee:	6b12      	ldr	r2, [r2, #48]
  3644f0:	9107      	str	r1, [sp, #28]
  3644f2:	4659      	mov	r1, fp
  3644f4:	6bc9      	ldr	r1, [r1, #60]
  3644f6:	465b      	mov	r3, fp
  3644f8:	6b9b      	ldr	r3, [r3, #56]
  3644fa:	468b      	mov	fp, r1
  3644fc:	62f0      	str	r0, [r6, #44]
  3644fe:	1c11      	adds	r1, r2, #0
  364500:	980c      	ldr	r0, [sp, #48]
  364502:	9208      	str	r2, [sp, #32]
  364504:	930b      	str	r3, [sp, #44]
  364506:	f71a ee42 	blx	27f18c <_stack+0x1ff18c>
  36450a:	9907      	ldr	r1, [sp, #28]
  36450c:	900c      	str	r0, [sp, #48]
  36450e:	980d      	ldr	r0, [sp, #52]
  364510:	f71a ee3c 	blx	27f18c <_stack+0x1ff18c>
  364514:	1c01      	adds	r1, r0, #0
  364516:	980c      	ldr	r0, [sp, #48]
  364518:	f71a ed60 	blx	27efdc <_stack+0x1fefdc>
  36451c:	990b      	ldr	r1, [sp, #44]
  36451e:	900c      	str	r0, [sp, #48]
  364520:	980e      	ldr	r0, [sp, #56]
  364522:	f71a ee34 	blx	27f18c <_stack+0x1ff18c>
  364526:	1c01      	adds	r1, r0, #0
  364528:	980c      	ldr	r0, [sp, #48]
  36452a:	f71a ed58 	blx	27efdc <_stack+0x1fefdc>
  36452e:	4659      	mov	r1, fp
  364530:	900c      	str	r0, [sp, #48]
  364532:	6b30      	ldr	r0, [r6, #48]
  364534:	f71a ee2a 	blx	27f18c <_stack+0x1ff18c>
  364538:	1c01      	adds	r1, r0, #0
  36453a:	980c      	ldr	r0, [sp, #48]
  36453c:	f71a ed4e 	blx	27efdc <_stack+0x1fefdc>
  364540:	9908      	ldr	r1, [sp, #32]
  364542:	6330      	str	r0, [r6, #48]
  364544:	980f      	ldr	r0, [sp, #60]
  364546:	f71a ee22 	blx	27f18c <_stack+0x1ff18c>
  36454a:	900c      	str	r0, [sp, #48]
  36454c:	9805      	ldr	r0, [sp, #20]
  36454e:	9907      	ldr	r1, [sp, #28]
  364550:	f71a ee1c 	blx	27f18c <_stack+0x1ff18c>
  364554:	1c01      	adds	r1, r0, #0
  364556:	980c      	ldr	r0, [sp, #48]
  364558:	f71a ed40 	blx	27efdc <_stack+0x1fefdc>
  36455c:	990b      	ldr	r1, [sp, #44]
  36455e:	9005      	str	r0, [sp, #20]
  364560:	9810      	ldr	r0, [sp, #64]
  364562:	f71a ee14 	blx	27f18c <_stack+0x1ff18c>
  364566:	1c01      	adds	r1, r0, #0
  364568:	9805      	ldr	r0, [sp, #20]
  36456a:	f71a ed38 	blx	27efdc <_stack+0x1fefdc>
  36456e:	4659      	mov	r1, fp
  364570:	9005      	str	r0, [sp, #20]
  364572:	6b70      	ldr	r0, [r6, #52]
  364574:	f71a ee0a 	blx	27f18c <_stack+0x1ff18c>
  364578:	1c01      	adds	r1, r0, #0
  36457a:	9805      	ldr	r0, [sp, #20]
  36457c:	f71a ed2e 	blx	27efdc <_stack+0x1fefdc>
  364580:	9908      	ldr	r1, [sp, #32]
  364582:	6370      	str	r0, [r6, #52]
  364584:	9811      	ldr	r0, [sp, #68]
  364586:	f71a ee02 	blx	27f18c <_stack+0x1ff18c>
  36458a:	9907      	ldr	r1, [sp, #28]
  36458c:	9005      	str	r0, [sp, #20]
  36458e:	9812      	ldr	r0, [sp, #72]
  364590:	f71a edfc 	blx	27f18c <_stack+0x1ff18c>
  364594:	1c01      	adds	r1, r0, #0
  364596:	9805      	ldr	r0, [sp, #20]
  364598:	f71a ed20 	blx	27efdc <_stack+0x1fefdc>
  36459c:	1c01      	adds	r1, r0, #0
  36459e:	980b      	ldr	r0, [sp, #44]
  3645a0:	f71a ed1c 	blx	27efdc <_stack+0x1fefdc>
  3645a4:	4659      	mov	r1, fp
  3645a6:	9005      	str	r0, [sp, #20]
  3645a8:	6bb0      	ldr	r0, [r6, #56]
  3645aa:	f71a edf0 	blx	27f18c <_stack+0x1ff18c>
  3645ae:	1c01      	adds	r1, r0, #0
  3645b0:	9805      	ldr	r0, [sp, #20]
  3645b2:	f71a ed14 	blx	27efdc <_stack+0x1fefdc>
  3645b6:	9908      	ldr	r1, [sp, #32]
  3645b8:	63b0      	str	r0, [r6, #56]
  3645ba:	9813      	ldr	r0, [sp, #76]
  3645bc:	f71a ede6 	blx	27f18c <_stack+0x1ff18c>
  3645c0:	9907      	ldr	r1, [sp, #28]
  3645c2:	9005      	str	r0, [sp, #20]
  3645c4:	9814      	ldr	r0, [sp, #80]
  3645c6:	f71a ede2 	blx	27f18c <_stack+0x1ff18c>
  3645ca:	1c01      	adds	r1, r0, #0
  3645cc:	9805      	ldr	r0, [sp, #20]
  3645ce:	f71a ed06 	blx	27efdc <_stack+0x1fefdc>
  3645d2:	9005      	str	r0, [sp, #20]
  3645d4:	990b      	ldr	r1, [sp, #44]
  3645d6:	9815      	ldr	r0, [sp, #84]
  3645d8:	f71a edd8 	blx	27f18c <_stack+0x1ff18c>
  3645dc:	1c01      	adds	r1, r0, #0
  3645de:	9805      	ldr	r0, [sp, #20]
  3645e0:	f71a ecfc 	blx	27efdc <_stack+0x1fefdc>
  3645e4:	4659      	mov	r1, fp
  3645e6:	9005      	str	r0, [sp, #20]
  3645e8:	6bf0      	ldr	r0, [r6, #60]
  3645ea:	f71a edd0 	blx	27f18c <_stack+0x1ff18c>
  3645ee:	1c01      	adds	r1, r0, #0
  3645f0:	9805      	ldr	r0, [sp, #20]
  3645f2:	f71a ecf4 	blx	27efdc <_stack+0x1fefdc>
  3645f6:	63f0      	str	r0, [r6, #60]
  3645f8:	9909      	ldr	r1, [sp, #36]
  3645fa:	4a1f      	ldr	r2, [pc, #124]	(364678 <_ZNK7ASprite11PaintModuleEiiii+0x744>)
  3645fc:	588b      	ldr	r3, [r1, r2]
  3645fe:	4693      	mov	fp, r2
  364600:	2101      	movs	r1, #1
  364602:	6918      	ldr	r0, [r3, #16]
  364604:	1c32      	adds	r2, r6, #0
  364606:	465e      	mov	r6, fp
  364608:	6803      	ldr	r3, [r0, #0]
  36460a:	6cdb      	ldr	r3, [r3, #76]
  36460c:	4798      	blx	r3
  36460e:	9a09      	ldr	r2, [sp, #36]
  364610:	1c21      	adds	r1, r4, #0
  364612:	68bc      	ldr	r4, [r7, #8]
  364614:	5993      	ldr	r3, [r2, r6]
  364616:	310c      	adds	r1, #12
  364618:	6958      	ldr	r0, [r3, #20]
  36461a:	9b2b      	ldr	r3, [sp, #172]
  36461c:	1ae4      	subs	r4, r4, r3
  36461e:	17e2      	asrs	r2, r4, #31
  364620:	18a4      	adds	r4, r4, r2
  364622:	687b      	ldr	r3, [r7, #4]
  364624:	4054      	eors	r4, r2
  364626:	68fa      	ldr	r2, [r7, #12]
  364628:	4444      	add	r4, r8
  36462a:	1ad3      	subs	r3, r2, r3
  36462c:	17de      	asrs	r6, r3, #31
  36462e:	199b      	adds	r3, r3, r6
  364630:	4073      	eors	r3, r6
  364632:	aa27      	add	r2, sp, #156
  364634:	4646      	mov	r6, r8
  364636:	4453      	add	r3, sl
  364638:	60d3      	str	r3, [r2, #12]
  36463a:	9627      	str	r6, [sp, #156]
  36463c:	464b      	mov	r3, r9
  36463e:	4656      	mov	r6, sl
  364640:	6056      	str	r6, [r2, #4]
  364642:	6094      	str	r4, [r2, #8]
  364644:	9300      	str	r3, [sp, #0]
  364646:	4b0d      	ldr	r3, [pc, #52]	(36467c <_ZNK7ASprite11PaintModuleEiiii+0x748>)
  364648:	58eb      	ldr	r3, [r5, r3]
  36464a:	681b      	ldr	r3, [r3, #0]
  36464c:	9301      	str	r3, [sp, #4]
  36464e:	2300      	movs	r3, #0
  364650:	9302      	str	r3, [sp, #8]
  364652:	1c3b      	adds	r3, r7, #0
  364654:	f103 fe8c 	bl	468370 <_ZN6glitch5video9C2DDriver11draw2DImageERKN5boost13intrusive_ptrINS0_8ITextureEEERKNS_4core4rectIiEESC_PSB_PKNS0_6SColorEb>
  364658:	e512      	b.n	364080 <_ZNK7ASprite11PaintModuleEiiii+0x14c>
  36465a:	469b      	mov	fp, r3
  36465c:	e4b0      	b.n	363fc0 <_ZNK7ASprite11PaintModuleEiiii+0x8c>
  36465e:	1c16      	adds	r6, r2, #0
  364660:	e4a9      	b.n	363fb6 <_ZNK7ASprite11PaintModuleEiiii+0x82>
  364662:	465a      	mov	r2, fp
  364664:	9234      	str	r2, [sp, #208]
  364666:	9233      	str	r2, [sp, #204]
  364668:	9205      	str	r2, [sp, #20]
  36466a:	920c      	str	r2, [sp, #48]
  36466c:	e572      	b.n	364154 <_ZNK7ASprite11PaintModuleEiiii+0x220>
  36466e:	68e6      	ldr	r6, [r4, #12]
  364670:	4273      	negs	r3, r6
  364672:	415e      	adcs	r6, r3
  364674:	e4ea      	b.n	36404c <_ZNK7ASprite11PaintModuleEiiii+0x118>
  364676:	46c0      	nop			(mov r8, r8)
  364678:	000179bc 	.word	0x000179bc
  36467c:	000017cc 	.word	0x000017cc
