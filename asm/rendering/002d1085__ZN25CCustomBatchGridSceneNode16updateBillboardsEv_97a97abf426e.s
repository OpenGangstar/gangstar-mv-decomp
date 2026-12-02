/* _ZN25CCustomBatchGridSceneNode16updateBillboardsEv
 * CCustomBatchGridSceneNode::updateBillboards()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52104
 * Address: 0x002d1085  Size: 0x598
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomBatchGridSceneNode
 * Source file candidate: CCustomBatchGridSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52104
 * Status: analysis listing
 */

002d1084 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv>:
  2d1084:	b5f0      	push	{r4, r5, r6, r7, lr}
  2d1086:	465f      	mov	r7, fp
  2d1088:	4656      	mov	r6, sl
  2d108a:	464d      	mov	r5, r9
  2d108c:	4644      	mov	r4, r8
  2d108e:	b4f0      	push	{r4, r5, r6, r7}
  2d1090:	b09b      	sub	sp, #108
  2d1092:	900a      	str	r0, [sp, #40]
  2d1094:	f7b1 f9b8 	bl	282408 <_ZN11Application11GetInstanceEv>
  2d1098:	4bd8      	ldr	r3, [pc, #864]	(2d13fc <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x378>)
  2d109a:	58c3      	ldr	r3, [r0, r3]
  2d109c:	69da      	ldr	r2, [r3, #28]
  2d109e:	23e4      	movs	r3, #228
  2d10a0:	58d3      	ldr	r3, [r2, r3]
  2d10a2:	2b00      	cmp	r3, #0
  2d10a4:	d100      	bne.n	2d10a8 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x24>
  2d10a6:	e1c6      	b.n	2d1436 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x3b2>
  2d10a8:	980a      	ldr	r0, [sp, #40]
  2d10aa:	22ee      	movs	r2, #238
  2d10ac:	23ec      	movs	r3, #236
  2d10ae:	0052      	lsls	r2, r2, #1
  2d10b0:	005b      	lsls	r3, r3, #1
  2d10b2:	5882      	ldr	r2, [r0, r2]
  2d10b4:	58c3      	ldr	r3, [r0, r3]
  2d10b6:	1ad3      	subs	r3, r2, r3
  2d10b8:	4ad1      	ldr	r2, [pc, #836]	(2d1400 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x37c>)
  2d10ba:	109b      	asrs	r3, r3, #2
  2d10bc:	4353      	muls	r3, r2
  2d10be:	2b00      	cmp	r3, #0
  2d10c0:	d100      	bne.n	2d10c4 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x40>
  2d10c2:	e1b8      	b.n	2d1436 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x3b2>
  2d10c4:	2396      	movs	r3, #150
  2d10c6:	005b      	lsls	r3, r3, #1
  2d10c8:	58c6      	ldr	r6, [r0, r3]
  2d10ca:	2e00      	cmp	r6, #0
  2d10cc:	d002      	beq.n	2d10d4 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x50>
  2d10ce:	6873      	ldr	r3, [r6, #4]
  2d10d0:	3301      	adds	r3, #1
  2d10d2:	6073      	str	r3, [r6, #4]
  2d10d4:	4669      	mov	r1, sp
  2d10d6:	315c      	adds	r1, #92
  2d10d8:	2400      	movs	r4, #0
  2d10da:	604c      	str	r4, [r1, #4]
  2d10dc:	608c      	str	r4, [r1, #8]
  2d10de:	9109      	str	r1, [sp, #36]
  2d10e0:	9417      	str	r4, [sp, #92]
  2d10e2:	f7b1 f991 	bl	282408 <_ZN11Application11GetInstanceEv>
  2d10e6:	4dc5      	ldr	r5, [pc, #788]	(2d13fc <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x378>)
  2d10e8:	27e4      	movs	r7, #228
  2d10ea:	5943      	ldr	r3, [r0, r5]
  2d10ec:	69db      	ldr	r3, [r3, #28]
  2d10ee:	59d8      	ldr	r0, [r3, r7]
  2d10f0:	23a0      	movs	r3, #160
  2d10f2:	6802      	ldr	r2, [r0, #0]
  2d10f4:	58d3      	ldr	r3, [r2, r3]
  2d10f6:	4798      	blx	r3
  2d10f8:	6802      	ldr	r2, [r0, #0]
  2d10fa:	920c      	str	r2, [sp, #48]
  2d10fc:	6840      	ldr	r0, [r0, #4]
  2d10fe:	900d      	str	r0, [sp, #52]
  2d1100:	f7b1 f982 	bl	282408 <_ZN11Application11GetInstanceEv>
  2d1104:	5943      	ldr	r3, [r0, r5]
  2d1106:	69db      	ldr	r3, [r3, #28]
  2d1108:	59d8      	ldr	r0, [r3, r7]
  2d110a:	2384      	movs	r3, #132
  2d110c:	005b      	lsls	r3, r3, #1
  2d110e:	6802      	ldr	r2, [r0, #0]
  2d1110:	58d3      	ldr	r3, [r2, r3]
  2d1112:	4798      	blx	r3
  2d1114:	990d      	ldr	r1, [sp, #52]
  2d1116:	4680      	mov	r8, r0
  2d1118:	6840      	ldr	r0, [r0, #4]
  2d111a:	f7ad ebc4 	blx	27e8a4 <_stack+0x1fe8a4>
  2d111e:	466b      	mov	r3, sp
  2d1120:	3350      	adds	r3, #80
  2d1122:	9304      	str	r3, [sp, #16]
  2d1124:	4641      	mov	r1, r8
  2d1126:	4682      	mov	sl, r0
  2d1128:	6808      	ldr	r0, [r1, #0]
  2d112a:	990c      	ldr	r1, [sp, #48]
  2d112c:	f7ad ebba 	blx	27e8a4 <_stack+0x1fe8a4>
  2d1130:	9a04      	ldr	r2, [sp, #16]
  2d1132:	4653      	mov	r3, sl
  2d1134:	9014      	str	r0, [sp, #80]
  2d1136:	6053      	str	r3, [r2, #4]
  2d1138:	6094      	str	r4, [r2, #8]
  2d113a:	1c10      	adds	r0, r2, #0
  2d113c:	f7be fe9c 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2d1140:	f7b1 f962 	bl	282408 <_ZN11Application11GetInstanceEv>
  2d1144:	5943      	ldr	r3, [r0, r5]
  2d1146:	69db      	ldr	r3, [r3, #28]
  2d1148:	59d8      	ldr	r0, [r3, r7]
  2d114a:	2390      	movs	r3, #144
  2d114c:	005b      	lsls	r3, r3, #1
  2d114e:	6802      	ldr	r2, [r0, #0]
  2d1150:	58d3      	ldr	r3, [r2, r3]
  2d1152:	4798      	blx	r3
  2d1154:	21ff      	movs	r1, #255
  2d1156:	0589      	lsls	r1, r1, #22
  2d1158:	1c05      	adds	r5, r0, #0
  2d115a:	f7ae e818 	blx	27f18c <_stack+0x1ff18c>
  2d115e:	1c01      	adds	r1, r0, #0
  2d1160:	1c28      	adds	r0, r5, #0
  2d1162:	f7ae e814 	blx	27f18c <_stack+0x1ff18c>
  2d1166:	900e      	str	r0, [sp, #56]
  2d1168:	980a      	ldr	r0, [sp, #40]
  2d116a:	23ec      	movs	r3, #236
  2d116c:	005b      	lsls	r3, r3, #1
  2d116e:	58c2      	ldr	r2, [r0, r3]
  2d1170:	23ee      	movs	r3, #238
  2d1172:	005b      	lsls	r3, r3, #1
  2d1174:	58c3      	ldr	r3, [r0, r3]
  2d1176:	49a2      	ldr	r1, [pc, #648]	(2d1400 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x37c>)
  2d1178:	1a9b      	subs	r3, r3, r2
  2d117a:	109b      	asrs	r3, r3, #2
  2d117c:	434b      	muls	r3, r1
  2d117e:	2b00      	cmp	r3, #0
  2d1180:	d100      	bne.n	2d1184 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x100>
  2d1182:	e153      	b.n	2d142c <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x3a8>
  2d1184:	2400      	movs	r4, #0
  2d1186:	9408      	str	r4, [sp, #32]
  2d1188:	9413      	str	r4, [sp, #76]
  2d118a:	9b08      	ldr	r3, [sp, #32]
  2d118c:	2000      	movs	r0, #0
  2d118e:	4680      	mov	r8, r0
  2d1190:	18d1      	adds	r1, r2, r3
  2d1192:	680b      	ldr	r3, [r1, #0]
  2d1194:	6849      	ldr	r1, [r1, #4]
  2d1196:	1ac9      	subs	r1, r1, r3
  2d1198:	1089      	asrs	r1, r1, #2
  2d119a:	2900      	cmp	r1, #0
  2d119c:	d114      	bne.n	2d11c8 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x144>
  2d119e:	e133      	b.n	2d1408 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x384>
  2d11a0:	2c00      	cmp	r4, #0
  2d11a2:	d002      	beq.n	2d11aa <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x126>
  2d11a4:	1c20      	adds	r0, r4, #0
  2d11a6:	f7b0 ffa1 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2d11aa:	990a      	ldr	r1, [sp, #40]
  2d11ac:	23ec      	movs	r3, #236
  2d11ae:	005b      	lsls	r3, r3, #1
  2d11b0:	58ca      	ldr	r2, [r1, r3]
  2d11b2:	9b08      	ldr	r3, [sp, #32]
  2d11b4:	2001      	movs	r0, #1
  2d11b6:	4480      	add	r8, r0
  2d11b8:	18d1      	adds	r1, r2, r3
  2d11ba:	680b      	ldr	r3, [r1, #0]
  2d11bc:	6849      	ldr	r1, [r1, #4]
  2d11be:	1ac9      	subs	r1, r1, r3
  2d11c0:	1089      	asrs	r1, r1, #2
  2d11c2:	4588      	cmp	r8, r1
  2d11c4:	d300      	bcc.n	2d11c8 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x144>
  2d11c6:	e11f      	b.n	2d1408 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x384>
  2d11c8:	4641      	mov	r1, r8
  2d11ca:	008a      	lsls	r2, r1, #2
  2d11cc:	58d5      	ldr	r5, [r2, r3]
  2d11ce:	6973      	ldr	r3, [r6, #20]
  2d11d0:	686a      	ldr	r2, [r5, #4]
  2d11d2:	00d2      	lsls	r2, r2, #3
  2d11d4:	189a      	adds	r2, r3, r2
  2d11d6:	6811      	ldr	r1, [r2, #0]
  2d11d8:	6a33      	ldr	r3, [r6, #32]
  2d11da:	6852      	ldr	r2, [r2, #4]
  2d11dc:	0088      	lsls	r0, r1, #2
  2d11de:	1841      	adds	r1, r0, r1
  2d11e0:	0089      	lsls	r1, r1, #2
  2d11e2:	1859      	adds	r1, r3, r1
  2d11e4:	8989      	ldrh	r1, [r1, #12]
  2d11e6:	188a      	adds	r2, r1, r2
  2d11e8:	6f31      	ldr	r1, [r6, #112]
  2d11ea:	434a      	muls	r2, r1
  2d11ec:	68b1      	ldr	r1, [r6, #8]
  2d11ee:	188a      	adds	r2, r1, r2
  2d11f0:	6811      	ldr	r1, [r2, #0]
  2d11f2:	6852      	ldr	r2, [r2, #4]
  2d11f4:	6809      	ldr	r1, [r1, #0]
  2d11f6:	00d2      	lsls	r2, r2, #3
  2d11f8:	5852      	ldr	r2, [r2, r1]
  2d11fa:	0091      	lsls	r1, r2, #2
  2d11fc:	188a      	adds	r2, r1, r2
  2d11fe:	0092      	lsls	r2, r2, #2
  2d1200:	58d4      	ldr	r4, [r2, r3]
  2d1202:	2c00      	cmp	r4, #0
  2d1204:	d002      	beq.n	2d120c <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x188>
  2d1206:	6863      	ldr	r3, [r4, #4]
  2d1208:	3301      	adds	r3, #1
  2d120a:	6063      	str	r3, [r4, #4]
  2d120c:	68ef      	ldr	r7, [r5, #12]
  2d120e:	68ba      	ldr	r2, [r7, #8]
  2d1210:	9202      	str	r2, [sp, #8]
  2d1212:	697b      	ldr	r3, [r7, #20]
  2d1214:	9301      	str	r3, [sp, #4]
  2d1216:	68f9      	ldr	r1, [r7, #12]
  2d1218:	6838      	ldr	r0, [r7, #0]
  2d121a:	f7ad eee0 	blx	27efdc <_stack+0x1fefdc>
  2d121e:	21fc      	movs	r1, #252
  2d1220:	0589      	lsls	r1, r1, #22
  2d1222:	f7ad efb4 	blx	27f18c <_stack+0x1ff18c>
  2d1226:	6939      	ldr	r1, [r7, #16]
  2d1228:	4683      	mov	fp, r0
  2d122a:	6878      	ldr	r0, [r7, #4]
  2d122c:	f7ad eed6 	blx	27efdc <_stack+0x1fefdc>
  2d1230:	21fc      	movs	r1, #252
  2d1232:	0589      	lsls	r1, r1, #22
  2d1234:	f7ad efaa 	blx	27f18c <_stack+0x1ff18c>
  2d1238:	4681      	mov	r9, r0
  2d123a:	8ca8      	ldrh	r0, [r5, #36]
  2d123c:	990c      	ldr	r1, [sp, #48]
  2d123e:	9000      	str	r0, [sp, #0]
  2d1240:	8ced      	ldrh	r5, [r5, #38]
  2d1242:	4658      	mov	r0, fp
  2d1244:	9503      	str	r5, [sp, #12]
  2d1246:	f7ad eb2e 	blx	27e8a4 <_stack+0x1fe8a4>
  2d124a:	990d      	ldr	r1, [sp, #52]
  2d124c:	1c05      	adds	r5, r0, #0
  2d124e:	4648      	mov	r0, r9
  2d1250:	f7ad eb28 	blx	27e8a4 <_stack+0x1fe8a4>
  2d1254:	1c29      	adds	r1, r5, #0
  2d1256:	1c07      	adds	r7, r0, #0
  2d1258:	1c28      	adds	r0, r5, #0
  2d125a:	f7ad ef98 	blx	27f18c <_stack+0x1ff18c>
  2d125e:	1c39      	adds	r1, r7, #0
  2d1260:	4682      	mov	sl, r0
  2d1262:	1c38      	adds	r0, r7, #0
  2d1264:	f7ad ef92 	blx	27f18c <_stack+0x1ff18c>
  2d1268:	1c01      	adds	r1, r0, #0
  2d126a:	4650      	mov	r0, sl
  2d126c:	f7ad eeb6 	blx	27efdc <_stack+0x1fefdc>
  2d1270:	1c01      	adds	r1, r0, #0
  2d1272:	980e      	ldr	r0, [sp, #56]
  2d1274:	f7ad edaa 	blx	27edcc <_stack+0x1fedcc>
  2d1278:	2800      	cmp	r0, #0
  2d127a:	d191      	bne.n	2d11a0 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x11c>
  2d127c:	9a04      	ldr	r2, [sp, #16]
  2d127e:	1c28      	adds	r0, r5, #0
  2d1280:	6811      	ldr	r1, [r2, #0]
  2d1282:	f7ad ef84 	blx	27f18c <_stack+0x1ff18c>
  2d1286:	9b04      	ldr	r3, [sp, #16]
  2d1288:	1c05      	adds	r5, r0, #0
  2d128a:	1c38      	adds	r0, r7, #0
  2d128c:	6859      	ldr	r1, [r3, #4]
  2d128e:	f7ad ef7e 	blx	27f18c <_stack+0x1ff18c>
  2d1292:	1c01      	adds	r1, r0, #0
  2d1294:	1c28      	adds	r0, r5, #0
  2d1296:	f7ad eea2 	blx	27efdc <_stack+0x1fefdc>
  2d129a:	2100      	movs	r1, #0
  2d129c:	f7ad eca0 	blx	27ebe0 <_stack+0x1febe0>
  2d12a0:	2800      	cmp	r0, #0
  2d12a2:	d000      	beq.n	2d12a6 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x222>
  2d12a4:	e77c      	b.n	2d11a0 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x11c>
  2d12a6:	68a0      	ldr	r0, [r4, #8]
  2d12a8:	9011      	str	r0, [sp, #68]
  2d12aa:	9911      	ldr	r1, [sp, #68]
  2d12ac:	3014      	adds	r0, #20
  2d12ae:	900b      	str	r0, [sp, #44]
  2d12b0:	6948      	ldr	r0, [r1, #20]
  2d12b2:	2105      	movs	r1, #5
  2d12b4:	f15a f93c 	bl	42b530 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSE>
  2d12b8:	9a0b      	ldr	r2, [sp, #44]
  2d12ba:	6853      	ldr	r3, [r2, #4]
  2d12bc:	18c3      	adds	r3, r0, r3
  2d12be:	9307      	str	r3, [sp, #28]
  2d12c0:	89d5      	ldrh	r5, [r2, #14]
  2d12c2:	9800      	ldr	r0, [sp, #0]
  2d12c4:	9907      	ldr	r1, [sp, #28]
  2d12c6:	1c03      	adds	r3, r0, #0
  2d12c8:	436b      	muls	r3, r5
  2d12ca:	1c07      	adds	r7, r0, #0
  2d12cc:	18cb      	adds	r3, r1, r3
  2d12ce:	9305      	str	r3, [sp, #20]
  2d12d0:	1c03      	adds	r3, r0, #0
  2d12d2:	3301      	adds	r3, #1
  2d12d4:	436b      	muls	r3, r5
  2d12d6:	18cb      	adds	r3, r1, r3
  2d12d8:	681a      	ldr	r2, [r3, #0]
  2d12da:	9905      	ldr	r1, [sp, #20]
  2d12dc:	9206      	str	r2, [sp, #24]
  2d12de:	6858      	ldr	r0, [r3, #4]
  2d12e0:	900f      	str	r0, [sp, #60]
  2d12e2:	689b      	ldr	r3, [r3, #8]
  2d12e4:	6888      	ldr	r0, [r1, #8]
  2d12e6:	1c19      	adds	r1, r3, #0
  2d12e8:	469a      	mov	sl, r3
  2d12ea:	f7ad eadc 	blx	27e8a4 <_stack+0x1fe8a4>
  2d12ee:	9b00      	ldr	r3, [sp, #0]
  2d12f0:	9a07      	ldr	r2, [sp, #28]
  2d12f2:	9010      	str	r0, [sp, #64]
  2d12f4:	3302      	adds	r3, #2
  2d12f6:	435d      	muls	r5, r3
  2d12f8:	4651      	mov	r1, sl
  2d12fa:	1955      	adds	r5, r2, r5
  2d12fc:	68a8      	ldr	r0, [r5, #8]
  2d12fe:	f7ad ead2 	blx	27e8a4 <_stack+0x1fe8a4>
  2d1302:	9906      	ldr	r1, [sp, #24]
  2d1304:	4682      	mov	sl, r0
  2d1306:	6828      	ldr	r0, [r5, #0]
  2d1308:	f7ad eacc 	blx	27e8a4 <_stack+0x1fe8a4>
  2d130c:	9b10      	ldr	r3, [sp, #64]
  2d130e:	2280      	movs	r2, #128
  2d1310:	0612      	lsls	r2, r2, #24
  2d1312:	1899      	adds	r1, r3, r2
  2d1314:	f7ad ef3a 	blx	27f18c <_stack+0x1ff18c>
  2d1318:	9b05      	ldr	r3, [sp, #20]
  2d131a:	9012      	str	r0, [sp, #72]
  2d131c:	9906      	ldr	r1, [sp, #24]
  2d131e:	6818      	ldr	r0, [r3, #0]
  2d1320:	f7ad eac0 	blx	27e8a4 <_stack+0x1fe8a4>
  2d1324:	4651      	mov	r1, sl
  2d1326:	f7ad ef32 	blx	27f18c <_stack+0x1ff18c>
  2d132a:	1c01      	adds	r1, r0, #0
  2d132c:	9812      	ldr	r0, [sp, #72]
  2d132e:	f7ad ee56 	blx	27efdc <_stack+0x1fefdc>
  2d1332:	2180      	movs	r1, #128
  2d1334:	9a05      	ldr	r2, [sp, #20]
  2d1336:	0609      	lsls	r1, r1, #24
  2d1338:	1841      	adds	r1, r0, r1
  2d133a:	9106      	str	r1, [sp, #24]
  2d133c:	6850      	ldr	r0, [r2, #4]
  2d133e:	990f      	ldr	r1, [sp, #60]
  2d1340:	f7ad eab0 	blx	27e8a4 <_stack+0x1fe8a4>
  2d1344:	2380      	movs	r3, #128
  2d1346:	061b      	lsls	r3, r3, #24
  2d1348:	18c1      	adds	r1, r0, r3
  2d134a:	4650      	mov	r0, sl
  2d134c:	f7ad ef1e 	blx	27f18c <_stack+0x1ff18c>
  2d1350:	990f      	ldr	r1, [sp, #60]
  2d1352:	4682      	mov	sl, r0
  2d1354:	6868      	ldr	r0, [r5, #4]
  2d1356:	f7ad eaa6 	blx	27e8a4 <_stack+0x1fe8a4>
  2d135a:	1c01      	adds	r1, r0, #0
  2d135c:	9810      	ldr	r0, [sp, #64]
  2d135e:	f7ad ef16 	blx	27f18c <_stack+0x1ff18c>
  2d1362:	1c01      	adds	r1, r0, #0
  2d1364:	4650      	mov	r0, sl
  2d1366:	f7ad ee3a 	blx	27efdc <_stack+0x1fefdc>
  2d136a:	9a09      	ldr	r2, [sp, #36]
  2d136c:	2180      	movs	r1, #128
  2d136e:	0609      	lsls	r1, r1, #24
  2d1370:	1840      	adds	r0, r0, r1
  2d1372:	6010      	str	r0, [r2, #0]
  2d1374:	9b06      	ldr	r3, [sp, #24]
  2d1376:	2000      	movs	r0, #0
  2d1378:	6090      	str	r0, [r2, #8]
  2d137a:	6053      	str	r3, [r2, #4]
  2d137c:	1c10      	adds	r0, r2, #0
  2d137e:	f7be fd7b 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2d1382:	9a09      	ldr	r2, [sp, #36]
  2d1384:	9904      	ldr	r1, [sp, #16]
  2d1386:	6808      	ldr	r0, [r1, #0]
  2d1388:	6811      	ldr	r1, [r2, #0]
  2d138a:	f7ad ef00 	blx	27f18c <_stack+0x1ff18c>
  2d138e:	9b04      	ldr	r3, [sp, #16]
  2d1390:	9a09      	ldr	r2, [sp, #36]
  2d1392:	1c05      	adds	r5, r0, #0
  2d1394:	6858      	ldr	r0, [r3, #4]
  2d1396:	6851      	ldr	r1, [r2, #4]
  2d1398:	f7ad eef8 	blx	27f18c <_stack+0x1ff18c>
  2d139c:	1c01      	adds	r1, r0, #0
  2d139e:	1c28      	adds	r0, r5, #0
  2d13a0:	f7ad ee1c 	blx	27efdc <_stack+0x1fefdc>
  2d13a4:	9b04      	ldr	r3, [sp, #16]
  2d13a6:	9a09      	ldr	r2, [sp, #36]
  2d13a8:	1c05      	adds	r5, r0, #0
  2d13aa:	6898      	ldr	r0, [r3, #8]
  2d13ac:	6891      	ldr	r1, [r2, #8]
  2d13ae:	f7ad eeee 	blx	27f18c <_stack+0x1ff18c>
  2d13b2:	1c01      	adds	r1, r0, #0
  2d13b4:	1c28      	adds	r0, r5, #0
  2d13b6:	f7ad ee12 	blx	27efdc <_stack+0x1fefdc>
  2d13ba:	4912      	ldr	r1, [pc, #72]	(2d1404 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x380>)
  2d13bc:	1c05      	adds	r5, r0, #0
  2d13be:	f7ad ec10 	blx	27ebe0 <_stack+0x1febe0>
  2d13c2:	2800      	cmp	r0, #0
  2d13c4:	d13e      	bne.n	2d1444 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x3c0>
  2d13c6:	21fe      	movs	r1, #254
  2d13c8:	1c28      	adds	r0, r5, #0
  2d13ca:	0589      	lsls	r1, r1, #22
  2d13cc:	f7ad ec08 	blx	27ebe0 <_stack+0x1febe0>
  2d13d0:	2800      	cmp	r0, #0
  2d13d2:	d000      	beq.n	2d13d6 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x352>
  2d13d4:	e10c      	b.n	2d15f0 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x56c>
  2d13d6:	9b07      	ldr	r3, [sp, #28]
  2d13d8:	2b00      	cmp	r3, #0
  2d13da:	d100      	bne.n	2d13de <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x35a>
  2d13dc:	e6e0      	b.n	2d11a0 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x11c>
  2d13de:	9811      	ldr	r0, [sp, #68]
  2d13e0:	221f      	movs	r2, #31
  2d13e2:	6945      	ldr	r5, [r0, #20]
  2d13e4:	7deb      	ldrb	r3, [r5, #23]
  2d13e6:	401a      	ands	r2, r3
  2d13e8:	2a01      	cmp	r2, #1
  2d13ea:	d800      	bhi.n	2d13ee <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x36a>
  2d13ec:	e0e8      	b.n	2d15c0 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x53c>
  2d13ee:	211f      	movs	r1, #31
  2d13f0:	3a01      	subs	r2, #1
  2d13f2:	438b      	bics	r3, r1
  2d13f4:	431a      	orrs	r2, r3
  2d13f6:	75ea      	strb	r2, [r5, #23]
  2d13f8:	e6d2      	b.n	2d11a0 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x11c>
  2d13fa:	46c0      	nop			(mov r8, r8)
  2d13fc:	000179bc 	.word	0x000179bc
  2d1400:	aaaaaaab 	.word	0xaaaaaaab
  2d1404:	bf800000 	.word	0xbf800000
  2d1408:	9813      	ldr	r0, [sp, #76]
  2d140a:	9908      	ldr	r1, [sp, #32]
  2d140c:	23ee      	movs	r3, #238
  2d140e:	3001      	adds	r0, #1
  2d1410:	9013      	str	r0, [sp, #76]
  2d1412:	980a      	ldr	r0, [sp, #40]
  2d1414:	310c      	adds	r1, #12
  2d1416:	9108      	str	r1, [sp, #32]
  2d1418:	005b      	lsls	r3, r3, #1
  2d141a:	58c3      	ldr	r3, [r0, r3]
  2d141c:	497b      	ldr	r1, [pc, #492]	(2d160c <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x588>)
  2d141e:	1a9b      	subs	r3, r3, r2
  2d1420:	109b      	asrs	r3, r3, #2
  2d1422:	434b      	muls	r3, r1
  2d1424:	9913      	ldr	r1, [sp, #76]
  2d1426:	4299      	cmp	r1, r3
  2d1428:	d200      	bcs.n	2d142c <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x3a8>
  2d142a:	e6ae      	b.n	2d118a <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x106>
  2d142c:	2e00      	cmp	r6, #0
  2d142e:	d002      	beq.n	2d1436 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x3b2>
  2d1430:	1c30      	adds	r0, r6, #0
  2d1432:	f7b0 fe5b 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2d1436:	b01b      	add	sp, #108
  2d1438:	bc3c      	pop	{r2, r3, r4, r5}
  2d143a:	4690      	mov	r8, r2
  2d143c:	4699      	mov	r9, r3
  2d143e:	46a2      	mov	sl, r4
  2d1440:	46ab      	mov	fp, r5
  2d1442:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2d1444:	4d72      	ldr	r5, [pc, #456]	(2d1610 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x58c>)
  2d1446:	9909      	ldr	r1, [sp, #36]
  2d1448:	9b04      	ldr	r3, [sp, #16]
  2d144a:	2280      	movs	r2, #128
  2d144c:	6848      	ldr	r0, [r1, #4]
  2d144e:	0612      	lsls	r2, r2, #24
  2d1450:	6819      	ldr	r1, [r3, #0]
  2d1452:	1880      	adds	r0, r0, r2
  2d1454:	f7ad ee9a 	blx	27f18c <_stack+0x1ff18c>
  2d1458:	9a04      	ldr	r2, [sp, #16]
  2d145a:	9909      	ldr	r1, [sp, #36]
  2d145c:	4682      	mov	sl, r0
  2d145e:	6808      	ldr	r0, [r1, #0]
  2d1460:	6851      	ldr	r1, [r2, #4]
  2d1462:	f7ad ee94 	blx	27f18c <_stack+0x1ff18c>
  2d1466:	1c01      	adds	r1, r0, #0
  2d1468:	4650      	mov	r0, sl
  2d146a:	f7ad edb8 	blx	27efdc <_stack+0x1fefdc>
  2d146e:	9b04      	ldr	r3, [sp, #16]
  2d1470:	4682      	mov	sl, r0
  2d1472:	2100      	movs	r1, #0
  2d1474:	6898      	ldr	r0, [r3, #8]
  2d1476:	f7ad ee8a 	blx	27f18c <_stack+0x1ff18c>
  2d147a:	1c01      	adds	r1, r0, #0
  2d147c:	4650      	mov	r0, sl
  2d147e:	f7ad edae 	blx	27efdc <_stack+0x1fefdc>
  2d1482:	2100      	movs	r1, #0
  2d1484:	f7ad ebac 	blx	27ebe0 <_stack+0x1febe0>
  2d1488:	2800      	cmp	r0, #0
  2d148a:	d003      	beq.n	2d1494 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x410>
  2d148c:	2080      	movs	r0, #128
  2d148e:	0600      	lsls	r0, r0, #24
  2d1490:	182b      	adds	r3, r5, r0
  2d1492:	1c1d      	adds	r5, r3, #0
  2d1494:	1c28      	adds	r0, r5, #0
  2d1496:	f7ad ebb0 	blx	27ebf8 <_stack+0x1febf8>
  2d149a:	900f      	str	r0, [sp, #60]
  2d149c:	1c28      	adds	r0, r5, #0
  2d149e:	f7ad ed3e 	blx	27ef1c <_stack+0x1fef1c>
  2d14a2:	2180      	movs	r1, #128
  2d14a4:	0609      	lsls	r1, r1, #24
  2d14a6:	1841      	adds	r1, r0, r1
  2d14a8:	9005      	str	r0, [sp, #20]
  2d14aa:	9106      	str	r1, [sp, #24]
  2d14ac:	9802      	ldr	r0, [sp, #8]
  2d14ae:	9901      	ldr	r1, [sp, #4]
  2d14b0:	f7ad ed94 	blx	27efdc <_stack+0x1fefdc>
  2d14b4:	21fc      	movs	r1, #252
  2d14b6:	0589      	lsls	r1, r1, #22
  2d14b8:	f7ad ee68 	blx	27f18c <_stack+0x1ff18c>
  2d14bc:	2180      	movs	r1, #128
  2d14be:	0609      	lsls	r1, r1, #24
  2d14c0:	f7ad ee64 	blx	27f18c <_stack+0x1ff18c>
  2d14c4:	4659      	mov	r1, fp
  2d14c6:	1c05      	adds	r5, r0, #0
  2d14c8:	980f      	ldr	r0, [sp, #60]
  2d14ca:	f7ad ee60 	blx	27f18c <_stack+0x1ff18c>
  2d14ce:	1c01      	adds	r1, r0, #0
  2d14d0:	4658      	mov	r0, fp
  2d14d2:	f7ad e9e8 	blx	27e8a4 <_stack+0x1fe8a4>
  2d14d6:	4649      	mov	r1, r9
  2d14d8:	4682      	mov	sl, r0
  2d14da:	9805      	ldr	r0, [sp, #20]
  2d14dc:	f7ad ee56 	blx	27f18c <_stack+0x1ff18c>
  2d14e0:	1c01      	adds	r1, r0, #0
  2d14e2:	4650      	mov	r0, sl
  2d14e4:	f7ad ed7a 	blx	27efdc <_stack+0x1fefdc>
  2d14e8:	1c29      	adds	r1, r5, #0
  2d14ea:	f7ad ed78 	blx	27efdc <_stack+0x1fefdc>
  2d14ee:	4659      	mov	r1, fp
  2d14f0:	9002      	str	r0, [sp, #8]
  2d14f2:	9805      	ldr	r0, [sp, #20]
  2d14f4:	f7ad ee4a 	blx	27f18c <_stack+0x1ff18c>
  2d14f8:	1c01      	adds	r1, r0, #0
  2d14fa:	4648      	mov	r0, r9
  2d14fc:	f7ad e9d2 	blx	27e8a4 <_stack+0x1fe8a4>
  2d1500:	4649      	mov	r1, r9
  2d1502:	4682      	mov	sl, r0
  2d1504:	980f      	ldr	r0, [sp, #60]
  2d1506:	f7ad ee42 	blx	27f18c <_stack+0x1ff18c>
  2d150a:	1c01      	adds	r1, r0, #0
  2d150c:	4650      	mov	r0, sl
  2d150e:	f7ad e9ca 	blx	27e8a4 <_stack+0x1fe8a4>
  2d1512:	1c01      	adds	r1, r0, #0
  2d1514:	1c28      	adds	r0, r5, #0
  2d1516:	f7ad ed62 	blx	27efdc <_stack+0x1fefdc>
  2d151a:	9a00      	ldr	r2, [sp, #0]
  2d151c:	9b03      	ldr	r3, [sp, #12]
  2d151e:	9001      	str	r0, [sp, #4]
  2d1520:	429a      	cmp	r2, r3
  2d1522:	da3c      	bge.n	2d159e <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x51a>
  2d1524:	990f      	ldr	r1, [sp, #60]
  2d1526:	2000      	movs	r0, #0
  2d1528:	1c05      	adds	r5, r0, #0
  2d152a:	9410      	str	r4, [sp, #64]
  2d152c:	9612      	str	r6, [sp, #72]
  2d152e:	46c3      	mov	fp, r8
  2d1530:	4689      	mov	r9, r1
  2d1532:	9a0b      	ldr	r2, [sp, #44]
  2d1534:	9b07      	ldr	r3, [sp, #28]
  2d1536:	3501      	adds	r5, #1
  2d1538:	89d4      	ldrh	r4, [r2, #14]
  2d153a:	437c      	muls	r4, r7
  2d153c:	3701      	adds	r7, #1
  2d153e:	191c      	adds	r4, r3, r4
  2d1540:	6826      	ldr	r6, [r4, #0]
  2d1542:	6860      	ldr	r0, [r4, #4]
  2d1544:	1c31      	adds	r1, r6, #0
  2d1546:	4682      	mov	sl, r0
  2d1548:	4648      	mov	r0, r9
  2d154a:	f7ad ee20 	blx	27f18c <_stack+0x1ff18c>
  2d154e:	4651      	mov	r1, sl
  2d1550:	4680      	mov	r8, r0
  2d1552:	9806      	ldr	r0, [sp, #24]
  2d1554:	f7ad ee1a 	blx	27f18c <_stack+0x1ff18c>
  2d1558:	1c01      	adds	r1, r0, #0
  2d155a:	4640      	mov	r0, r8
  2d155c:	f7ad ed3e 	blx	27efdc <_stack+0x1fefdc>
  2d1560:	1c01      	adds	r1, r0, #0
  2d1562:	9802      	ldr	r0, [sp, #8]
  2d1564:	f7ad ed3a 	blx	27efdc <_stack+0x1fefdc>
  2d1568:	6020      	str	r0, [r4, #0]
  2d156a:	1c31      	adds	r1, r6, #0
  2d156c:	9805      	ldr	r0, [sp, #20]
  2d156e:	f7ad ee0e 	blx	27f18c <_stack+0x1ff18c>
  2d1572:	4651      	mov	r1, sl
  2d1574:	1c06      	adds	r6, r0, #0
  2d1576:	4648      	mov	r0, r9
  2d1578:	f7ad ee08 	blx	27f18c <_stack+0x1ff18c>
  2d157c:	1c01      	adds	r1, r0, #0
  2d157e:	1c30      	adds	r0, r6, #0
  2d1580:	f7ad ed2c 	blx	27efdc <_stack+0x1fefdc>
  2d1584:	1c01      	adds	r1, r0, #0
  2d1586:	9801      	ldr	r0, [sp, #4]
  2d1588:	f7ad ed28 	blx	27efdc <_stack+0x1fefdc>
  2d158c:	6060      	str	r0, [r4, #4]
  2d158e:	9900      	ldr	r1, [sp, #0]
  2d1590:	9a03      	ldr	r2, [sp, #12]
  2d1592:	194b      	adds	r3, r1, r5
  2d1594:	429a      	cmp	r2, r3
  2d1596:	dccc      	bgt.n	2d1532 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x4ae>
  2d1598:	9c10      	ldr	r4, [sp, #64]
  2d159a:	9e12      	ldr	r6, [sp, #72]
  2d159c:	46d8      	mov	r8, fp
  2d159e:	9b07      	ldr	r3, [sp, #28]
  2d15a0:	2b00      	cmp	r3, #0
  2d15a2:	d100      	bne.n	2d15a6 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x522>
  2d15a4:	e5fe      	b.n	2d11a4 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x120>
  2d15a6:	9811      	ldr	r0, [sp, #68]
  2d15a8:	221f      	movs	r2, #31
  2d15aa:	6945      	ldr	r5, [r0, #20]
  2d15ac:	7deb      	ldrb	r3, [r5, #23]
  2d15ae:	401a      	ands	r2, r3
  2d15b0:	2a01      	cmp	r2, #1
  2d15b2:	d90c      	bls.n	2d15ce <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x54a>
  2d15b4:	211f      	movs	r1, #31
  2d15b6:	3a01      	subs	r2, #1
  2d15b8:	438b      	bics	r3, r1
  2d15ba:	431a      	orrs	r2, r3
  2d15bc:	75ea      	strb	r2, [r5, #23]
  2d15be:	e5f1      	b.n	2d11a4 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x120>
  2d15c0:	7dab      	ldrb	r3, [r5, #22]
  2d15c2:	2220      	movs	r2, #32
  2d15c4:	4213      	tst	r3, r2
  2d15c6:	d10e      	bne.n	2d15e6 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x562>
  2d15c8:	2300      	movs	r3, #0
  2d15ca:	75eb      	strb	r3, [r5, #23]
  2d15cc:	e5e8      	b.n	2d11a0 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x11c>
  2d15ce:	7dab      	ldrb	r3, [r5, #22]
  2d15d0:	2220      	movs	r2, #32
  2d15d2:	4213      	tst	r3, r2
  2d15d4:	d102      	bne.n	2d15dc <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x558>
  2d15d6:	2300      	movs	r3, #0
  2d15d8:	75eb      	strb	r3, [r5, #23]
  2d15da:	e5e3      	b.n	2d11a4 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x120>
  2d15dc:	682b      	ldr	r3, [r5, #0]
  2d15de:	1c28      	adds	r0, r5, #0
  2d15e0:	6a5b      	ldr	r3, [r3, #36]
  2d15e2:	4798      	blx	r3
  2d15e4:	e7f7      	b.n	2d15d6 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x552>
  2d15e6:	682b      	ldr	r3, [r5, #0]
  2d15e8:	1c28      	adds	r0, r5, #0
  2d15ea:	6a5b      	ldr	r3, [r3, #36]
  2d15ec:	4798      	blx	r3
  2d15ee:	e7eb      	b.n	2d15c8 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x544>
  2d15f0:	1c28      	adds	r0, r5, #0
  2d15f2:	f7ad e970 	blx	27e8d4 <_stack+0x1fe8d4>
  2d15f6:	1c05      	adds	r5, r0, #0
  2d15f8:	4806      	ldr	r0, [pc, #24]	(2d1614 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x590>)
  2d15fa:	4907      	ldr	r1, [pc, #28]	(2d1618 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x594>)
  2d15fc:	4028      	ands	r0, r5
  2d15fe:	f7ad eaf0 	blx	27ebe0 <_stack+0x1febe0>
  2d1602:	2800      	cmp	r0, #0
  2d1604:	d000      	beq.n	2d1608 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x584>
  2d1606:	e6e6      	b.n	2d13d6 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x352>
  2d1608:	e71d      	b.n	2d1446 <_ZN25CCustomBatchGridSceneNode16updateBillboardsEv+0x3c2>
  2d160a:	46c0      	nop			(mov r8, r8)
  2d160c:	aaaaaaab 	.word	0xaaaaaaab
  2d1610:	40490fdb 	.word	0x40490fdb
  2d1614:	7fffffff 	.word	0x7fffffff
  2d1618:	3c23d70a 	.word	0x3c23d70a
