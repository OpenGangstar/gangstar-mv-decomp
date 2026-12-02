/* _ZN7Vehicle16getCollisionRectEPN6glitch4core8vector3dIfEEf
 * Vehicle::getCollisionRect(glitch::core::vector3d<float>*, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51606
 * Address: 0x00347f25  Size: 0x2b4
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51606
 * Status: analysis listing
 */

00347f24 <_ZN7Vehicle16getCollisionRectEPN6glitch4core8vector3dIfEEf>:
  347f24:	b5f0      	push	{r4, r5, r6, r7, lr}
  347f26:	465f      	mov	r7, fp
  347f28:	4656      	mov	r6, sl
  347f2a:	464d      	mov	r5, r9
  347f2c:	4644      	mov	r4, r8
  347f2e:	b4f0      	push	{r4, r5, r6, r7}
  347f30:	b099      	sub	sp, #100
  347f32:	9009      	str	r0, [sp, #36]
  347f34:	9106      	str	r1, [sp, #24]
  347f36:	9208      	str	r2, [sp, #32]
  347f38:	f757 fbf2 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  347f3c:	2800      	cmp	r0, #0
  347f3e:	d100      	bne.n	347f42 <_ZN7Vehicle16getCollisionRectEPN6glitch4core8vector3dIfEEf+0x1e>
  347f40:	e13f      	b.n	3481c2 <_ZN7Vehicle16getCollisionRectEPN6glitch4core8vector3dIfEEf+0x29e>
  347f42:	9809      	ldr	r0, [sp, #36]
  347f44:	2394      	movs	r3, #148
  347f46:	009b      	lsls	r3, r3, #2
  347f48:	58c3      	ldr	r3, [r0, r3]
  347f4a:	6e59      	ldr	r1, [r3, #100]
  347f4c:	4689      	mov	r9, r1
  347f4e:	2900      	cmp	r1, #0
  347f50:	d052      	beq.n	347ff8 <_ZN7Vehicle16getCollisionRectEPN6glitch4core8vector3dIfEEf+0xd4>
  347f52:	695c      	ldr	r4, [r3, #20]
  347f54:	68da      	ldr	r2, [r3, #12]
  347f56:	9404      	str	r4, [sp, #16]
  347f58:	6918      	ldr	r0, [r3, #16]
  347f5a:	4693      	mov	fp, r2
  347f5c:	466c      	mov	r4, sp
  347f5e:	9002      	str	r0, [sp, #8]
  347f60:	6999      	ldr	r1, [r3, #24]
  347f62:	344c      	adds	r4, #76
  347f64:	9101      	str	r1, [sp, #4]
  347f66:	685a      	ldr	r2, [r3, #4]
  347f68:	9200      	str	r2, [sp, #0]
  347f6a:	689b      	ldr	r3, [r3, #8]
  347f6c:	9405      	str	r4, [sp, #20]
  347f6e:	9303      	str	r3, [sp, #12]
  347f70:	466b      	mov	r3, sp
  347f72:	332c      	adds	r3, #44
  347f74:	9307      	str	r3, [sp, #28]
  347f76:	9c07      	ldr	r4, [sp, #28]
  347f78:	464d      	mov	r5, r9
  347f7a:	465e      	mov	r6, fp
  347f7c:	3558      	adds	r5, #88
  347f7e:	46cb      	mov	fp, r9
  347f80:	6869      	ldr	r1, [r5, #4]
  347f82:	6828      	ldr	r0, [r5, #0]
  347f84:	3508      	adds	r5, #8
  347f86:	468a      	mov	sl, r1
  347f88:	1c31      	adds	r1, r6, #0
  347f8a:	4680      	mov	r8, r0
  347f8c:	f737 e8fe 	blx	27f18c <_stack+0x1ff18c>
  347f90:	9904      	ldr	r1, [sp, #16]
  347f92:	1c07      	adds	r7, r0, #0
  347f94:	4650      	mov	r0, sl
  347f96:	f737 e8fa 	blx	27f18c <_stack+0x1ff18c>
  347f9a:	1c01      	adds	r1, r0, #0
  347f9c:	1c38      	adds	r0, r7, #0
  347f9e:	f737 e81e 	blx	27efdc <_stack+0x1fefdc>
  347fa2:	9902      	ldr	r1, [sp, #8]
  347fa4:	4681      	mov	r9, r0
  347fa6:	4640      	mov	r0, r8
  347fa8:	f737 e8f0 	blx	27f18c <_stack+0x1ff18c>
  347fac:	9901      	ldr	r1, [sp, #4]
  347fae:	1c07      	adds	r7, r0, #0
  347fb0:	4650      	mov	r0, sl
  347fb2:	f737 e8ec 	blx	27f18c <_stack+0x1ff18c>
  347fb6:	1c01      	adds	r1, r0, #0
  347fb8:	1c38      	adds	r0, r7, #0
  347fba:	f737 e810 	blx	27efdc <_stack+0x1fefdc>
  347fbe:	9903      	ldr	r1, [sp, #12]
  347fc0:	f737 e80c 	blx	27efdc <_stack+0x1fefdc>
  347fc4:	9900      	ldr	r1, [sp, #0]
  347fc6:	4680      	mov	r8, r0
  347fc8:	4648      	mov	r0, r9
  347fca:	f737 e808 	blx	27efdc <_stack+0x1fefdc>
  347fce:	4980      	ldr	r1, [pc, #512]	(3481d0 <_ZN7Vehicle16getCollisionRectEPN6glitch4core8vector3dIfEEf+0x2ac>)
  347fd0:	f737 e8dc 	blx	27f18c <_stack+0x1ff18c>
  347fd4:	1f27      	subs	r7, r4, #4
  347fd6:	6038      	str	r0, [r7, #0]
  347fd8:	497d      	ldr	r1, [pc, #500]	(3481d0 <_ZN7Vehicle16getCollisionRectEPN6glitch4core8vector3dIfEEf+0x2ac>)
  347fda:	4640      	mov	r0, r8
  347fdc:	f737 e8d6 	blx	27f18c <_stack+0x1ff18c>
  347fe0:	6020      	str	r0, [r4, #0]
  347fe2:	9a05      	ldr	r2, [sp, #20]
  347fe4:	3408      	adds	r4, #8
  347fe6:	42a2      	cmp	r2, r4
  347fe8:	d1ca      	bne.n	347f80 <_ZN7Vehicle16getCollisionRectEPN6glitch4core8vector3dIfEEf+0x5c>
  347fea:	46d9      	mov	r9, fp
  347fec:	464b      	mov	r3, r9
  347fee:	689b      	ldr	r3, [r3, #8]
  347ff0:	46b3      	mov	fp, r6
  347ff2:	4699      	mov	r9, r3
  347ff4:	2b00      	cmp	r3, #0
  347ff6:	d1be      	bne.n	347f76 <_ZN7Vehicle16getCollisionRectEPN6glitch4core8vector3dIfEEf+0x52>
  347ff8:	ab0a      	add	r3, sp, #40
  347ffa:	9c06      	ldr	r4, [sp, #24]
  347ffc:	685a      	ldr	r2, [r3, #4]
  347ffe:	990a      	ldr	r1, [sp, #40]
  348000:	1c26      	adds	r6, r4, #0
  348002:	6062      	str	r2, [r4, #4]
  348004:	2200      	movs	r2, #0
  348006:	60a2      	str	r2, [r4, #8]
  348008:	6021      	str	r1, [r4, #0]
  34800a:	6898      	ldr	r0, [r3, #8]
  34800c:	68d9      	ldr	r1, [r3, #12]
  34800e:	360c      	adds	r6, #12
  348010:	60b2      	str	r2, [r6, #8]
  348012:	6071      	str	r1, [r6, #4]
  348014:	60e0      	str	r0, [r4, #12]
  348016:	6918      	ldr	r0, [r3, #16]
  348018:	6959      	ldr	r1, [r3, #20]
  34801a:	1c25      	adds	r5, r4, #0
  34801c:	3518      	adds	r5, #24
  34801e:	60aa      	str	r2, [r5, #8]
  348020:	6069      	str	r1, [r5, #4]
  348022:	61a0      	str	r0, [r4, #24]
  348024:	9c06      	ldr	r4, [sp, #24]
  348026:	6999      	ldr	r1, [r3, #24]
  348028:	9806      	ldr	r0, [sp, #24]
  34802a:	69db      	ldr	r3, [r3, #28]
  34802c:	3424      	adds	r4, #36
  34802e:	60a2      	str	r2, [r4, #8]
  348030:	6063      	str	r3, [r4, #4]
  348032:	6241      	str	r1, [r0, #36]
  348034:	a915      	add	r1, sp, #84
  348036:	468a      	mov	sl, r1
  348038:	af12      	add	r7, sp, #72
  34803a:	1c08      	adds	r0, r1, #0
  34803c:	9909      	ldr	r1, [sp, #36]
  34803e:	f757 fbe5 	bl	29f80c <_ZNK11LevelObject8GetRightEv>
  348042:	1c38      	adds	r0, r7, #0
  348044:	9909      	ldr	r1, [sp, #36]
  348046:	f757 fbf5 	bl	29f834 <_ZNK11LevelObject8GetFrontEv>
  34804a:	9808      	ldr	r0, [sp, #32]
  34804c:	6879      	ldr	r1, [r7, #4]
  34804e:	f737 e89e 	blx	27f18c <_stack+0x1ff18c>
  348052:	4960      	ldr	r1, [pc, #384]	(3481d4 <_ZN7Vehicle16getCollisionRectEPN6glitch4core8vector3dIfEEf+0x2b0>)
  348054:	f737 e89a 	blx	27f18c <_stack+0x1ff18c>
  348058:	68b9      	ldr	r1, [r7, #8]
  34805a:	9003      	str	r0, [sp, #12]
  34805c:	9808      	ldr	r0, [sp, #32]
  34805e:	f737 e896 	blx	27f18c <_stack+0x1ff18c>
  348062:	495c      	ldr	r1, [pc, #368]	(3481d4 <_ZN7Vehicle16getCollisionRectEPN6glitch4core8vector3dIfEEf+0x2b0>)
  348064:	f737 e892 	blx	27f18c <_stack+0x1ff18c>
  348068:	9912      	ldr	r1, [sp, #72]
  34806a:	4680      	mov	r8, r0
  34806c:	9808      	ldr	r0, [sp, #32]
  34806e:	f737 e88e 	blx	27f18c <_stack+0x1ff18c>
  348072:	4958      	ldr	r1, [pc, #352]	(3481d4 <_ZN7Vehicle16getCollisionRectEPN6glitch4core8vector3dIfEEf+0x2b0>)
  348074:	f737 e88a 	blx	27f18c <_stack+0x1ff18c>
  348078:	9a06      	ldr	r2, [sp, #24]
  34807a:	1c07      	adds	r7, r0, #0
  34807c:	6811      	ldr	r1, [r2, #0]
  34807e:	f736 efae 	blx	27efdc <_stack+0x1fefdc>
  348082:	9b06      	ldr	r3, [sp, #24]
  348084:	9000      	str	r0, [sp, #0]
  348086:	6018      	str	r0, [r3, #0]
  348088:	6859      	ldr	r1, [r3, #4]
  34808a:	9803      	ldr	r0, [sp, #12]
  34808c:	f736 efa6 	blx	27efdc <_stack+0x1fefdc>
  348090:	9906      	ldr	r1, [sp, #24]
  348092:	9001      	str	r0, [sp, #4]
  348094:	6048      	str	r0, [r1, #4]
  348096:	9a06      	ldr	r2, [sp, #24]
  348098:	4640      	mov	r0, r8
  34809a:	6891      	ldr	r1, [r2, #8]
  34809c:	f736 ef9e 	blx	27efdc <_stack+0x1fefdc>
  3480a0:	9b06      	ldr	r3, [sp, #24]
  3480a2:	4652      	mov	r2, sl
  3480a4:	9002      	str	r0, [sp, #8]
  3480a6:	6098      	str	r0, [r3, #8]
  3480a8:	6851      	ldr	r1, [r2, #4]
  3480aa:	9808      	ldr	r0, [sp, #32]
  3480ac:	f737 e86e 	blx	27f18c <_stack+0x1ff18c>
  3480b0:	4653      	mov	r3, sl
  3480b2:	6899      	ldr	r1, [r3, #8]
  3480b4:	4681      	mov	r9, r0
  3480b6:	9808      	ldr	r0, [sp, #32]
  3480b8:	f737 e868 	blx	27f18c <_stack+0x1ff18c>
  3480bc:	9915      	ldr	r1, [sp, #84]
  3480be:	4683      	mov	fp, r0
  3480c0:	9808      	ldr	r0, [sp, #32]
  3480c2:	f737 e864 	blx	27f18c <_stack+0x1ff18c>
  3480c6:	4682      	mov	sl, r0
  3480c8:	4651      	mov	r1, sl
  3480ca:	9800      	ldr	r0, [sp, #0]
  3480cc:	f736 ef86 	blx	27efdc <_stack+0x1fefdc>
  3480d0:	9906      	ldr	r1, [sp, #24]
  3480d2:	6008      	str	r0, [r1, #0]
  3480d4:	9801      	ldr	r0, [sp, #4]
  3480d6:	4649      	mov	r1, r9
  3480d8:	f736 ef80 	blx	27efdc <_stack+0x1fefdc>
  3480dc:	9a06      	ldr	r2, [sp, #24]
  3480de:	4659      	mov	r1, fp
  3480e0:	6050      	str	r0, [r2, #4]
  3480e2:	9802      	ldr	r0, [sp, #8]
  3480e4:	f736 ef7a 	blx	27efdc <_stack+0x1fefdc>
  3480e8:	9b06      	ldr	r3, [sp, #24]
  3480ea:	68d9      	ldr	r1, [r3, #12]
  3480ec:	6098      	str	r0, [r3, #8]
  3480ee:	1c38      	adds	r0, r7, #0
  3480f0:	f736 ef74 	blx	27efdc <_stack+0x1fefdc>
  3480f4:	9906      	ldr	r1, [sp, #24]
  3480f6:	9000      	str	r0, [sp, #0]
  3480f8:	60c8      	str	r0, [r1, #12]
  3480fa:	9803      	ldr	r0, [sp, #12]
  3480fc:	6871      	ldr	r1, [r6, #4]
  3480fe:	f736 ef6e 	blx	27efdc <_stack+0x1fefdc>
  348102:	9001      	str	r0, [sp, #4]
  348104:	68b1      	ldr	r1, [r6, #8]
  348106:	6070      	str	r0, [r6, #4]
  348108:	4640      	mov	r0, r8
  34810a:	f736 ef68 	blx	27efdc <_stack+0x1fefdc>
  34810e:	9002      	str	r0, [sp, #8]
  348110:	60b0      	str	r0, [r6, #8]
  348112:	9800      	ldr	r0, [sp, #0]
  348114:	4651      	mov	r1, sl
  348116:	f736 ebc6 	blx	27e8a4 <_stack+0x1fe8a4>
  34811a:	9a06      	ldr	r2, [sp, #24]
  34811c:	4649      	mov	r1, r9
  34811e:	60d0      	str	r0, [r2, #12]
  348120:	9801      	ldr	r0, [sp, #4]
  348122:	f736 ebc0 	blx	27e8a4 <_stack+0x1fe8a4>
  348126:	6070      	str	r0, [r6, #4]
  348128:	9802      	ldr	r0, [sp, #8]
  34812a:	4659      	mov	r1, fp
  34812c:	f736 ebba 	blx	27e8a4 <_stack+0x1fe8a4>
  348130:	60b0      	str	r0, [r6, #8]
  348132:	9b06      	ldr	r3, [sp, #24]
  348134:	1c39      	adds	r1, r7, #0
  348136:	6998      	ldr	r0, [r3, #24]
  348138:	f736 ebb4 	blx	27e8a4 <_stack+0x1fe8a4>
  34813c:	1c06      	adds	r6, r0, #0
  34813e:	9806      	ldr	r0, [sp, #24]
  348140:	6186      	str	r6, [r0, #24]
  348142:	9903      	ldr	r1, [sp, #12]
  348144:	6868      	ldr	r0, [r5, #4]
  348146:	f736 ebae 	blx	27e8a4 <_stack+0x1fe8a4>
  34814a:	9000      	str	r0, [sp, #0]
  34814c:	4641      	mov	r1, r8
  34814e:	6068      	str	r0, [r5, #4]
  348150:	68a8      	ldr	r0, [r5, #8]
  348152:	f736 eba8 	blx	27e8a4 <_stack+0x1fe8a4>
  348156:	4651      	mov	r1, sl
  348158:	9001      	str	r0, [sp, #4]
  34815a:	60a8      	str	r0, [r5, #8]
  34815c:	1c30      	adds	r0, r6, #0
  34815e:	f736 eba2 	blx	27e8a4 <_stack+0x1fe8a4>
  348162:	9906      	ldr	r1, [sp, #24]
  348164:	6188      	str	r0, [r1, #24]
  348166:	9800      	ldr	r0, [sp, #0]
  348168:	4649      	mov	r1, r9
  34816a:	f736 eb9c 	blx	27e8a4 <_stack+0x1fe8a4>
  34816e:	4659      	mov	r1, fp
  348170:	6068      	str	r0, [r5, #4]
  348172:	9801      	ldr	r0, [sp, #4]
  348174:	f736 eb96 	blx	27e8a4 <_stack+0x1fe8a4>
  348178:	60a8      	str	r0, [r5, #8]
  34817a:	9a06      	ldr	r2, [sp, #24]
  34817c:	1c39      	adds	r1, r7, #0
  34817e:	6a50      	ldr	r0, [r2, #36]
  348180:	f736 eb90 	blx	27e8a4 <_stack+0x1fe8a4>
  348184:	9b06      	ldr	r3, [sp, #24]
  348186:	1c07      	adds	r7, r0, #0
  348188:	6258      	str	r0, [r3, #36]
  34818a:	9903      	ldr	r1, [sp, #12]
  34818c:	6860      	ldr	r0, [r4, #4]
  34818e:	f736 eb8a 	blx	27e8a4 <_stack+0x1fe8a4>
  348192:	4641      	mov	r1, r8
  348194:	1c06      	adds	r6, r0, #0
  348196:	6060      	str	r0, [r4, #4]
  348198:	68a0      	ldr	r0, [r4, #8]
  34819a:	f736 eb84 	blx	27e8a4 <_stack+0x1fe8a4>
  34819e:	4651      	mov	r1, sl
  3481a0:	1c05      	adds	r5, r0, #0
  3481a2:	60a0      	str	r0, [r4, #8]
  3481a4:	1c38      	adds	r0, r7, #0
  3481a6:	f736 ef1a 	blx	27efdc <_stack+0x1fefdc>
  3481aa:	9906      	ldr	r1, [sp, #24]
  3481ac:	6248      	str	r0, [r1, #36]
  3481ae:	4649      	mov	r1, r9
  3481b0:	1c30      	adds	r0, r6, #0
  3481b2:	f736 ef14 	blx	27efdc <_stack+0x1fefdc>
  3481b6:	4659      	mov	r1, fp
  3481b8:	6060      	str	r0, [r4, #4]
  3481ba:	1c28      	adds	r0, r5, #0
  3481bc:	f736 ef0e 	blx	27efdc <_stack+0x1fefdc>
  3481c0:	60a0      	str	r0, [r4, #8]
  3481c2:	b019      	add	sp, #100
  3481c4:	bc3c      	pop	{r2, r3, r4, r5}
  3481c6:	4690      	mov	r8, r2
  3481c8:	4699      	mov	r9, r3
  3481ca:	46a2      	mov	sl, r4
  3481cc:	46ab      	mov	fp, r5
  3481ce:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3481d0:	42c80000 	.word	0x42c80000
  3481d4:	40400000 	.word	0x40400000
