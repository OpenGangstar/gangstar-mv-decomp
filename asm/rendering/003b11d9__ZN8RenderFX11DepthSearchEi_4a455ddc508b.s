/* _ZN8RenderFX11DepthSearchEi
 * RenderFX::DepthSearch(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58504
 * Address: 0x003b11d9  Size: 0x1a6
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58504
 * Status: analysis listing
 */

003b11d8 <_ZN8RenderFX11DepthSearchEi>:
  3b11d8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b11da:	465f      	mov	r7, fp
  3b11dc:	4656      	mov	r6, sl
  3b11de:	464d      	mov	r5, r9
  3b11e0:	4644      	mov	r4, r8
  3b11e2:	b4f0      	push	{r4, r5, r6, r7}
  3b11e4:	6982      	ldr	r2, [r0, #24]
  3b11e6:	69c3      	ldr	r3, [r0, #28]
  3b11e8:	6ac7      	ldr	r7, [r0, #44]
  3b11ea:	b08b      	sub	sp, #44
  3b11ec:	1c05      	adds	r5, r0, #0
  3b11ee:	3018      	adds	r0, #24
  3b11f0:	9009      	str	r0, [sp, #36]
  3b11f2:	3010      	adds	r0, #16
  3b11f4:	9004      	str	r0, [sp, #16]
  3b11f6:	0088      	lsls	r0, r1, #2
  3b11f8:	3101      	adds	r1, #1
  3b11fa:	9106      	str	r1, [sp, #24]
  3b11fc:	0089      	lsls	r1, r1, #2
  3b11fe:	9007      	str	r0, [sp, #28]
  3b1200:	9108      	str	r1, [sp, #32]
  3b1202:	20bc      	movs	r0, #188
  3b1204:	21b8      	movs	r1, #184
  3b1206:	4680      	mov	r8, r0
  3b1208:	468a      	mov	sl, r1
  3b120a:	9807      	ldr	r0, [sp, #28]
  3b120c:	9906      	ldr	r1, [sp, #24]
  3b120e:	5814      	ldr	r4, [r2, r0]
  3b1210:	9705      	str	r7, [sp, #20]
  3b1212:	4299      	cmp	r1, r3
  3b1214:	da02      	bge.n	3b121c <_ZN8RenderFX11DepthSearchEi+0x44>
  3b1216:	9808      	ldr	r0, [sp, #32]
  3b1218:	5810      	ldr	r0, [r2, r0]
  3b121a:	9005      	str	r0, [sp, #20]
  3b121c:	6a29      	ldr	r1, [r5, #32]
  3b121e:	1c5e      	adds	r6, r3, #1
  3b1220:	428e      	cmp	r6, r1
  3b1222:	dd00      	ble.n	3b1226 <_ZN8RenderFX11DepthSearchEi+0x4e>
  3b1224:	e0a3      	b.n	3b136e <_ZN8RenderFX11DepthSearchEi+0x196>
  3b1226:	009b      	lsls	r3, r3, #2
  3b1228:	509f      	str	r7, [r3, r2]
  3b122a:	9905      	ldr	r1, [sp, #20]
  3b122c:	61ee      	str	r6, [r5, #28]
  3b122e:	42a1      	cmp	r1, r4
  3b1230:	dc00      	bgt.n	3b1234 <_ZN8RenderFX11DepthSearchEi+0x5c>
  3b1232:	e08a      	b.n	3b134a <_ZN8RenderFX11DepthSearchEi+0x172>
  3b1234:	6aae      	ldr	r6, [r5, #40]
  3b1236:	00e3      	lsls	r3, r4, #3
  3b1238:	18f6      	adds	r6, r6, r3
  3b123a:	6872      	ldr	r2, [r6, #4]
  3b123c:	9200      	str	r2, [sp, #0]
  3b123e:	2a00      	cmp	r2, #0
  3b1240:	d07a      	beq.n	3b1338 <_ZN8RenderFX11DepthSearchEi+0x160>
  3b1242:	1c63      	adds	r3, r4, #1
  3b1244:	00db      	lsls	r3, r3, #3
  3b1246:	9302      	str	r3, [sp, #8]
  3b1248:	2300      	movs	r3, #0
  3b124a:	9401      	str	r4, [sp, #4]
  3b124c:	9303      	str	r3, [sp, #12]
  3b124e:	9900      	ldr	r1, [sp, #0]
  3b1250:	9c03      	ldr	r4, [sp, #12]
  3b1252:	4299      	cmp	r1, r3
  3b1254:	d007      	beq.n	3b1266 <_ZN8RenderFX11DepthSearchEi+0x8e>
  3b1256:	1c08      	adds	r0, r1, #0
  3b1258:	212e      	movs	r1, #46
  3b125a:	f6cd eeea 	blx	27f030 <_stack+0x1ff030>
  3b125e:	1c04      	adds	r4, r0, #0
  3b1260:	9003      	str	r0, [sp, #12]
  3b1262:	2800      	cmp	r0, #0
  3b1264:	d05e      	beq.n	3b1324 <_ZN8RenderFX11DepthSearchEi+0x14c>
  3b1266:	9b00      	ldr	r3, [sp, #0]
  3b1268:	6836      	ldr	r6, [r6, #0]
  3b126a:	2044      	movs	r0, #68
  3b126c:	1ae2      	subs	r2, r4, r3
  3b126e:	5c33      	ldrb	r3, [r6, r0]
  3b1270:	0619      	lsls	r1, r3, #24
  3b1272:	2bff      	cmp	r3, #255
  3b1274:	d053      	beq.n	3b131e <_ZN8RenderFX11DepthSearchEi+0x146>
  3b1276:	5633      	ldrsb	r3, [r6, r0]
  3b1278:	3b01      	subs	r3, #1
  3b127a:	429a      	cmp	r2, r3
  3b127c:	d03e      	beq.n	3b12fc <_ZN8RenderFX11DepthSearchEi+0x124>
  3b127e:	9900      	ldr	r1, [sp, #0]
  3b1280:	468b      	mov	fp, r1
  3b1282:	6833      	ldr	r3, [r6, #0]
  3b1284:	1c30      	adds	r0, r6, #0
  3b1286:	2102      	movs	r1, #2
  3b1288:	689b      	ldr	r3, [r3, #8]
  3b128a:	4798      	blx	r3
  3b128c:	2800      	cmp	r0, #0
  3b128e:	d024      	beq.n	3b12da <_ZN8RenderFX11DepthSearchEi+0x102>
  3b1290:	4642      	mov	r2, r8
  3b1292:	58b3      	ldr	r3, [r6, r2]
  3b1294:	2b00      	cmp	r3, #0
  3b1296:	dd20      	ble.n	3b12da <_ZN8RenderFX11DepthSearchEi+0x102>
  3b1298:	6aeb      	ldr	r3, [r5, #44]
  3b129a:	2700      	movs	r7, #0
  3b129c:	e00d      	b.n	3b12ba <_ZN8RenderFX11DepthSearchEi+0xe2>
  3b129e:	6aaa      	ldr	r2, [r5, #40]
  3b12a0:	00db      	lsls	r3, r3, #3
  3b12a2:	4659      	mov	r1, fp
  3b12a4:	18d3      	adds	r3, r2, r3
  3b12a6:	464a      	mov	r2, r9
  3b12a8:	6059      	str	r1, [r3, #4]
  3b12aa:	601a      	str	r2, [r3, #0]
  3b12ac:	4640      	mov	r0, r8
  3b12ae:	62ec      	str	r4, [r5, #44]
  3b12b0:	5833      	ldr	r3, [r6, r0]
  3b12b2:	3701      	adds	r7, #1
  3b12b4:	429f      	cmp	r7, r3
  3b12b6:	da10      	bge.n	3b12da <_ZN8RenderFX11DepthSearchEi+0x102>
  3b12b8:	1c23      	adds	r3, r4, #0
  3b12ba:	4650      	mov	r0, sl
  3b12bc:	5832      	ldr	r2, [r6, r0]
  3b12be:	00b9      	lsls	r1, r7, #2
  3b12c0:	1c5c      	adds	r4, r3, #1
  3b12c2:	5889      	ldr	r1, [r1, r2]
  3b12c4:	6b2a      	ldr	r2, [r5, #48]
  3b12c6:	4689      	mov	r9, r1
  3b12c8:	4294      	cmp	r4, r2
  3b12ca:	dde8      	ble.n	3b129e <_ZN8RenderFX11DepthSearchEi+0xc6>
  3b12cc:	1061      	asrs	r1, r4, #1
  3b12ce:	1909      	adds	r1, r1, r4
  3b12d0:	9804      	ldr	r0, [sp, #16]
  3b12d2:	f7ff fcb3 	bl	3b0c3c <_ZN7gameswf5arrayIN8RenderFX16DepthSearchEntryEE7reserveEi>
  3b12d6:	6aeb      	ldr	r3, [r5, #44]
  3b12d8:	e7e1      	b.n	3b129e <_ZN8RenderFX11DepthSearchEi+0xc6>
  3b12da:	9901      	ldr	r1, [sp, #4]
  3b12dc:	9a05      	ldr	r2, [sp, #20]
  3b12de:	3101      	adds	r1, #1
  3b12e0:	9101      	str	r1, [sp, #4]
  3b12e2:	428a      	cmp	r2, r1
  3b12e4:	dd31      	ble.n	3b134a <_ZN8RenderFX11DepthSearchEi+0x172>
  3b12e6:	9802      	ldr	r0, [sp, #8]
  3b12e8:	6aae      	ldr	r6, [r5, #40]
  3b12ea:	9b00      	ldr	r3, [sp, #0]
  3b12ec:	1836      	adds	r6, r6, r0
  3b12ee:	6872      	ldr	r2, [r6, #4]
  3b12f0:	3008      	adds	r0, #8
  3b12f2:	9002      	str	r0, [sp, #8]
  3b12f4:	2a00      	cmp	r2, #0
  3b12f6:	d01f      	beq.n	3b1338 <_ZN8RenderFX11DepthSearchEi+0x160>
  3b12f8:	9200      	str	r2, [sp, #0]
  3b12fa:	e7a8      	b.n	3b124e <_ZN8RenderFX11DepthSearchEi+0x76>
  3b12fc:	1c30      	adds	r0, r6, #0
  3b12fe:	1609      	asrs	r1, r1, #24
  3b1300:	3045      	adds	r0, #69
  3b1302:	3101      	adds	r1, #1
  3b1304:	d016      	beq.n	3b1334 <_ZN8RenderFX11DepthSearchEi+0x15c>
  3b1306:	9900      	ldr	r1, [sp, #0]
  3b1308:	f6cd eec8 	blx	27f09c <_stack+0x1ff09c>
  3b130c:	2800      	cmp	r0, #0
  3b130e:	d1b6      	bne.n	3b127e <_ZN8RenderFX11DepthSearchEi+0xa6>
  3b1310:	2300      	movs	r3, #0
  3b1312:	56e3      	ldrsb	r3, [r4, r3]
  3b1314:	2b00      	cmp	r3, #0
  3b1316:	d010      	beq.n	3b133a <_ZN8RenderFX11DepthSearchEi+0x162>
  3b1318:	3401      	adds	r4, #1
  3b131a:	46a3      	mov	fp, r4
  3b131c:	e7b1      	b.n	3b1282 <_ZN8RenderFX11DepthSearchEi+0xaa>
  3b131e:	6cb3      	ldr	r3, [r6, #72]
  3b1320:	3b01      	subs	r3, #1
  3b1322:	e7aa      	b.n	3b127a <_ZN8RenderFX11DepthSearchEi+0xa2>
  3b1324:	9800      	ldr	r0, [sp, #0]
  3b1326:	f6cd e8b4 	blx	27e490 <_stack+0x1fe490>
  3b132a:	9a00      	ldr	r2, [sp, #0]
  3b132c:	1810      	adds	r0, r2, r0
  3b132e:	9003      	str	r0, [sp, #12]
  3b1330:	1c04      	adds	r4, r0, #0
  3b1332:	e798      	b.n	3b1266 <_ZN8RenderFX11DepthSearchEi+0x8e>
  3b1334:	6d30      	ldr	r0, [r6, #80]
  3b1336:	e7e6      	b.n	3b1306 <_ZN8RenderFX11DepthSearchEi+0x12e>
  3b1338:	2600      	movs	r6, #0
  3b133a:	b00b      	add	sp, #44
  3b133c:	1c30      	adds	r0, r6, #0
  3b133e:	bc3c      	pop	{r2, r3, r4, r5}
  3b1340:	4690      	mov	r8, r2
  3b1342:	4699      	mov	r9, r3
  3b1344:	46a2      	mov	sl, r4
  3b1346:	46ab      	mov	fp, r5
  3b1348:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b134a:	9908      	ldr	r1, [sp, #32]
  3b134c:	9807      	ldr	r0, [sp, #28]
  3b134e:	69eb      	ldr	r3, [r5, #28]
  3b1350:	3104      	adds	r1, #4
  3b1352:	69aa      	ldr	r2, [r5, #24]
  3b1354:	9108      	str	r1, [sp, #32]
  3b1356:	3004      	adds	r0, #4
  3b1358:	1e59      	subs	r1, r3, #1
  3b135a:	9007      	str	r0, [sp, #28]
  3b135c:	0089      	lsls	r1, r1, #2
  3b135e:	6aef      	ldr	r7, [r5, #44]
  3b1360:	5889      	ldr	r1, [r1, r2]
  3b1362:	42b9      	cmp	r1, r7
  3b1364:	d0e8      	beq.n	3b1338 <_ZN8RenderFX11DepthSearchEi+0x160>
  3b1366:	9806      	ldr	r0, [sp, #24]
  3b1368:	3001      	adds	r0, #1
  3b136a:	9006      	str	r0, [sp, #24]
  3b136c:	e74d      	b.n	3b120a <_ZN8RenderFX11DepthSearchEi+0x32>
  3b136e:	1071      	asrs	r1, r6, #1
  3b1370:	1989      	adds	r1, r1, r6
  3b1372:	9809      	ldr	r0, [sp, #36]
  3b1374:	f7a7 fd38 	bl	358de8 <_ZN7gameswf5arrayIiE7reserveEi>
  3b1378:	69aa      	ldr	r2, [r5, #24]
  3b137a:	69eb      	ldr	r3, [r5, #28]
  3b137c:	e753      	b.n	3b1226 <_ZN8RenderFX11DepthSearchEi+0x4e>
