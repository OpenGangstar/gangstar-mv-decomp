/* _ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_
 * PhysicAttributes::IntersectSegmentWithHeightMap(PhysicInfo&, glitch::core::plane3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float>*, glitch::core::vector3d<float>*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56097
 * Address: 0x002b1205  Size: 0x11be
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56097
 * Status: analysis listing
 */

002b1204 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_>:
  2b1204:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b1206:	465f      	mov	r7, fp
  2b1208:	4656      	mov	r6, sl
  2b120a:	464d      	mov	r5, r9
  2b120c:	4644      	mov	r4, r8
  2b120e:	b4f0      	push	{r4, r5, r6, r7}
  2b1210:	b0ed      	sub	sp, #436
  2b1212:	9022      	str	r0, [sp, #136]
  2b1214:	9216      	str	r2, [sp, #88]
  2b1216:	930e      	str	r3, [sp, #56]
  2b1218:	68c8      	ldr	r0, [r1, #12]
  2b121a:	684f      	ldr	r7, [r1, #4]
  2b121c:	688e      	ldr	r6, [r1, #8]
  2b121e:	1c0c      	adds	r4, r1, #0
  2b1220:	9009      	str	r0, [sp, #36]
  2b1222:	69a3      	ldr	r3, [r4, #24]
  2b1224:	6909      	ldr	r1, [r1, #16]
  2b1226:	6962      	ldr	r2, [r4, #20]
  2b1228:	9314      	str	r3, [sp, #80]
  2b122a:	69e0      	ldr	r0, [r4, #28]
  2b122c:	4688      	mov	r8, r1
  2b122e:	4692      	mov	sl, r2
  2b1230:	900c      	str	r0, [sp, #48]
  2b1232:	6a21      	ldr	r1, [r4, #32]
  2b1234:	9876      	ldr	r0, [sp, #472]
  2b1236:	9b76      	ldr	r3, [sp, #472]
  2b1238:	910d      	str	r1, [sp, #52]
  2b123a:	6a62      	ldr	r2, [r4, #36]
  2b123c:	1c39      	adds	r1, r7, #0
  2b123e:	4d7c      	ldr	r5, [pc, #496]	(2b1430 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x22c>)
  2b1240:	9215      	str	r2, [sp, #84]
  2b1242:	6840      	ldr	r0, [r0, #4]
  2b1244:	681b      	ldr	r3, [r3, #0]
  2b1246:	447d      	add	r5, pc
  2b1248:	4681      	mov	r9, r0
  2b124a:	4640      	mov	r0, r8
  2b124c:	469b      	mov	fp, r3
  2b124e:	f7cd eb2a 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1252:	9012      	str	r0, [sp, #72]
  2b1254:	1c31      	adds	r1, r6, #0
  2b1256:	4650      	mov	r0, sl
  2b1258:	f7cd eb24 	blx	27e8a4 <_stack+0x1fe8a4>
  2b125c:	4641      	mov	r1, r8
  2b125e:	9013      	str	r0, [sp, #76]
  2b1260:	980c      	ldr	r0, [sp, #48]
  2b1262:	f7cd eb20 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1266:	4651      	mov	r1, sl
  2b1268:	9006      	str	r0, [sp, #24]
  2b126a:	980d      	ldr	r0, [sp, #52]
  2b126c:	f7cd eb1a 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1270:	990e      	ldr	r1, [sp, #56]
  2b1272:	9019      	str	r0, [sp, #100]
  2b1274:	9a0e      	ldr	r2, [sp, #56]
  2b1276:	6809      	ldr	r1, [r1, #0]
  2b1278:	4b6e      	ldr	r3, [pc, #440]	(2b1434 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x230>)
  2b127a:	9111      	str	r1, [sp, #68]
  2b127c:	6852      	ldr	r2, [r2, #4]
  2b127e:	2103      	movs	r1, #3
  2b1280:	9210      	str	r2, [sp, #64]
  2b1282:	8822      	ldrh	r2, [r4, #0]
  2b1284:	9317      	str	r3, [sp, #92]
  2b1286:	58eb      	ldr	r3, [r5, r3]
  2b1288:	0092      	lsls	r2, r2, #2
  2b128a:	681b      	ldr	r3, [r3, #0]
  2b128c:	58d2      	ldr	r2, [r2, r3]
  2b128e:	9205      	str	r2, [sp, #20]
  2b1290:	8860      	ldrh	r0, [r4, #2]
  2b1292:	f7cd eee6 	blx	27f060 <_stack+0x1ff060>
  2b1296:	9905      	ldr	r1, [sp, #20]
  2b1298:	0400      	lsls	r0, r0, #16
  2b129a:	0bc0      	lsrs	r0, r0, #15
  2b129c:	68cb      	ldr	r3, [r1, #12]
  2b129e:	1818      	adds	r0, r3, r0
  2b12a0:	8802      	ldrh	r2, [r0, #0]
  2b12a2:	2303      	movs	r3, #3
  2b12a4:	401a      	ands	r2, r3
  2b12a6:	4b64      	ldr	r3, [pc, #400]	(2b1438 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x234>)
  2b12a8:	930f      	str	r3, [sp, #60]
  2b12aa:	58eb      	ldr	r3, [r5, r3]
  2b12ac:	881b      	ldrh	r3, [r3, #0]
  2b12ae:	4313      	orrs	r3, r2
  2b12b0:	8003      	strh	r3, [r0, #0]
  2b12b2:	9816      	ldr	r0, [sp, #88]
  2b12b4:	9916      	ldr	r1, [sp, #88]
  2b12b6:	9a16      	ldr	r2, [sp, #88]
  2b12b8:	6800      	ldr	r0, [r0, #0]
  2b12ba:	9b16      	ldr	r3, [sp, #88]
  2b12bc:	9008      	str	r0, [sp, #32]
  2b12be:	6849      	ldr	r1, [r1, #4]
  2b12c0:	1c38      	adds	r0, r7, #0
  2b12c2:	9107      	str	r1, [sp, #28]
  2b12c4:	6892      	ldr	r2, [r2, #8]
  2b12c6:	9908      	ldr	r1, [sp, #32]
  2b12c8:	920b      	str	r2, [sp, #44]
  2b12ca:	68db      	ldr	r3, [r3, #12]
  2b12cc:	9305      	str	r3, [sp, #20]
  2b12ce:	f7cd ef5e 	blx	27f18c <_stack+0x1ff18c>
  2b12d2:	9907      	ldr	r1, [sp, #28]
  2b12d4:	900a      	str	r0, [sp, #40]
  2b12d6:	1c30      	adds	r0, r6, #0
  2b12d8:	f7cd ef58 	blx	27f18c <_stack+0x1ff18c>
  2b12dc:	1c01      	adds	r1, r0, #0
  2b12de:	980a      	ldr	r0, [sp, #40]
  2b12e0:	f7cd ee7c 	blx	27efdc <_stack+0x1fefdc>
  2b12e4:	990b      	ldr	r1, [sp, #44]
  2b12e6:	900a      	str	r0, [sp, #40]
  2b12e8:	9809      	ldr	r0, [sp, #36]
  2b12ea:	f7cd ef50 	blx	27f18c <_stack+0x1ff18c>
  2b12ee:	1c01      	adds	r1, r0, #0
  2b12f0:	980a      	ldr	r0, [sp, #40]
  2b12f2:	f7cd ee74 	blx	27efdc <_stack+0x1fefdc>
  2b12f6:	9905      	ldr	r1, [sp, #20]
  2b12f8:	f7cd ee70 	blx	27efdc <_stack+0x1fefdc>
  2b12fc:	494f      	ldr	r1, [pc, #316]	(2b143c <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x238>)
  2b12fe:	900a      	str	r0, [sp, #40]
  2b1300:	f7cd ec6e 	blx	27ebe0 <_stack+0x1febe0>
  2b1304:	2800      	cmp	r0, #0
  2b1306:	d000      	beq.n	2b130a <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x106>
  2b1308:	e09c      	b.n	2b1444 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x240>
  2b130a:	980a      	ldr	r0, [sp, #40]
  2b130c:	494c      	ldr	r1, [pc, #304]	(2b1440 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x23c>)
  2b130e:	f7cd ea94 	blx	27e838 <_stack+0x1fe838>
  2b1312:	2800      	cmp	r0, #0
  2b1314:	d100      	bne.n	2b1318 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x114>
  2b1316:	e095      	b.n	2b1444 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x240>
  2b1318:	a82a      	add	r0, sp, #168
  2b131a:	4642      	mov	r2, r8
  2b131c:	60c2      	str	r2, [r0, #12]
  2b131e:	9a0c      	ldr	r2, [sp, #48]
  2b1320:	9909      	ldr	r1, [sp, #36]
  2b1322:	4653      	mov	r3, sl
  2b1324:	6103      	str	r3, [r0, #16]
  2b1326:	6182      	str	r2, [r0, #24]
  2b1328:	9b0d      	ldr	r3, [sp, #52]
  2b132a:	9a0e      	ldr	r2, [sp, #56]
  2b132c:	6081      	str	r1, [r0, #8]
  2b132e:	972a      	str	r7, [sp, #168]
  2b1330:	9914      	ldr	r1, [sp, #80]
  2b1332:	61c3      	str	r3, [r0, #28]
  2b1334:	6813      	ldr	r3, [r2, #0]
  2b1336:	6141      	str	r1, [r0, #20]
  2b1338:	6046      	str	r6, [r0, #4]
  2b133a:	9915      	ldr	r1, [sp, #84]
  2b133c:	9333      	str	r3, [sp, #204]
  2b133e:	6853      	ldr	r3, [r2, #4]
  2b1340:	6201      	str	r1, [r0, #32]
  2b1342:	a933      	add	r1, sp, #204
  2b1344:	604b      	str	r3, [r1, #4]
  2b1346:	6893      	ldr	r3, [r2, #8]
  2b1348:	608b      	str	r3, [r1, #8]
  2b134a:	9a76      	ldr	r2, [sp, #472]
  2b134c:	6813      	ldr	r3, [r2, #0]
  2b134e:	60cb      	str	r3, [r1, #12]
  2b1350:	6853      	ldr	r3, [r2, #4]
  2b1352:	610b      	str	r3, [r1, #16]
  2b1354:	6893      	ldr	r3, [r2, #8]
  2b1356:	614b      	str	r3, [r1, #20]
  2b1358:	466b      	mov	r3, sp
  2b135a:	33a5      	adds	r3, #165
  2b135c:	33ff      	adds	r3, #255
  2b135e:	9305      	str	r3, [sp, #20]
  2b1360:	9a05      	ldr	r2, [sp, #20]
  2b1362:	2300      	movs	r3, #0
  2b1364:	9369      	str	r3, [sp, #420]
  2b1366:	6053      	str	r3, [r2, #4]
  2b1368:	6093      	str	r3, [r2, #8]
  2b136a:	f7f5 ff17 	bl	2a719c <_ZNK6glitch4core10triangle3dIfE30getIntersectionWithLimitedLineERKNS0_6line3dIfEERNS0_8vector3dIfEE>
  2b136e:	2800      	cmp	r0, #0
  2b1370:	d100      	bne.n	2b1374 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x170>
  2b1372:	e0ab      	b.n	2b14cc <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x2c8>
  2b1374:	9b78      	ldr	r3, [sp, #480]
  2b1376:	2b00      	cmp	r3, #0
  2b1378:	d046      	beq.n	2b1408 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x204>
  2b137a:	9909      	ldr	r1, [sp, #36]
  2b137c:	9814      	ldr	r0, [sp, #80]
  2b137e:	f7cd ea92 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1382:	9914      	ldr	r1, [sp, #80]
  2b1384:	1c06      	adds	r6, r0, #0
  2b1386:	9815      	ldr	r0, [sp, #84]
  2b1388:	f7cd ea8c 	blx	27e8a4 <_stack+0x1fe8a4>
  2b138c:	1c05      	adds	r5, r0, #0
  2b138e:	9819      	ldr	r0, [sp, #100]
  2b1390:	2280      	movs	r2, #128
  2b1392:	0612      	lsls	r2, r2, #24
  2b1394:	1881      	adds	r1, r0, r2
  2b1396:	1c30      	adds	r0, r6, #0
  2b1398:	f7cd eef8 	blx	27f18c <_stack+0x1ff18c>
  2b139c:	1c29      	adds	r1, r5, #0
  2b139e:	1c07      	adds	r7, r0, #0
  2b13a0:	9813      	ldr	r0, [sp, #76]
  2b13a2:	f7cd eef4 	blx	27f18c <_stack+0x1ff18c>
  2b13a6:	1c01      	adds	r1, r0, #0
  2b13a8:	1c38      	adds	r0, r7, #0
  2b13aa:	f7cd ee18 	blx	27efdc <_stack+0x1fefdc>
  2b13ae:	2380      	movs	r3, #128
  2b13b0:	061b      	lsls	r3, r3, #24
  2b13b2:	18e9      	adds	r1, r5, r3
  2b13b4:	9066      	str	r0, [sp, #408]
  2b13b6:	9812      	ldr	r0, [sp, #72]
  2b13b8:	f7cd eee8 	blx	27f18c <_stack+0x1ff18c>
  2b13bc:	9906      	ldr	r1, [sp, #24]
  2b13be:	1c05      	adds	r5, r0, #0
  2b13c0:	1c30      	adds	r0, r6, #0
  2b13c2:	f7cd eee4 	blx	27f18c <_stack+0x1ff18c>
  2b13c6:	1c01      	adds	r1, r0, #0
  2b13c8:	1c28      	adds	r0, r5, #0
  2b13ca:	f7cd ee08 	blx	27efdc <_stack+0x1fefdc>
  2b13ce:	ac66      	add	r4, sp, #408
  2b13d0:	6060      	str	r0, [r4, #4]
  2b13d2:	9806      	ldr	r0, [sp, #24]
  2b13d4:	2280      	movs	r2, #128
  2b13d6:	0612      	lsls	r2, r2, #24
  2b13d8:	1881      	adds	r1, r0, r2
  2b13da:	9813      	ldr	r0, [sp, #76]
  2b13dc:	f7cd eed6 	blx	27f18c <_stack+0x1ff18c>
  2b13e0:	9919      	ldr	r1, [sp, #100]
  2b13e2:	1c05      	adds	r5, r0, #0
  2b13e4:	9812      	ldr	r0, [sp, #72]
  2b13e6:	f7cd eed2 	blx	27f18c <_stack+0x1ff18c>
  2b13ea:	1c01      	adds	r1, r0, #0
  2b13ec:	1c28      	adds	r0, r5, #0
  2b13ee:	f7cd edf6 	blx	27efdc <_stack+0x1fefdc>
  2b13f2:	60a0      	str	r0, [r4, #8]
  2b13f4:	1c20      	adds	r0, r4, #0
  2b13f6:	f7de fd3f 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2b13fa:	9978      	ldr	r1, [sp, #480]
  2b13fc:	6803      	ldr	r3, [r0, #0]
  2b13fe:	600b      	str	r3, [r1, #0]
  2b1400:	6843      	ldr	r3, [r0, #4]
  2b1402:	604b      	str	r3, [r1, #4]
  2b1404:	6883      	ldr	r3, [r0, #8]
  2b1406:	608b      	str	r3, [r1, #8]
  2b1408:	9a77      	ldr	r2, [sp, #476]
  2b140a:	2001      	movs	r0, #1
  2b140c:	2a00      	cmp	r2, #0
  2b140e:	d007      	beq.n	2b1420 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x21c>
  2b1410:	9b69      	ldr	r3, [sp, #420]
  2b1412:	2001      	movs	r0, #1
  2b1414:	6013      	str	r3, [r2, #0]
  2b1416:	9905      	ldr	r1, [sp, #20]
  2b1418:	684b      	ldr	r3, [r1, #4]
  2b141a:	6053      	str	r3, [r2, #4]
  2b141c:	688b      	ldr	r3, [r1, #8]
  2b141e:	6093      	str	r3, [r2, #8]
  2b1420:	b06d      	add	sp, #436
  2b1422:	bc3c      	pop	{r2, r3, r4, r5}
  2b1424:	4690      	mov	r8, r2
  2b1426:	4699      	mov	r9, r3
  2b1428:	46a2      	mov	sl, r4
  2b142a:	46ab      	mov	fp, r5
  2b142c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2b142e:	46c0      	nop			(mov r8, r8)
  2b1430:	003c293e 	.word	0x003c293e
  2b1434:	00003640 	.word	0x00003640
  2b1438:	00002d18 	.word	0x00002d18
  2b143c:	b58637bd 	.word	0xb58637bd
  2b1440:	358637bd 	.word	0x358637bd
  2b1444:	9908      	ldr	r1, [sp, #32]
  2b1446:	4640      	mov	r0, r8
  2b1448:	f7cd eea0 	blx	27f18c <_stack+0x1ff18c>
  2b144c:	9907      	ldr	r1, [sp, #28]
  2b144e:	900a      	str	r0, [sp, #40]
  2b1450:	4650      	mov	r0, sl
  2b1452:	f7cd ee9c 	blx	27f18c <_stack+0x1ff18c>
  2b1456:	1c01      	adds	r1, r0, #0
  2b1458:	980a      	ldr	r0, [sp, #40]
  2b145a:	f7cd edc0 	blx	27efdc <_stack+0x1fefdc>
  2b145e:	990b      	ldr	r1, [sp, #44]
  2b1460:	900a      	str	r0, [sp, #40]
  2b1462:	9814      	ldr	r0, [sp, #80]
  2b1464:	f7cd ee92 	blx	27f18c <_stack+0x1ff18c>
  2b1468:	1c01      	adds	r1, r0, #0
  2b146a:	980a      	ldr	r0, [sp, #40]
  2b146c:	f7cd edb6 	blx	27efdc <_stack+0x1fefdc>
  2b1470:	1c01      	adds	r1, r0, #0
  2b1472:	9805      	ldr	r0, [sp, #20]
  2b1474:	f7cd edb2 	blx	27efdc <_stack+0x1fefdc>
  2b1478:	49df      	ldr	r1, [pc, #892]	(2b17f8 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x5f4>)
  2b147a:	900a      	str	r0, [sp, #40]
  2b147c:	f7cd ebb0 	blx	27ebe0 <_stack+0x1febe0>
  2b1480:	2800      	cmp	r0, #0
  2b1482:	d101      	bne.n	2b1488 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x284>
  2b1484:	f000 fd3f 	bl	2b1f06 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xd02>
  2b1488:	9908      	ldr	r1, [sp, #32]
  2b148a:	980c      	ldr	r0, [sp, #48]
  2b148c:	f7cd ee7e 	blx	27f18c <_stack+0x1ff18c>
  2b1490:	9907      	ldr	r1, [sp, #28]
  2b1492:	9008      	str	r0, [sp, #32]
  2b1494:	980d      	ldr	r0, [sp, #52]
  2b1496:	f7cd ee7a 	blx	27f18c <_stack+0x1ff18c>
  2b149a:	1c01      	adds	r1, r0, #0
  2b149c:	9808      	ldr	r0, [sp, #32]
  2b149e:	f7cd ed9e 	blx	27efdc <_stack+0x1fefdc>
  2b14a2:	990b      	ldr	r1, [sp, #44]
  2b14a4:	9007      	str	r0, [sp, #28]
  2b14a6:	9815      	ldr	r0, [sp, #84]
  2b14a8:	f7cd ee70 	blx	27f18c <_stack+0x1ff18c>
  2b14ac:	1c01      	adds	r1, r0, #0
  2b14ae:	9807      	ldr	r0, [sp, #28]
  2b14b0:	f7cd ed94 	blx	27efdc <_stack+0x1fefdc>
  2b14b4:	1c01      	adds	r1, r0, #0
  2b14b6:	9805      	ldr	r0, [sp, #20]
  2b14b8:	f7cd ed90 	blx	27efdc <_stack+0x1fefdc>
  2b14bc:	49ce      	ldr	r1, [pc, #824]	(2b17f8 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x5f4>)
  2b14be:	9005      	str	r0, [sp, #20]
  2b14c0:	f7cd eb8e 	blx	27ebe0 <_stack+0x1febe0>
  2b14c4:	2800      	cmp	r0, #0
  2b14c6:	d101      	bne.n	2b14cc <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x2c8>
  2b14c8:	f000 fd27 	bl	2b1f1a <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xd16>
  2b14cc:	4641      	mov	r1, r8
  2b14ce:	4658      	mov	r0, fp
  2b14d0:	f7cd e9e8 	blx	27e8a4 <_stack+0x1fe8a4>
  2b14d4:	4651      	mov	r1, sl
  2b14d6:	901a      	str	r0, [sp, #104]
  2b14d8:	4648      	mov	r0, r9
  2b14da:	f7cd e9e4 	blx	27e8a4 <_stack+0x1fe8a4>
  2b14de:	990c      	ldr	r1, [sp, #48]
  2b14e0:	901b      	str	r0, [sp, #108]
  2b14e2:	4658      	mov	r0, fp
  2b14e4:	f7cd e9de 	blx	27e8a4 <_stack+0x1fe8a4>
  2b14e8:	990d      	ldr	r1, [sp, #52]
  2b14ea:	9020      	str	r0, [sp, #128]
  2b14ec:	4648      	mov	r0, r9
  2b14ee:	f7cd e9da 	blx	27e8a4 <_stack+0x1fe8a4>
  2b14f2:	990c      	ldr	r1, [sp, #48]
  2b14f4:	9021      	str	r0, [sp, #132]
  2b14f6:	1c38      	adds	r0, r7, #0
  2b14f8:	f7cd e9d4 	blx	27e8a4 <_stack+0x1fe8a4>
  2b14fc:	990d      	ldr	r1, [sp, #52]
  2b14fe:	901e      	str	r0, [sp, #120]
  2b1500:	1c30      	adds	r0, r6, #0
  2b1502:	f7cd e9d0 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1506:	9911      	ldr	r1, [sp, #68]
  2b1508:	901f      	str	r0, [sp, #124]
  2b150a:	4658      	mov	r0, fp
  2b150c:	f7cd e9ca 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1510:	9910      	ldr	r1, [sp, #64]
  2b1512:	900a      	str	r0, [sp, #40]
  2b1514:	4648      	mov	r0, r9
  2b1516:	f7cd e9c6 	blx	27e8a4 <_stack+0x1fe8a4>
  2b151a:	9911      	ldr	r1, [sp, #68]
  2b151c:	9014      	str	r0, [sp, #80]
  2b151e:	1c38      	adds	r0, r7, #0
  2b1520:	f7cd e9c0 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1524:	9910      	ldr	r1, [sp, #64]
  2b1526:	9023      	str	r0, [sp, #140]
  2b1528:	1c30      	adds	r0, r6, #0
  2b152a:	f7cd e9bc 	blx	27e8a4 <_stack+0x1fe8a4>
  2b152e:	9911      	ldr	r1, [sp, #68]
  2b1530:	9024      	str	r0, [sp, #144]
  2b1532:	4640      	mov	r0, r8
  2b1534:	f7cd e9b6 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1538:	9910      	ldr	r1, [sp, #64]
  2b153a:	9027      	str	r0, [sp, #156]
  2b153c:	4650      	mov	r0, sl
  2b153e:	f7cd e9b2 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1542:	1c31      	adds	r1, r6, #0
  2b1544:	9028      	str	r0, [sp, #160]
  2b1546:	4648      	mov	r0, r9
  2b1548:	f7cd e9ac 	blx	27e8a4 <_stack+0x1fe8a4>
  2b154c:	9912      	ldr	r1, [sp, #72]
  2b154e:	f7cd ee1e 	blx	27f18c <_stack+0x1ff18c>
  2b1552:	1c39      	adds	r1, r7, #0
  2b1554:	1c06      	adds	r6, r0, #0
  2b1556:	4658      	mov	r0, fp
  2b1558:	f7cd e9a4 	blx	27e8a4 <_stack+0x1fe8a4>
  2b155c:	9913      	ldr	r1, [sp, #76]
  2b155e:	f7cd ee16 	blx	27f18c <_stack+0x1ff18c>
  2b1562:	1c01      	adds	r1, r0, #0
  2b1564:	1c30      	adds	r0, r6, #0
  2b1566:	f7cd e99e 	blx	27e8a4 <_stack+0x1fe8a4>
  2b156a:	2100      	movs	r1, #0
  2b156c:	f7cd eb38 	blx	27ebe0 <_stack+0x1febe0>
  2b1570:	2800      	cmp	r0, #0
  2b1572:	d100      	bne.n	2b1576 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x372>
  2b1574:	e1cf      	b.n	2b1916 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x712>
  2b1576:	9924      	ldr	r1, [sp, #144]
  2b1578:	980a      	ldr	r0, [sp, #40]
  2b157a:	f7cd ee08 	blx	27f18c <_stack+0x1ff18c>
  2b157e:	9923      	ldr	r1, [sp, #140]
  2b1580:	1c06      	adds	r6, r0, #0
  2b1582:	9814      	ldr	r0, [sp, #80]
  2b1584:	f7cd ee02 	blx	27f18c <_stack+0x1ff18c>
  2b1588:	1c01      	adds	r1, r0, #0
  2b158a:	1c30      	adds	r0, r6, #0
  2b158c:	f7cd e98a 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1590:	9928      	ldr	r1, [sp, #160]
  2b1592:	1c07      	adds	r7, r0, #0
  2b1594:	980a      	ldr	r0, [sp, #40]
  2b1596:	f7cd edfa 	blx	27f18c <_stack+0x1ff18c>
  2b159a:	9927      	ldr	r1, [sp, #156]
  2b159c:	1c06      	adds	r6, r0, #0
  2b159e:	9814      	ldr	r0, [sp, #80]
  2b15a0:	f7cd edf4 	blx	27f18c <_stack+0x1ff18c>
  2b15a4:	1c01      	adds	r1, r0, #0
  2b15a6:	1c30      	adds	r0, r6, #0
  2b15a8:	f7cd e97c 	blx	27e8a4 <_stack+0x1fe8a4>
  2b15ac:	1c01      	adds	r1, r0, #0
  2b15ae:	1c38      	adds	r0, r7, #0
  2b15b0:	f7cd edec 	blx	27f18c <_stack+0x1ff18c>
  2b15b4:	2100      	movs	r1, #0
  2b15b6:	f7cd eb14 	blx	27ebe0 <_stack+0x1febe0>
  2b15ba:	2800      	cmp	r0, #0
  2b15bc:	d100      	bne.n	2b15c0 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x3bc>
  2b15be:	e1aa      	b.n	2b1916 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x712>
  2b15c0:	9a17      	ldr	r2, [sp, #92]
  2b15c2:	2103      	movs	r1, #3
  2b15c4:	58ab      	ldr	r3, [r5, r2]
  2b15c6:	681e      	ldr	r6, [r3, #0]
  2b15c8:	8823      	ldrh	r3, [r4, #0]
  2b15ca:	009b      	lsls	r3, r3, #2
  2b15cc:	9305      	str	r3, [sp, #20]
  2b15ce:	8860      	ldrh	r0, [r4, #2]
  2b15d0:	f7cd ed46 	blx	27f060 <_stack+0x1ff060>
  2b15d4:	0400      	lsls	r0, r0, #16
  2b15d6:	0c00      	lsrs	r0, r0, #16
  2b15d8:	4680      	mov	r8, r0
  2b15da:	0040      	lsls	r0, r0, #1
  2b15dc:	9009      	str	r0, [sp, #36]
  2b15de:	9805      	ldr	r0, [sp, #20]
  2b15e0:	9909      	ldr	r1, [sp, #36]
  2b15e2:	5833      	ldr	r3, [r6, r0]
  2b15e4:	681b      	ldr	r3, [r3, #0]
  2b15e6:	5a5a      	ldrh	r2, [r3, r1]
  2b15e8:	4b84      	ldr	r3, [pc, #528]	(2b17fc <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x5f8>)
  2b15ea:	4013      	ands	r3, r2
  2b15ec:	0059      	lsls	r1, r3, #1
  2b15ee:	18cf      	adds	r7, r1, r3
  2b15f0:	4b83      	ldr	r3, [pc, #524]	(2b1800 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x5fc>)
  2b15f2:	429f      	cmp	r7, r3
  2b15f4:	d01a      	beq.n	2b162c <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x428>
  2b15f6:	0b52      	lsrs	r2, r2, #13
  2b15f8:	0093      	lsls	r3, r2, #2
  2b15fa:	1c38      	adds	r0, r7, #0
  2b15fc:	2103      	movs	r1, #3
  2b15fe:	4692      	mov	sl, r2
  2b1600:	599e      	ldr	r6, [r3, r6]
  2b1602:	f7cd ed2e 	blx	27f060 <_stack+0x1ff060>
  2b1606:	68f3      	ldr	r3, [r6, #12]
  2b1608:	0400      	lsls	r0, r0, #16
  2b160a:	0bc0      	lsrs	r0, r0, #15
  2b160c:	5ac2      	ldrh	r2, [r0, r3]
  2b160e:	2303      	movs	r3, #3
  2b1610:	4013      	ands	r3, r2
  2b1612:	2b01      	cmp	r3, #1
  2b1614:	d00a      	beq.n	2b162c <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x428>
  2b1616:	2b02      	cmp	r3, #2
  2b1618:	d008      	beq.n	2b162c <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x428>
  2b161a:	4b7a      	ldr	r3, [pc, #488]	(2b1804 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x600>)
  2b161c:	980f      	ldr	r0, [sp, #60]
  2b161e:	401a      	ands	r2, r3
  2b1620:	582b      	ldr	r3, [r5, r0]
  2b1622:	881b      	ldrh	r3, [r3, #0]
  2b1624:	429a      	cmp	r2, r3
  2b1626:	d001      	beq.n	2b162c <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x428>
  2b1628:	f000 fdfb 	bl	2b2222 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x101e>
  2b162c:	4a76      	ldr	r2, [pc, #472]	(2b1808 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x604>)
  2b162e:	9805      	ldr	r0, [sp, #20]
  2b1630:	9909      	ldr	r1, [sp, #36]
  2b1632:	58ab      	ldr	r3, [r5, r2]
  2b1634:	920b      	str	r2, [sp, #44]
  2b1636:	681b      	ldr	r3, [r3, #0]
  2b1638:	581b      	ldr	r3, [r3, r0]
  2b163a:	5a5b      	ldrh	r3, [r3, r1]
  2b163c:	2b00      	cmp	r3, #0
  2b163e:	d100      	bne.n	2b1642 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x43e>
  2b1640:	e169      	b.n	2b1916 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x712>
  2b1642:	1c23      	adds	r3, r4, #0
  2b1644:	1d22      	adds	r2, r4, #4
  2b1646:	3310      	adds	r3, #16
  2b1648:	921d      	str	r2, [sp, #116]
  2b164a:	931c      	str	r3, [sp, #112]
  2b164c:	9a17      	ldr	r2, [sp, #92]
  2b164e:	4b6f      	ldr	r3, [pc, #444]	(2b180c <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x608>)
  2b1650:	1c20      	adds	r0, r4, #0
  2b1652:	301c      	adds	r0, #28
  2b1654:	58ee      	ldr	r6, [r5, r3]
  2b1656:	4641      	mov	r1, r8
  2b1658:	9029      	str	r0, [sp, #164]
  2b165a:	58aa      	ldr	r2, [r5, r2]
  2b165c:	4b6c      	ldr	r3, [pc, #432]	(2b1810 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x60c>)
  2b165e:	486d      	ldr	r0, [pc, #436]	(2b1814 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x610>)
  2b1660:	0089      	lsls	r1, r1, #2
  2b1662:	9108      	str	r1, [sp, #32]
  2b1664:	2100      	movs	r1, #0
  2b1666:	9507      	str	r5, [sp, #28]
  2b1668:	468b      	mov	fp, r1
  2b166a:	9325      	str	r3, [sp, #148]
  2b166c:	9026      	str	r0, [sp, #152]
  2b166e:	1c15      	adds	r5, r2, #0
  2b1670:	9805      	ldr	r0, [sp, #20]
  2b1672:	6832      	ldr	r2, [r6, #0]
  2b1674:	4659      	mov	r1, fp
  2b1676:	004b      	lsls	r3, r1, #1
  2b1678:	5812      	ldr	r2, [r2, r0]
  2b167a:	9908      	ldr	r1, [sp, #32]
  2b167c:	5852      	ldr	r2, [r2, r1]
  2b167e:	5ad2      	ldrh	r2, [r2, r3]
  2b1680:	0b52      	lsrs	r2, r2, #13
  2b1682:	8022      	strh	r2, [r4, #0]
  2b1684:	6831      	ldr	r1, [r6, #0]
  2b1686:	0092      	lsls	r2, r2, #2
  2b1688:	4691      	mov	r9, r2
  2b168a:	5809      	ldr	r1, [r1, r0]
  2b168c:	9808      	ldr	r0, [sp, #32]
  2b168e:	5809      	ldr	r1, [r1, r0]
  2b1690:	5acf      	ldrh	r7, [r1, r3]
  2b1692:	495a      	ldr	r1, [pc, #360]	(2b17fc <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x5f8>)
  2b1694:	400f      	ands	r7, r1
  2b1696:	007b      	lsls	r3, r7, #1
  2b1698:	19df      	adds	r7, r3, r7
  2b169a:	8067      	strh	r7, [r4, #2]
  2b169c:	682b      	ldr	r3, [r5, #0]
  2b169e:	2103      	movs	r1, #3
  2b16a0:	1c38      	adds	r0, r7, #0
  2b16a2:	58d3      	ldr	r3, [r2, r3]
  2b16a4:	4698      	mov	r8, r3
  2b16a6:	f7cd ecdc 	blx	27f060 <_stack+0x1ff060>
  2b16aa:	4641      	mov	r1, r8
  2b16ac:	68cb      	ldr	r3, [r1, #12]
  2b16ae:	0400      	lsls	r0, r0, #16
  2b16b0:	0bc0      	lsrs	r0, r0, #15
  2b16b2:	5ac3      	ldrh	r3, [r0, r3]
  2b16b4:	2203      	movs	r2, #3
  2b16b6:	401a      	ands	r2, r3
  2b16b8:	3a01      	subs	r2, #1
  2b16ba:	2a01      	cmp	r2, #1
  2b16bc:	d800      	bhi.n	2b16c0 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x4bc>
  2b16be:	e11c      	b.n	2b18fa <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x6f6>
  2b16c0:	4a50      	ldr	r2, [pc, #320]	(2b1804 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x600>)
  2b16c2:	9807      	ldr	r0, [sp, #28]
  2b16c4:	990f      	ldr	r1, [sp, #60]
  2b16c6:	4013      	ands	r3, r2
  2b16c8:	5842      	ldr	r2, [r0, r1]
  2b16ca:	8812      	ldrh	r2, [r2, #0]
  2b16cc:	4293      	cmp	r3, r2
  2b16ce:	d100      	bne.n	2b16d2 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x4ce>
  2b16d0:	e113      	b.n	2b18fa <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x6f6>
  2b16d2:	9b26      	ldr	r3, [sp, #152]
  2b16d4:	9a25      	ldr	r2, [sp, #148]
  2b16d6:	58c3      	ldr	r3, [r0, r3]
  2b16d8:	5882      	ldr	r2, [r0, r2]
  2b16da:	4648      	mov	r0, r9
  2b16dc:	4698      	mov	r8, r3
  2b16de:	681b      	ldr	r3, [r3, #0]
  2b16e0:	4692      	mov	sl, r2
  2b16e2:	007a      	lsls	r2, r7, #1
  2b16e4:	581b      	ldr	r3, [r3, r0]
  2b16e6:	4651      	mov	r1, sl
  2b16e8:	5ad3      	ldrh	r3, [r2, r3]
  2b16ea:	005a      	lsls	r2, r3, #1
  2b16ec:	18d3      	adds	r3, r2, r3
  2b16ee:	680a      	ldr	r2, [r1, #0]
  2b16f0:	005b      	lsls	r3, r3, #1
  2b16f2:	18d2      	adds	r2, r2, r3
  2b16f4:	9206      	str	r2, [sp, #24]
  2b16f6:	2300      	movs	r3, #0
  2b16f8:	5ed0      	ldrsh	r0, [r2, r3]
  2b16fa:	0080      	lsls	r0, r0, #2
  2b16fc:	f7cd eb48 	blx	27ed90 <_stack+0x1fed90>
  2b1700:	9906      	ldr	r1, [sp, #24]
  2b1702:	9018      	str	r0, [sp, #96]
  2b1704:	2202      	movs	r2, #2
  2b1706:	5e88      	ldrsh	r0, [r1, r2]
  2b1708:	0080      	lsls	r0, r0, #2
  2b170a:	f7cd eb42 	blx	27ed90 <_stack+0x1fed90>
  2b170e:	9b06      	ldr	r3, [sp, #24]
  2b1710:	9015      	str	r0, [sp, #84]
  2b1712:	2104      	movs	r1, #4
  2b1714:	5e58      	ldrsh	r0, [r3, r1]
  2b1716:	f7cd eb3c 	blx	27ed90 <_stack+0x1fed90>
  2b171a:	9a18      	ldr	r2, [sp, #96]
  2b171c:	4649      	mov	r1, r9
  2b171e:	6062      	str	r2, [r4, #4]
  2b1720:	9b15      	ldr	r3, [sp, #84]
  2b1722:	60e0      	str	r0, [r4, #12]
  2b1724:	4640      	mov	r0, r8
  2b1726:	60a3      	str	r3, [r4, #8]
  2b1728:	6803      	ldr	r3, [r0, #0]
  2b172a:	1c7a      	adds	r2, r7, #1
  2b172c:	0052      	lsls	r2, r2, #1
  2b172e:	585b      	ldr	r3, [r3, r1]
  2b1730:	4650      	mov	r0, sl
  2b1732:	3702      	adds	r7, #2
  2b1734:	5ad3      	ldrh	r3, [r2, r3]
  2b1736:	007f      	lsls	r7, r7, #1
  2b1738:	005a      	lsls	r2, r3, #1
  2b173a:	18d3      	adds	r3, r2, r3
  2b173c:	6802      	ldr	r2, [r0, #0]
  2b173e:	005b      	lsls	r3, r3, #1
  2b1740:	18d2      	adds	r2, r2, r3
  2b1742:	9206      	str	r2, [sp, #24]
  2b1744:	2100      	movs	r1, #0
  2b1746:	5e50      	ldrsh	r0, [r2, r1]
  2b1748:	0080      	lsls	r0, r0, #2
  2b174a:	f7cd eb22 	blx	27ed90 <_stack+0x1fed90>
  2b174e:	9a06      	ldr	r2, [sp, #24]
  2b1750:	9013      	str	r0, [sp, #76]
  2b1752:	2302      	movs	r3, #2
  2b1754:	5ed0      	ldrsh	r0, [r2, r3]
  2b1756:	0080      	lsls	r0, r0, #2
  2b1758:	f7cd eb1a 	blx	27ed90 <_stack+0x1fed90>
  2b175c:	9906      	ldr	r1, [sp, #24]
  2b175e:	9012      	str	r0, [sp, #72]
  2b1760:	2204      	movs	r2, #4
  2b1762:	5e88      	ldrsh	r0, [r1, r2]
  2b1764:	f7cd eb14 	blx	27ed90 <_stack+0x1fed90>
  2b1768:	9b13      	ldr	r3, [sp, #76]
  2b176a:	4642      	mov	r2, r8
  2b176c:	6123      	str	r3, [r4, #16]
  2b176e:	9912      	ldr	r1, [sp, #72]
  2b1770:	6161      	str	r1, [r4, #20]
  2b1772:	61a0      	str	r0, [r4, #24]
  2b1774:	6813      	ldr	r3, [r2, #0]
  2b1776:	4648      	mov	r0, r9
  2b1778:	4651      	mov	r1, sl
  2b177a:	581b      	ldr	r3, [r3, r0]
  2b177c:	5afb      	ldrh	r3, [r7, r3]
  2b177e:	005f      	lsls	r7, r3, #1
  2b1780:	18ff      	adds	r7, r7, r3
  2b1782:	680b      	ldr	r3, [r1, #0]
  2b1784:	007f      	lsls	r7, r7, #1
  2b1786:	19df      	adds	r7, r3, r7
  2b1788:	2200      	movs	r2, #0
  2b178a:	5eb8      	ldrsh	r0, [r7, r2]
  2b178c:	0080      	lsls	r0, r0, #2
  2b178e:	f7cd eb00 	blx	27ed90 <_stack+0x1fed90>
  2b1792:	4680      	mov	r8, r0
  2b1794:	2302      	movs	r3, #2
  2b1796:	5ef8      	ldrsh	r0, [r7, r3]
  2b1798:	0080      	lsls	r0, r0, #2
  2b179a:	f7cd eafa 	blx	27ed90 <_stack+0x1fed90>
  2b179e:	4682      	mov	sl, r0
  2b17a0:	2104      	movs	r1, #4
  2b17a2:	5e78      	ldrsh	r0, [r7, r1]
  2b17a4:	f7cd eaf4 	blx	27ed90 <_stack+0x1fed90>
  2b17a8:	4642      	mov	r2, r8
  2b17aa:	4653      	mov	r3, sl
  2b17ac:	61e2      	str	r2, [r4, #28]
  2b17ae:	6223      	str	r3, [r4, #32]
  2b17b0:	6260      	str	r0, [r4, #36]
  2b17b2:	9876      	ldr	r0, [sp, #472]
  2b17b4:	9976      	ldr	r1, [sp, #472]
  2b17b6:	9a1d      	ldr	r2, [sp, #116]
  2b17b8:	6800      	ldr	r0, [r0, #0]
  2b17ba:	9b1c      	ldr	r3, [sp, #112]
  2b17bc:	684f      	ldr	r7, [r1, #4]
  2b17be:	4681      	mov	r9, r0
  2b17c0:	980e      	ldr	r0, [sp, #56]
  2b17c2:	f7f1 ff69 	bl	2a3698 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_>
  2b17c6:	2800      	cmp	r0, #0
  2b17c8:	d001      	beq.n	2b17ce <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x5ca>
  2b17ca:	f000 fc7f 	bl	2b20cc <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xec8>
  2b17ce:	980e      	ldr	r0, [sp, #56]
  2b17d0:	9976      	ldr	r1, [sp, #472]
  2b17d2:	9a1c      	ldr	r2, [sp, #112]
  2b17d4:	9b29      	ldr	r3, [sp, #164]
  2b17d6:	f7f1 ff5f 	bl	2a3698 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_>
  2b17da:	2800      	cmp	r0, #0
  2b17dc:	d001      	beq.n	2b17e2 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x5de>
  2b17de:	f000 fc75 	bl	2b20cc <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xec8>
  2b17e2:	980e      	ldr	r0, [sp, #56]
  2b17e4:	9976      	ldr	r1, [sp, #472]
  2b17e6:	9a29      	ldr	r2, [sp, #164]
  2b17e8:	9b1d      	ldr	r3, [sp, #116]
  2b17ea:	f7f1 ff55 	bl	2a3698 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_>
  2b17ee:	2800      	cmp	r0, #0
  2b17f0:	d001      	beq.n	2b17f6 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x5f2>
  2b17f2:	f000 fc6b 	bl	2b20cc <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xec8>
  2b17f6:	e00f      	b.n	2b1818 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x614>
  2b17f8:	b58637bd 	.word	0xb58637bd
  2b17fc:	00001fff 	.word	0x00001fff
  2b1800:	00005ffd 	.word	0x00005ffd
  2b1804:	0000fffc 	.word	0x0000fffc
  2b1808:	000034dc 	.word	0x000034dc
  2b180c:	00002fe0 	.word	0x00002fe0
  2b1810:	0000250c 	.word	0x0000250c
  2b1814:	000024c4 	.word	0x000024c4
  2b1818:	4641      	mov	r1, r8
  2b181a:	9818      	ldr	r0, [sp, #96]
  2b181c:	f7cd e842 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1820:	9913      	ldr	r1, [sp, #76]
  2b1822:	901e      	str	r0, [sp, #120]
  2b1824:	4648      	mov	r0, r9
  2b1826:	f7cd e83e 	blx	27e8a4 <_stack+0x1fe8a4>
  2b182a:	9912      	ldr	r1, [sp, #72]
  2b182c:	901a      	str	r0, [sp, #104]
  2b182e:	1c38      	adds	r0, r7, #0
  2b1830:	f7cd e838 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1834:	4641      	mov	r1, r8
  2b1836:	901b      	str	r0, [sp, #108]
  2b1838:	4648      	mov	r0, r9
  2b183a:	f7cd e834 	blx	27e8a4 <_stack+0x1fe8a4>
  2b183e:	4651      	mov	r1, sl
  2b1840:	9020      	str	r0, [sp, #128]
  2b1842:	1c38      	adds	r0, r7, #0
  2b1844:	f7cd e82e 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1848:	9913      	ldr	r1, [sp, #76]
  2b184a:	9021      	str	r0, [sp, #132]
  2b184c:	4640      	mov	r0, r8
  2b184e:	f7cd e82a 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1852:	9912      	ldr	r1, [sp, #72]
  2b1854:	9006      	str	r0, [sp, #24]
  2b1856:	4650      	mov	r0, sl
  2b1858:	f7cd e824 	blx	27e8a4 <_stack+0x1fe8a4>
  2b185c:	4651      	mov	r1, sl
  2b185e:	9019      	str	r0, [sp, #100]
  2b1860:	9815      	ldr	r0, [sp, #84]
  2b1862:	f7cd e820 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1866:	9915      	ldr	r1, [sp, #84]
  2b1868:	901f      	str	r0, [sp, #124]
  2b186a:	1c38      	adds	r0, r7, #0
  2b186c:	f7cd e81a 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1870:	9918      	ldr	r1, [sp, #96]
  2b1872:	1c07      	adds	r7, r0, #0
  2b1874:	9813      	ldr	r0, [sp, #76]
  2b1876:	f7cd e816 	blx	27e8a4 <_stack+0x1fe8a4>
  2b187a:	1c01      	adds	r1, r0, #0
  2b187c:	1c38      	adds	r0, r7, #0
  2b187e:	f7cd ec86 	blx	27f18c <_stack+0x1ff18c>
  2b1882:	9918      	ldr	r1, [sp, #96]
  2b1884:	4680      	mov	r8, r0
  2b1886:	4648      	mov	r0, r9
  2b1888:	f7cd e80c 	blx	27e8a4 <_stack+0x1fe8a4>
  2b188c:	9915      	ldr	r1, [sp, #84]
  2b188e:	1c07      	adds	r7, r0, #0
  2b1890:	9812      	ldr	r0, [sp, #72]
  2b1892:	f7cd e808 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1896:	1c01      	adds	r1, r0, #0
  2b1898:	1c38      	adds	r0, r7, #0
  2b189a:	f7cd ec78 	blx	27f18c <_stack+0x1ff18c>
  2b189e:	1c01      	adds	r1, r0, #0
  2b18a0:	4640      	mov	r0, r8
  2b18a2:	f7cd e800 	blx	27e8a4 <_stack+0x1fe8a4>
  2b18a6:	2100      	movs	r1, #0
  2b18a8:	f7cd e868 	blx	27e97c <_stack+0x1fe97c>
  2b18ac:	2800      	cmp	r0, #0
  2b18ae:	d024      	beq.n	2b18fa <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x6f6>
  2b18b0:	9906      	ldr	r1, [sp, #24]
  2b18b2:	981b      	ldr	r0, [sp, #108]
  2b18b4:	f7cd ec6a 	blx	27f18c <_stack+0x1ff18c>
  2b18b8:	9919      	ldr	r1, [sp, #100]
  2b18ba:	1c07      	adds	r7, r0, #0
  2b18bc:	981a      	ldr	r0, [sp, #104]
  2b18be:	f7cd ec66 	blx	27f18c <_stack+0x1ff18c>
  2b18c2:	1c01      	adds	r1, r0, #0
  2b18c4:	1c38      	adds	r0, r7, #0
  2b18c6:	f7cc efee 	blx	27e8a4 <_stack+0x1fe8a4>
  2b18ca:	2100      	movs	r1, #0
  2b18cc:	f7cd e856 	blx	27e97c <_stack+0x1fe97c>
  2b18d0:	2800      	cmp	r0, #0
  2b18d2:	d012      	beq.n	2b18fa <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x6f6>
  2b18d4:	991e      	ldr	r1, [sp, #120]
  2b18d6:	9821      	ldr	r0, [sp, #132]
  2b18d8:	f7cd ec58 	blx	27f18c <_stack+0x1ff18c>
  2b18dc:	991f      	ldr	r1, [sp, #124]
  2b18de:	1c07      	adds	r7, r0, #0
  2b18e0:	9820      	ldr	r0, [sp, #128]
  2b18e2:	f7cd ec54 	blx	27f18c <_stack+0x1ff18c>
  2b18e6:	1c01      	adds	r1, r0, #0
  2b18e8:	1c38      	adds	r0, r7, #0
  2b18ea:	f7cc efdc 	blx	27e8a4 <_stack+0x1fe8a4>
  2b18ee:	2100      	movs	r1, #0
  2b18f0:	f7cd e844 	blx	27e97c <_stack+0x1fe97c>
  2b18f4:	2800      	cmp	r0, #0
  2b18f6:	d000      	beq.n	2b18fa <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x6f6>
  2b18f8:	e2fe      	b.n	2b1ef8 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xcf4>
  2b18fa:	9907      	ldr	r1, [sp, #28]
  2b18fc:	9a0b      	ldr	r2, [sp, #44]
  2b18fe:	2001      	movs	r0, #1
  2b1900:	4483      	add	fp, r0
  2b1902:	588b      	ldr	r3, [r1, r2]
  2b1904:	9805      	ldr	r0, [sp, #20]
  2b1906:	9909      	ldr	r1, [sp, #36]
  2b1908:	681b      	ldr	r3, [r3, #0]
  2b190a:	581b      	ldr	r3, [r3, r0]
  2b190c:	5a5b      	ldrh	r3, [r3, r1]
  2b190e:	455b      	cmp	r3, fp
  2b1910:	dd00      	ble.n	2b1914 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x710>
  2b1912:	e6ad      	b.n	2b1670 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x46c>
  2b1914:	9d07      	ldr	r5, [sp, #28]
  2b1916:	9911      	ldr	r1, [sp, #68]
  2b1918:	980c      	ldr	r0, [sp, #48]
  2b191a:	f7cc efc4 	blx	27e8a4 <_stack+0x1fe8a4>
  2b191e:	9910      	ldr	r1, [sp, #64]
  2b1920:	9015      	str	r0, [sp, #84]
  2b1922:	980d      	ldr	r0, [sp, #52]
  2b1924:	f7cc efbe 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1928:	9906      	ldr	r1, [sp, #24]
  2b192a:	9018      	str	r0, [sp, #96]
  2b192c:	981b      	ldr	r0, [sp, #108]
  2b192e:	f7cd ec2e 	blx	27f18c <_stack+0x1ff18c>
  2b1932:	991a      	ldr	r1, [sp, #104]
  2b1934:	1c06      	adds	r6, r0, #0
  2b1936:	9819      	ldr	r0, [sp, #100]
  2b1938:	f7cd ec28 	blx	27f18c <_stack+0x1ff18c>
  2b193c:	1c01      	adds	r1, r0, #0
  2b193e:	1c30      	adds	r0, r6, #0
  2b1940:	f7cc efb0 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1944:	2100      	movs	r1, #0
  2b1946:	f7cd e94c 	blx	27ebe0 <_stack+0x1febe0>
  2b194a:	2800      	cmp	r0, #0
  2b194c:	d100      	bne.n	2b1950 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x74c>
  2b194e:	e1dc      	b.n	2b1d0a <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xb06>
  2b1950:	9928      	ldr	r1, [sp, #160]
  2b1952:	980a      	ldr	r0, [sp, #40]
  2b1954:	f7cd ec1a 	blx	27f18c <_stack+0x1ff18c>
  2b1958:	9927      	ldr	r1, [sp, #156]
  2b195a:	1c06      	adds	r6, r0, #0
  2b195c:	9814      	ldr	r0, [sp, #80]
  2b195e:	f7cd ec16 	blx	27f18c <_stack+0x1ff18c>
  2b1962:	1c01      	adds	r1, r0, #0
  2b1964:	1c30      	adds	r0, r6, #0
  2b1966:	f7cc ef9e 	blx	27e8a4 <_stack+0x1fe8a4>
  2b196a:	9918      	ldr	r1, [sp, #96]
  2b196c:	1c07      	adds	r7, r0, #0
  2b196e:	980a      	ldr	r0, [sp, #40]
  2b1970:	f7cd ec0c 	blx	27f18c <_stack+0x1ff18c>
  2b1974:	9915      	ldr	r1, [sp, #84]
  2b1976:	1c06      	adds	r6, r0, #0
  2b1978:	9814      	ldr	r0, [sp, #80]
  2b197a:	f7cd ec08 	blx	27f18c <_stack+0x1ff18c>
  2b197e:	1c01      	adds	r1, r0, #0
  2b1980:	1c30      	adds	r0, r6, #0
  2b1982:	f7cc ef90 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1986:	1c01      	adds	r1, r0, #0
  2b1988:	1c38      	adds	r0, r7, #0
  2b198a:	f7cd ec00 	blx	27f18c <_stack+0x1ff18c>
  2b198e:	2100      	movs	r1, #0
  2b1990:	f7cd e926 	blx	27ebe0 <_stack+0x1febe0>
  2b1994:	2800      	cmp	r0, #0
  2b1996:	d100      	bne.n	2b199a <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x796>
  2b1998:	e1b7      	b.n	2b1d0a <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xb06>
  2b199a:	9817      	ldr	r0, [sp, #92]
  2b199c:	8821      	ldrh	r1, [r4, #0]
  2b199e:	4fc4      	ldr	r7, [pc, #784]	(2b1cb0 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xaac>)
  2b19a0:	582b      	ldr	r3, [r5, r0]
  2b19a2:	008a      	lsls	r2, r1, #2
  2b19a4:	911c      	str	r1, [sp, #112]
  2b19a6:	9205      	str	r2, [sp, #20]
  2b19a8:	681e      	ldr	r6, [r3, #0]
  2b19aa:	8863      	ldrh	r3, [r4, #2]
  2b19ac:	2103      	movs	r1, #3
  2b19ae:	1c18      	adds	r0, r3, #0
  2b19b0:	931b      	str	r3, [sp, #108]
  2b19b2:	f7cd eb56 	blx	27f060 <_stack+0x1ff060>
  2b19b6:	0400      	lsls	r0, r0, #16
  2b19b8:	0c00      	lsrs	r0, r0, #16
  2b19ba:	4680      	mov	r8, r0
  2b19bc:	0040      	lsls	r0, r0, #1
  2b19be:	900c      	str	r0, [sp, #48]
  2b19c0:	9805      	ldr	r0, [sp, #20]
  2b19c2:	990c      	ldr	r1, [sp, #48]
  2b19c4:	5833      	ldr	r3, [r6, r0]
  2b19c6:	685b      	ldr	r3, [r3, #4]
  2b19c8:	5a5b      	ldrh	r3, [r3, r1]
  2b19ca:	401f      	ands	r7, r3
  2b19cc:	007a      	lsls	r2, r7, #1
  2b19ce:	19d7      	adds	r7, r2, r7
  2b19d0:	4ab8      	ldr	r2, [pc, #736]	(2b1cb4 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xab0>)
  2b19d2:	4297      	cmp	r7, r2
  2b19d4:	d01a      	beq.n	2b1a0c <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x808>
  2b19d6:	0b5b      	lsrs	r3, r3, #13
  2b19d8:	469a      	mov	sl, r3
  2b19da:	1c38      	adds	r0, r7, #0
  2b19dc:	009b      	lsls	r3, r3, #2
  2b19de:	2103      	movs	r1, #3
  2b19e0:	599e      	ldr	r6, [r3, r6]
  2b19e2:	f7cd eb3e 	blx	27f060 <_stack+0x1ff060>
  2b19e6:	68f3      	ldr	r3, [r6, #12]
  2b19e8:	0400      	lsls	r0, r0, #16
  2b19ea:	0bc0      	lsrs	r0, r0, #15
  2b19ec:	5ac2      	ldrh	r2, [r0, r3]
  2b19ee:	2303      	movs	r3, #3
  2b19f0:	4013      	ands	r3, r2
  2b19f2:	2b01      	cmp	r3, #1
  2b19f4:	d00a      	beq.n	2b1a0c <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x808>
  2b19f6:	2b02      	cmp	r3, #2
  2b19f8:	d008      	beq.n	2b1a0c <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x808>
  2b19fa:	4baf      	ldr	r3, [pc, #700]	(2b1cb8 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xab4>)
  2b19fc:	980f      	ldr	r0, [sp, #60]
  2b19fe:	401a      	ands	r2, r3
  2b1a00:	582b      	ldr	r3, [r5, r0]
  2b1a02:	881b      	ldrh	r3, [r3, #0]
  2b1a04:	429a      	cmp	r2, r3
  2b1a06:	d001      	beq.n	2b1a0c <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x808>
  2b1a08:	f000 fc80 	bl	2b230c <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x1108>
  2b1a0c:	4aab      	ldr	r2, [pc, #684]	(2b1cbc <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xab8>)
  2b1a0e:	9805      	ldr	r0, [sp, #20]
  2b1a10:	990c      	ldr	r1, [sp, #48]
  2b1a12:	58ab      	ldr	r3, [r5, r2]
  2b1a14:	920b      	str	r2, [sp, #44]
  2b1a16:	681b      	ldr	r3, [r3, #0]
  2b1a18:	581b      	ldr	r3, [r3, r0]
  2b1a1a:	5a5b      	ldrh	r3, [r3, r1]
  2b1a1c:	2b00      	cmp	r3, #0
  2b1a1e:	d100      	bne.n	2b1a22 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x81e>
  2b1a20:	e162      	b.n	2b1ce8 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xae4>
  2b1a22:	1c23      	adds	r3, r4, #0
  2b1a24:	1d22      	adds	r2, r4, #4
  2b1a26:	3310      	adds	r3, #16
  2b1a28:	9213      	str	r2, [sp, #76]
  2b1a2a:	9312      	str	r3, [sp, #72]
  2b1a2c:	9a17      	ldr	r2, [sp, #92]
  2b1a2e:	4ba4      	ldr	r3, [pc, #656]	(2b1cc0 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xabc>)
  2b1a30:	1c20      	adds	r0, r4, #0
  2b1a32:	301c      	adds	r0, #28
  2b1a34:	58ee      	ldr	r6, [r5, r3]
  2b1a36:	4641      	mov	r1, r8
  2b1a38:	901d      	str	r0, [sp, #116]
  2b1a3a:	58aa      	ldr	r2, [r5, r2]
  2b1a3c:	4ba1      	ldr	r3, [pc, #644]	(2b1cc4 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xac0>)
  2b1a3e:	48a2      	ldr	r0, [pc, #648]	(2b1cc8 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xac4>)
  2b1a40:	0089      	lsls	r1, r1, #2
  2b1a42:	9108      	str	r1, [sp, #32]
  2b1a44:	2100      	movs	r1, #0
  2b1a46:	9507      	str	r5, [sp, #28]
  2b1a48:	468b      	mov	fp, r1
  2b1a4a:	9319      	str	r3, [sp, #100]
  2b1a4c:	901a      	str	r0, [sp, #104]
  2b1a4e:	1c15      	adds	r5, r2, #0
  2b1a50:	9805      	ldr	r0, [sp, #20]
  2b1a52:	6832      	ldr	r2, [r6, #0]
  2b1a54:	4659      	mov	r1, fp
  2b1a56:	004b      	lsls	r3, r1, #1
  2b1a58:	5812      	ldr	r2, [r2, r0]
  2b1a5a:	9908      	ldr	r1, [sp, #32]
  2b1a5c:	5852      	ldr	r2, [r2, r1]
  2b1a5e:	5ad2      	ldrh	r2, [r2, r3]
  2b1a60:	0b52      	lsrs	r2, r2, #13
  2b1a62:	8022      	strh	r2, [r4, #0]
  2b1a64:	6831      	ldr	r1, [r6, #0]
  2b1a66:	0092      	lsls	r2, r2, #2
  2b1a68:	4691      	mov	r9, r2
  2b1a6a:	5809      	ldr	r1, [r1, r0]
  2b1a6c:	9808      	ldr	r0, [sp, #32]
  2b1a6e:	5809      	ldr	r1, [r1, r0]
  2b1a70:	5acf      	ldrh	r7, [r1, r3]
  2b1a72:	498f      	ldr	r1, [pc, #572]	(2b1cb0 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xaac>)
  2b1a74:	400f      	ands	r7, r1
  2b1a76:	007b      	lsls	r3, r7, #1
  2b1a78:	19df      	adds	r7, r3, r7
  2b1a7a:	8067      	strh	r7, [r4, #2]
  2b1a7c:	682b      	ldr	r3, [r5, #0]
  2b1a7e:	2103      	movs	r1, #3
  2b1a80:	1c38      	adds	r0, r7, #0
  2b1a82:	58d3      	ldr	r3, [r2, r3]
  2b1a84:	4698      	mov	r8, r3
  2b1a86:	f7cd eaec 	blx	27f060 <_stack+0x1ff060>
  2b1a8a:	4641      	mov	r1, r8
  2b1a8c:	68cb      	ldr	r3, [r1, #12]
  2b1a8e:	0400      	lsls	r0, r0, #16
  2b1a90:	0bc0      	lsrs	r0, r0, #15
  2b1a92:	5ac3      	ldrh	r3, [r0, r3]
  2b1a94:	2203      	movs	r2, #3
  2b1a96:	401a      	ands	r2, r3
  2b1a98:	3a01      	subs	r2, #1
  2b1a9a:	2a01      	cmp	r2, #1
  2b1a9c:	d800      	bhi.n	2b1aa0 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x89c>
  2b1a9e:	e115      	b.n	2b1ccc <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xac8>
  2b1aa0:	4a85      	ldr	r2, [pc, #532]	(2b1cb8 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xab4>)
  2b1aa2:	9807      	ldr	r0, [sp, #28]
  2b1aa4:	990f      	ldr	r1, [sp, #60]
  2b1aa6:	4013      	ands	r3, r2
  2b1aa8:	5842      	ldr	r2, [r0, r1]
  2b1aaa:	8812      	ldrh	r2, [r2, #0]
  2b1aac:	4293      	cmp	r3, r2
  2b1aae:	d100      	bne.n	2b1ab2 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x8ae>
  2b1ab0:	e10c      	b.n	2b1ccc <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xac8>
  2b1ab2:	9b1a      	ldr	r3, [sp, #104]
  2b1ab4:	9a19      	ldr	r2, [sp, #100]
  2b1ab6:	58c3      	ldr	r3, [r0, r3]
  2b1ab8:	5882      	ldr	r2, [r0, r2]
  2b1aba:	4648      	mov	r0, r9
  2b1abc:	4698      	mov	r8, r3
  2b1abe:	681b      	ldr	r3, [r3, #0]
  2b1ac0:	4692      	mov	sl, r2
  2b1ac2:	007a      	lsls	r2, r7, #1
  2b1ac4:	581b      	ldr	r3, [r3, r0]
  2b1ac6:	4651      	mov	r1, sl
  2b1ac8:	5ad3      	ldrh	r3, [r2, r3]
  2b1aca:	005a      	lsls	r2, r3, #1
  2b1acc:	18d3      	adds	r3, r2, r3
  2b1ace:	680a      	ldr	r2, [r1, #0]
  2b1ad0:	005b      	lsls	r3, r3, #1
  2b1ad2:	18d2      	adds	r2, r2, r3
  2b1ad4:	9206      	str	r2, [sp, #24]
  2b1ad6:	2300      	movs	r3, #0
  2b1ad8:	5ed0      	ldrsh	r0, [r2, r3]
  2b1ada:	0080      	lsls	r0, r0, #2
  2b1adc:	f7cd e958 	blx	27ed90 <_stack+0x1fed90>
  2b1ae0:	9906      	ldr	r1, [sp, #24]
  2b1ae2:	9010      	str	r0, [sp, #64]
  2b1ae4:	2202      	movs	r2, #2
  2b1ae6:	5e88      	ldrsh	r0, [r1, r2]
  2b1ae8:	0080      	lsls	r0, r0, #2
  2b1aea:	f7cd e952 	blx	27ed90 <_stack+0x1fed90>
  2b1aee:	9b06      	ldr	r3, [sp, #24]
  2b1af0:	9011      	str	r0, [sp, #68]
  2b1af2:	2104      	movs	r1, #4
  2b1af4:	5e58      	ldrsh	r0, [r3, r1]
  2b1af6:	f7cd e94c 	blx	27ed90 <_stack+0x1fed90>
  2b1afa:	9a10      	ldr	r2, [sp, #64]
  2b1afc:	4649      	mov	r1, r9
  2b1afe:	6062      	str	r2, [r4, #4]
  2b1b00:	9b11      	ldr	r3, [sp, #68]
  2b1b02:	60e0      	str	r0, [r4, #12]
  2b1b04:	4640      	mov	r0, r8
  2b1b06:	60a3      	str	r3, [r4, #8]
  2b1b08:	6803      	ldr	r3, [r0, #0]
  2b1b0a:	1c7a      	adds	r2, r7, #1
  2b1b0c:	0052      	lsls	r2, r2, #1
  2b1b0e:	585b      	ldr	r3, [r3, r1]
  2b1b10:	4650      	mov	r0, sl
  2b1b12:	3702      	adds	r7, #2
  2b1b14:	5ad3      	ldrh	r3, [r2, r3]
  2b1b16:	007f      	lsls	r7, r7, #1
  2b1b18:	005a      	lsls	r2, r3, #1
  2b1b1a:	18d3      	adds	r3, r2, r3
  2b1b1c:	6802      	ldr	r2, [r0, #0]
  2b1b1e:	005b      	lsls	r3, r3, #1
  2b1b20:	18d2      	adds	r2, r2, r3
  2b1b22:	9206      	str	r2, [sp, #24]
  2b1b24:	2100      	movs	r1, #0
  2b1b26:	5e50      	ldrsh	r0, [r2, r1]
  2b1b28:	0080      	lsls	r0, r0, #2
  2b1b2a:	f7cd e932 	blx	27ed90 <_stack+0x1fed90>
  2b1b2e:	9a06      	ldr	r2, [sp, #24]
  2b1b30:	9009      	str	r0, [sp, #36]
  2b1b32:	2302      	movs	r3, #2
  2b1b34:	5ed0      	ldrsh	r0, [r2, r3]
  2b1b36:	0080      	lsls	r0, r0, #2
  2b1b38:	f7cd e92a 	blx	27ed90 <_stack+0x1fed90>
  2b1b3c:	9906      	ldr	r1, [sp, #24]
  2b1b3e:	900d      	str	r0, [sp, #52]
  2b1b40:	2204      	movs	r2, #4
  2b1b42:	5e88      	ldrsh	r0, [r1, r2]
  2b1b44:	f7cd e924 	blx	27ed90 <_stack+0x1fed90>
  2b1b48:	9b09      	ldr	r3, [sp, #36]
  2b1b4a:	4642      	mov	r2, r8
  2b1b4c:	6123      	str	r3, [r4, #16]
  2b1b4e:	990d      	ldr	r1, [sp, #52]
  2b1b50:	6161      	str	r1, [r4, #20]
  2b1b52:	61a0      	str	r0, [r4, #24]
  2b1b54:	6813      	ldr	r3, [r2, #0]
  2b1b56:	4648      	mov	r0, r9
  2b1b58:	4651      	mov	r1, sl
  2b1b5a:	581b      	ldr	r3, [r3, r0]
  2b1b5c:	5afb      	ldrh	r3, [r7, r3]
  2b1b5e:	005f      	lsls	r7, r3, #1
  2b1b60:	18ff      	adds	r7, r7, r3
  2b1b62:	680b      	ldr	r3, [r1, #0]
  2b1b64:	007f      	lsls	r7, r7, #1
  2b1b66:	19df      	adds	r7, r3, r7
  2b1b68:	2200      	movs	r2, #0
  2b1b6a:	5eb8      	ldrsh	r0, [r7, r2]
  2b1b6c:	0080      	lsls	r0, r0, #2
  2b1b6e:	f7cd e910 	blx	27ed90 <_stack+0x1fed90>
  2b1b72:	4680      	mov	r8, r0
  2b1b74:	2302      	movs	r3, #2
  2b1b76:	5ef8      	ldrsh	r0, [r7, r3]
  2b1b78:	0080      	lsls	r0, r0, #2
  2b1b7a:	f7cd e90a 	blx	27ed90 <_stack+0x1fed90>
  2b1b7e:	4682      	mov	sl, r0
  2b1b80:	2104      	movs	r1, #4
  2b1b82:	5e78      	ldrsh	r0, [r7, r1]
  2b1b84:	f7cd e904 	blx	27ed90 <_stack+0x1fed90>
  2b1b88:	4642      	mov	r2, r8
  2b1b8a:	4653      	mov	r3, sl
  2b1b8c:	61e2      	str	r2, [r4, #28]
  2b1b8e:	6223      	str	r3, [r4, #32]
  2b1b90:	6260      	str	r0, [r4, #36]
  2b1b92:	9876      	ldr	r0, [sp, #472]
  2b1b94:	9976      	ldr	r1, [sp, #472]
  2b1b96:	9a13      	ldr	r2, [sp, #76]
  2b1b98:	6800      	ldr	r0, [r0, #0]
  2b1b9a:	9b12      	ldr	r3, [sp, #72]
  2b1b9c:	684f      	ldr	r7, [r1, #4]
  2b1b9e:	4681      	mov	r9, r0
  2b1ba0:	980e      	ldr	r0, [sp, #56]
  2b1ba2:	f7f1 fd79 	bl	2a3698 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_>
  2b1ba6:	2800      	cmp	r0, #0
  2b1ba8:	d000      	beq.n	2b1bac <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x9a8>
  2b1baa:	e28f      	b.n	2b20cc <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xec8>
  2b1bac:	980e      	ldr	r0, [sp, #56]
  2b1bae:	9976      	ldr	r1, [sp, #472]
  2b1bb0:	9a12      	ldr	r2, [sp, #72]
  2b1bb2:	9b1d      	ldr	r3, [sp, #116]
  2b1bb4:	f7f1 fd70 	bl	2a3698 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_>
  2b1bb8:	2800      	cmp	r0, #0
  2b1bba:	d000      	beq.n	2b1bbe <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x9ba>
  2b1bbc:	e286      	b.n	2b20cc <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xec8>
  2b1bbe:	980e      	ldr	r0, [sp, #56]
  2b1bc0:	9976      	ldr	r1, [sp, #472]
  2b1bc2:	9a1d      	ldr	r2, [sp, #116]
  2b1bc4:	9b13      	ldr	r3, [sp, #76]
  2b1bc6:	f7f1 fd67 	bl	2a3698 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_>
  2b1bca:	2800      	cmp	r0, #0
  2b1bcc:	d000      	beq.n	2b1bd0 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x9cc>
  2b1bce:	e27d      	b.n	2b20cc <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xec8>
  2b1bd0:	4641      	mov	r1, r8
  2b1bd2:	4648      	mov	r0, r9
  2b1bd4:	f7cc ee66 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1bd8:	4651      	mov	r1, sl
  2b1bda:	9020      	str	r0, [sp, #128]
  2b1bdc:	1c38      	adds	r0, r7, #0
  2b1bde:	f7cc ee62 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1be2:	4641      	mov	r1, r8
  2b1be4:	9021      	str	r0, [sp, #132]
  2b1be6:	9810      	ldr	r0, [sp, #64]
  2b1be8:	f7cc ee5c 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1bec:	4651      	mov	r1, sl
  2b1bee:	901e      	str	r0, [sp, #120]
  2b1bf0:	9811      	ldr	r0, [sp, #68]
  2b1bf2:	f7cc ee58 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1bf6:	9911      	ldr	r1, [sp, #68]
  2b1bf8:	901f      	str	r0, [sp, #124]
  2b1bfa:	1c38      	adds	r0, r7, #0
  2b1bfc:	f7cc ee52 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1c00:	9910      	ldr	r1, [sp, #64]
  2b1c02:	9006      	str	r0, [sp, #24]
  2b1c04:	9809      	ldr	r0, [sp, #36]
  2b1c06:	f7cc ee4e 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1c0a:	1c01      	adds	r1, r0, #0
  2b1c0c:	9806      	ldr	r0, [sp, #24]
  2b1c0e:	f7cd eabe 	blx	27f18c <_stack+0x1ff18c>
  2b1c12:	9910      	ldr	r1, [sp, #64]
  2b1c14:	9006      	str	r0, [sp, #24]
  2b1c16:	4648      	mov	r0, r9
  2b1c18:	f7cc ee44 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1c1c:	9911      	ldr	r1, [sp, #68]
  2b1c1e:	9010      	str	r0, [sp, #64]
  2b1c20:	980d      	ldr	r0, [sp, #52]
  2b1c22:	f7cc ee40 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1c26:	1c01      	adds	r1, r0, #0
  2b1c28:	9810      	ldr	r0, [sp, #64]
  2b1c2a:	f7cd eab0 	blx	27f18c <_stack+0x1ff18c>
  2b1c2e:	1c01      	adds	r1, r0, #0
  2b1c30:	9806      	ldr	r0, [sp, #24]
  2b1c32:	f7cc ee38 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1c36:	2100      	movs	r1, #0
  2b1c38:	f7cc eea0 	blx	27e97c <_stack+0x1fe97c>
  2b1c3c:	2800      	cmp	r0, #0
  2b1c3e:	d045      	beq.n	2b1ccc <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xac8>
  2b1c40:	1c38      	adds	r0, r7, #0
  2b1c42:	990d      	ldr	r1, [sp, #52]
  2b1c44:	f7cc ee2e 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1c48:	9909      	ldr	r1, [sp, #36]
  2b1c4a:	1c07      	adds	r7, r0, #0
  2b1c4c:	4640      	mov	r0, r8
  2b1c4e:	f7cc ee2a 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1c52:	1c01      	adds	r1, r0, #0
  2b1c54:	1c38      	adds	r0, r7, #0
  2b1c56:	f7cd ea9a 	blx	27f18c <_stack+0x1ff18c>
  2b1c5a:	9909      	ldr	r1, [sp, #36]
  2b1c5c:	4680      	mov	r8, r0
  2b1c5e:	4648      	mov	r0, r9
  2b1c60:	f7cc ee20 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1c64:	990d      	ldr	r1, [sp, #52]
  2b1c66:	1c07      	adds	r7, r0, #0
  2b1c68:	4650      	mov	r0, sl
  2b1c6a:	f7cc ee1c 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1c6e:	1c01      	adds	r1, r0, #0
  2b1c70:	1c38      	adds	r0, r7, #0
  2b1c72:	f7cd ea8c 	blx	27f18c <_stack+0x1ff18c>
  2b1c76:	1c01      	adds	r1, r0, #0
  2b1c78:	4640      	mov	r0, r8
  2b1c7a:	f7cc ee14 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1c7e:	2100      	movs	r1, #0
  2b1c80:	f7cc ee7c 	blx	27e97c <_stack+0x1fe97c>
  2b1c84:	2800      	cmp	r0, #0
  2b1c86:	d021      	beq.n	2b1ccc <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xac8>
  2b1c88:	991e      	ldr	r1, [sp, #120]
  2b1c8a:	9821      	ldr	r0, [sp, #132]
  2b1c8c:	f7cd ea7e 	blx	27f18c <_stack+0x1ff18c>
  2b1c90:	991f      	ldr	r1, [sp, #124]
  2b1c92:	1c07      	adds	r7, r0, #0
  2b1c94:	9820      	ldr	r0, [sp, #128]
  2b1c96:	f7cd ea7a 	blx	27f18c <_stack+0x1ff18c>
  2b1c9a:	1c01      	adds	r1, r0, #0
  2b1c9c:	1c38      	adds	r0, r7, #0
  2b1c9e:	f7cc ee02 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1ca2:	2100      	movs	r1, #0
  2b1ca4:	f7cc ee6a 	blx	27e97c <_stack+0x1fe97c>
  2b1ca8:	2800      	cmp	r0, #0
  2b1caa:	d000      	beq.n	2b1cae <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xaaa>
  2b1cac:	e124      	b.n	2b1ef8 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xcf4>
  2b1cae:	e00d      	b.n	2b1ccc <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xac8>
  2b1cb0:	00001fff 	.word	0x00001fff
  2b1cb4:	00005ffd 	.word	0x00005ffd
  2b1cb8:	0000fffc 	.word	0x0000fffc
  2b1cbc:	000034dc 	.word	0x000034dc
  2b1cc0:	00002fe0 	.word	0x00002fe0
  2b1cc4:	0000250c 	.word	0x0000250c
  2b1cc8:	000024c4 	.word	0x000024c4
  2b1ccc:	9907      	ldr	r1, [sp, #28]
  2b1cce:	9a0b      	ldr	r2, [sp, #44]
  2b1cd0:	2001      	movs	r0, #1
  2b1cd2:	4483      	add	fp, r0
  2b1cd4:	588b      	ldr	r3, [r1, r2]
  2b1cd6:	9805      	ldr	r0, [sp, #20]
  2b1cd8:	990c      	ldr	r1, [sp, #48]
  2b1cda:	681b      	ldr	r3, [r3, #0]
  2b1cdc:	581b      	ldr	r3, [r3, r0]
  2b1cde:	5a5b      	ldrh	r3, [r3, r1]
  2b1ce0:	455b      	cmp	r3, fp
  2b1ce2:	dd00      	ble.n	2b1ce6 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xae2>
  2b1ce4:	e6b4      	b.n	2b1a50 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x84c>
  2b1ce6:	9d07      	ldr	r5, [sp, #28]
  2b1ce8:	a857      	add	r0, sp, #348
  2b1cea:	991c      	ldr	r1, [sp, #112]
  2b1cec:	9a1b      	ldr	r2, [sp, #108]
  2b1cee:	f7f1 f97f 	bl	2a2ff0 <_ZN16PhysicAttributes20GetHeightmapPositionEii>
  2b1cf2:	9a1b      	ldr	r2, [sp, #108]
  2b1cf4:	a854      	add	r0, sp, #336
  2b1cf6:	991c      	ldr	r1, [sp, #112]
  2b1cf8:	3201      	adds	r2, #1
  2b1cfa:	f7f1 f979 	bl	2a2ff0 <_ZN16PhysicAttributes20GetHeightmapPositionEii>
  2b1cfe:	9a1b      	ldr	r2, [sp, #108]
  2b1d00:	a851      	add	r0, sp, #324
  2b1d02:	991c      	ldr	r1, [sp, #112]
  2b1d04:	3202      	adds	r2, #2
  2b1d06:	f7f1 f973 	bl	2a2ff0 <_ZN16PhysicAttributes20GetHeightmapPositionEii>
  2b1d0a:	9921      	ldr	r1, [sp, #132]
  2b1d0c:	981e      	ldr	r0, [sp, #120]
  2b1d0e:	f7cd ea3e 	blx	27f18c <_stack+0x1ff18c>
  2b1d12:	991f      	ldr	r1, [sp, #124]
  2b1d14:	1c06      	adds	r6, r0, #0
  2b1d16:	9820      	ldr	r0, [sp, #128]
  2b1d18:	f7cd ea38 	blx	27f18c <_stack+0x1ff18c>
  2b1d1c:	1c01      	adds	r1, r0, #0
  2b1d1e:	1c30      	adds	r0, r6, #0
  2b1d20:	f7cc edc0 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1d24:	2100      	movs	r1, #0
  2b1d26:	f7cc ef5c 	blx	27ebe0 <_stack+0x1febe0>
  2b1d2a:	2800      	cmp	r0, #0
  2b1d2c:	d100      	bne.n	2b1d30 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xb2c>
  2b1d2e:	e275      	b.n	2b221c <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x1018>
  2b1d30:	9918      	ldr	r1, [sp, #96]
  2b1d32:	980a      	ldr	r0, [sp, #40]
  2b1d34:	f7cd ea2a 	blx	27f18c <_stack+0x1ff18c>
  2b1d38:	9915      	ldr	r1, [sp, #84]
  2b1d3a:	1c06      	adds	r6, r0, #0
  2b1d3c:	9814      	ldr	r0, [sp, #80]
  2b1d3e:	f7cd ea26 	blx	27f18c <_stack+0x1ff18c>
  2b1d42:	1c01      	adds	r1, r0, #0
  2b1d44:	1c30      	adds	r0, r6, #0
  2b1d46:	f7cc edae 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1d4a:	9924      	ldr	r1, [sp, #144]
  2b1d4c:	1c07      	adds	r7, r0, #0
  2b1d4e:	980a      	ldr	r0, [sp, #40]
  2b1d50:	f7cd ea1c 	blx	27f18c <_stack+0x1ff18c>
  2b1d54:	9923      	ldr	r1, [sp, #140]
  2b1d56:	1c06      	adds	r6, r0, #0
  2b1d58:	9814      	ldr	r0, [sp, #80]
  2b1d5a:	f7cd ea18 	blx	27f18c <_stack+0x1ff18c>
  2b1d5e:	1c01      	adds	r1, r0, #0
  2b1d60:	1c30      	adds	r0, r6, #0
  2b1d62:	f7cc eda0 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1d66:	1c01      	adds	r1, r0, #0
  2b1d68:	1c38      	adds	r0, r7, #0
  2b1d6a:	f7cd ea10 	blx	27f18c <_stack+0x1ff18c>
  2b1d6e:	2100      	movs	r1, #0
  2b1d70:	f7cc ef36 	blx	27ebe0 <_stack+0x1febe0>
  2b1d74:	2800      	cmp	r0, #0
  2b1d76:	d100      	bne.n	2b1d7a <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xb76>
  2b1d78:	e250      	b.n	2b221c <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x1018>
  2b1d7a:	9817      	ldr	r0, [sp, #92]
  2b1d7c:	2103      	movs	r1, #3
  2b1d7e:	4fda      	ldr	r7, [pc, #872]	(2b20e8 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xee4>)
  2b1d80:	582b      	ldr	r3, [r5, r0]
  2b1d82:	681e      	ldr	r6, [r3, #0]
  2b1d84:	8823      	ldrh	r3, [r4, #0]
  2b1d86:	009b      	lsls	r3, r3, #2
  2b1d88:	9305      	str	r3, [sp, #20]
  2b1d8a:	8860      	ldrh	r0, [r4, #2]
  2b1d8c:	f7cd e968 	blx	27f060 <_stack+0x1ff060>
  2b1d90:	0400      	lsls	r0, r0, #16
  2b1d92:	0c00      	lsrs	r0, r0, #16
  2b1d94:	9905      	ldr	r1, [sp, #20]
  2b1d96:	4680      	mov	r8, r0
  2b1d98:	0040      	lsls	r0, r0, #1
  2b1d9a:	900c      	str	r0, [sp, #48]
  2b1d9c:	5873      	ldr	r3, [r6, r1]
  2b1d9e:	689b      	ldr	r3, [r3, #8]
  2b1da0:	5a1b      	ldrh	r3, [r3, r0]
  2b1da2:	401f      	ands	r7, r3
  2b1da4:	007a      	lsls	r2, r7, #1
  2b1da6:	19d7      	adds	r7, r2, r7
  2b1da8:	4ad0      	ldr	r2, [pc, #832]	(2b20ec <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xee8>)
  2b1daa:	4297      	cmp	r7, r2
  2b1dac:	d100      	bne.n	2b1db0 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xbac>
  2b1dae:	e0be      	b.n	2b1f2e <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xd2a>
  2b1db0:	0b5b      	lsrs	r3, r3, #13
  2b1db2:	469a      	mov	sl, r3
  2b1db4:	1c38      	adds	r0, r7, #0
  2b1db6:	009b      	lsls	r3, r3, #2
  2b1db8:	2103      	movs	r1, #3
  2b1dba:	599e      	ldr	r6, [r3, r6]
  2b1dbc:	f7cd e950 	blx	27f060 <_stack+0x1ff060>
  2b1dc0:	68f3      	ldr	r3, [r6, #12]
  2b1dc2:	0400      	lsls	r0, r0, #16
  2b1dc4:	0bc0      	lsrs	r0, r0, #15
  2b1dc6:	5ac2      	ldrh	r2, [r0, r3]
  2b1dc8:	2303      	movs	r3, #3
  2b1dca:	4013      	ands	r3, r2
  2b1dcc:	2b01      	cmp	r3, #1
  2b1dce:	d100      	bne.n	2b1dd2 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xbce>
  2b1dd0:	e0ad      	b.n	2b1f2e <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xd2a>
  2b1dd2:	2b02      	cmp	r3, #2
  2b1dd4:	d100      	bne.n	2b1dd8 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xbd4>
  2b1dd6:	e0aa      	b.n	2b1f2e <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xd2a>
  2b1dd8:	4bc5      	ldr	r3, [pc, #788]	(2b20f0 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xeec>)
  2b1dda:	980f      	ldr	r0, [sp, #60]
  2b1ddc:	401a      	ands	r2, r3
  2b1dde:	582b      	ldr	r3, [r5, r0]
  2b1de0:	881b      	ldrh	r3, [r3, #0]
  2b1de2:	429a      	cmp	r2, r3
  2b1de4:	d100      	bne.n	2b1de8 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xbe4>
  2b1de6:	e0a2      	b.n	2b1f2e <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xd2a>
  2b1de8:	ad42      	add	r5, sp, #264
  2b1dea:	4652      	mov	r2, sl
  2b1dec:	1c28      	adds	r0, r5, #0
  2b1dee:	4651      	mov	r1, sl
  2b1df0:	8022      	strh	r2, [r4, #0]
  2b1df2:	8067      	strh	r7, [r4, #2]
  2b1df4:	1c3a      	adds	r2, r7, #0
  2b1df6:	f7f1 f8fb 	bl	2a2ff0 <_ZN16PhysicAttributes20GetHeightmapPositionEii>
  2b1dfa:	9b42      	ldr	r3, [sp, #264]
  2b1dfc:	8862      	ldrh	r2, [r4, #2]
  2b1dfe:	8821      	ldrh	r1, [r4, #0]
  2b1e00:	6063      	str	r3, [r4, #4]
  2b1e02:	686b      	ldr	r3, [r5, #4]
  2b1e04:	3201      	adds	r2, #1
  2b1e06:	60a3      	str	r3, [r4, #8]
  2b1e08:	68ab      	ldr	r3, [r5, #8]
  2b1e0a:	ad3f      	add	r5, sp, #252
  2b1e0c:	1c28      	adds	r0, r5, #0
  2b1e0e:	60e3      	str	r3, [r4, #12]
  2b1e10:	f7f1 f8ee 	bl	2a2ff0 <_ZN16PhysicAttributes20GetHeightmapPositionEii>
  2b1e14:	9b3f      	ldr	r3, [sp, #252]
  2b1e16:	8862      	ldrh	r2, [r4, #2]
  2b1e18:	8821      	ldrh	r1, [r4, #0]
  2b1e1a:	6123      	str	r3, [r4, #16]
  2b1e1c:	686b      	ldr	r3, [r5, #4]
  2b1e1e:	3202      	adds	r2, #2
  2b1e20:	6163      	str	r3, [r4, #20]
  2b1e22:	68ab      	ldr	r3, [r5, #8]
  2b1e24:	ad3c      	add	r5, sp, #240
  2b1e26:	1c28      	adds	r0, r5, #0
  2b1e28:	61a3      	str	r3, [r4, #24]
  2b1e2a:	f7f1 f8e1 	bl	2a2ff0 <_ZN16PhysicAttributes20GetHeightmapPositionEii>
  2b1e2e:	686e      	ldr	r6, [r5, #4]
  2b1e30:	6927      	ldr	r7, [r4, #16]
  2b1e32:	68ad      	ldr	r5, [r5, #8]
  2b1e34:	983c      	ldr	r0, [sp, #240]
  2b1e36:	1c39      	adds	r1, r7, #0
  2b1e38:	6226      	str	r6, [r4, #32]
  2b1e3a:	4683      	mov	fp, r0
  2b1e3c:	61e0      	str	r0, [r4, #28]
  2b1e3e:	6265      	str	r5, [r4, #36]
  2b1e40:	6860      	ldr	r0, [r4, #4]
  2b1e42:	f7cc ed30 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1e46:	6961      	ldr	r1, [r4, #20]
  2b1e48:	4682      	mov	sl, r0
  2b1e4a:	68a0      	ldr	r0, [r4, #8]
  2b1e4c:	f7cc ed2a 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1e50:	69a1      	ldr	r1, [r4, #24]
  2b1e52:	4681      	mov	r9, r0
  2b1e54:	68e0      	ldr	r0, [r4, #12]
  2b1e56:	f7cc ed26 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1e5a:	1c39      	adds	r1, r7, #0
  2b1e5c:	4680      	mov	r8, r0
  2b1e5e:	4658      	mov	r0, fp
  2b1e60:	f7cc ed20 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1e64:	6961      	ldr	r1, [r4, #20]
  2b1e66:	4683      	mov	fp, r0
  2b1e68:	1c30      	adds	r0, r6, #0
  2b1e6a:	f7cc ed1c 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1e6e:	69a1      	ldr	r1, [r4, #24]
  2b1e70:	1c07      	adds	r7, r0, #0
  2b1e72:	1c28      	adds	r0, r5, #0
  2b1e74:	f7cc ed16 	blx	27e8a4 <_stack+0x1fe8a4>
  2b1e78:	2280      	movs	r2, #128
  2b1e7a:	0612      	lsls	r2, r2, #24
  2b1e7c:	1c11      	adds	r1, r2, #0
  2b1e7e:	4449      	add	r1, r9
  2b1e80:	1c06      	adds	r6, r0, #0
  2b1e82:	f7cd e984 	blx	27f18c <_stack+0x1ff18c>
  2b1e86:	1c39      	adds	r1, r7, #0
  2b1e88:	9005      	str	r0, [sp, #20]
  2b1e8a:	4640      	mov	r0, r8
  2b1e8c:	f7cd e97e 	blx	27f18c <_stack+0x1ff18c>
  2b1e90:	1c01      	adds	r1, r0, #0
  2b1e92:	9805      	ldr	r0, [sp, #20]
  2b1e94:	f7cd e8a2 	blx	27efdc <_stack+0x1fefdc>
  2b1e98:	2380      	movs	r3, #128
  2b1e9a:	061b      	lsls	r3, r3, #24
  2b1e9c:	1c19      	adds	r1, r3, #0
  2b1e9e:	4441      	add	r1, r8
  2b1ea0:	9039      	str	r0, [sp, #228]
  2b1ea2:	4658      	mov	r0, fp
  2b1ea4:	f7cd e972 	blx	27f18c <_stack+0x1ff18c>
  2b1ea8:	1c31      	adds	r1, r6, #0
  2b1eaa:	4680      	mov	r8, r0
  2b1eac:	4650      	mov	r0, sl
  2b1eae:	f7cd e96e 	blx	27f18c <_stack+0x1ff18c>
  2b1eb2:	1c01      	adds	r1, r0, #0
  2b1eb4:	4640      	mov	r0, r8
  2b1eb6:	f7cd e892 	blx	27efdc <_stack+0x1fefdc>
  2b1eba:	ad39      	add	r5, sp, #228
  2b1ebc:	6068      	str	r0, [r5, #4]
  2b1ebe:	2080      	movs	r0, #128
  2b1ec0:	0600      	lsls	r0, r0, #24
  2b1ec2:	1c01      	adds	r1, r0, #0
  2b1ec4:	4451      	add	r1, sl
  2b1ec6:	1c38      	adds	r0, r7, #0
  2b1ec8:	f7cd e960 	blx	27f18c <_stack+0x1ff18c>
  2b1ecc:	4659      	mov	r1, fp
  2b1ece:	1c06      	adds	r6, r0, #0
  2b1ed0:	4648      	mov	r0, r9
  2b1ed2:	f7cd e95c 	blx	27f18c <_stack+0x1ff18c>
  2b1ed6:	1c01      	adds	r1, r0, #0
  2b1ed8:	1c30      	adds	r0, r6, #0
  2b1eda:	f7cd e880 	blx	27efdc <_stack+0x1fefdc>
  2b1ede:	60a8      	str	r0, [r5, #8]
  2b1ee0:	1c28      	adds	r0, r5, #0
  2b1ee2:	f7dd ffc9 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2b1ee6:	6803      	ldr	r3, [r0, #0]
  2b1ee8:	2201      	movs	r2, #1
  2b1eea:	62a3      	str	r3, [r4, #40]
  2b1eec:	6843      	ldr	r3, [r0, #4]
  2b1eee:	62e3      	str	r3, [r4, #44]
  2b1ef0:	6883      	ldr	r3, [r0, #8]
  2b1ef2:	6323      	str	r3, [r4, #48]
  2b1ef4:	2334      	movs	r3, #52
  2b1ef6:	54e2      	strb	r2, [r4, r3]
  2b1ef8:	9976      	ldr	r1, [sp, #472]
  2b1efa:	9a77      	ldr	r2, [sp, #476]
  2b1efc:	9b78      	ldr	r3, [sp, #480]
  2b1efe:	9100      	str	r1, [sp, #0]
  2b1f00:	9201      	str	r2, [sp, #4]
  2b1f02:	9302      	str	r3, [sp, #8]
  2b1f04:	e0e8      	b.n	2b20d8 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xed4>
  2b1f06:	980a      	ldr	r0, [sp, #40]
  2b1f08:	497a      	ldr	r1, [pc, #488]	(2b20f4 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xef0>)
  2b1f0a:	f7cc ec96 	blx	27e838 <_stack+0x1fe838>
  2b1f0e:	2800      	cmp	r0, #0
  2b1f10:	d001      	beq.n	2b1f16 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xd12>
  2b1f12:	f7ff fa01 	bl	2b1318 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x114>
  2b1f16:	f7ff fab7 	bl	2b1488 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x284>
  2b1f1a:	9805      	ldr	r0, [sp, #20]
  2b1f1c:	4975      	ldr	r1, [pc, #468]	(2b20f4 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xef0>)
  2b1f1e:	f7cc ec8c 	blx	27e838 <_stack+0x1fe838>
  2b1f22:	2800      	cmp	r0, #0
  2b1f24:	d101      	bne.n	2b1f2a <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xd26>
  2b1f26:	f7ff fad1 	bl	2b14cc <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x2c8>
  2b1f2a:	f7ff f9f5 	bl	2b1318 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x114>
  2b1f2e:	4a72      	ldr	r2, [pc, #456]	(2b20f8 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xef4>)
  2b1f30:	9805      	ldr	r0, [sp, #20]
  2b1f32:	990c      	ldr	r1, [sp, #48]
  2b1f34:	58ab      	ldr	r3, [r5, r2]
  2b1f36:	920b      	str	r2, [sp, #44]
  2b1f38:	681b      	ldr	r3, [r3, #0]
  2b1f3a:	581b      	ldr	r3, [r3, r0]
  2b1f3c:	5a5b      	ldrh	r3, [r3, r1]
  2b1f3e:	2b00      	cmp	r3, #0
  2b1f40:	d100      	bne.n	2b1f44 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xd40>
  2b1f42:	e16b      	b.n	2b221c <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x1018>
  2b1f44:	1c23      	adds	r3, r4, #0
  2b1f46:	1d22      	adds	r2, r4, #4
  2b1f48:	3310      	adds	r3, #16
  2b1f4a:	9214      	str	r2, [sp, #80]
  2b1f4c:	930a      	str	r3, [sp, #40]
  2b1f4e:	9a17      	ldr	r2, [sp, #92]
  2b1f50:	4b6a      	ldr	r3, [pc, #424]	(2b20fc <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xef8>)
  2b1f52:	1c20      	adds	r0, r4, #0
  2b1f54:	301c      	adds	r0, #28
  2b1f56:	58ee      	ldr	r6, [r5, r3]
  2b1f58:	4641      	mov	r1, r8
  2b1f5a:	9013      	str	r0, [sp, #76]
  2b1f5c:	58aa      	ldr	r2, [r5, r2]
  2b1f5e:	4b68      	ldr	r3, [pc, #416]	(2b2100 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xefc>)
  2b1f60:	4868      	ldr	r0, [pc, #416]	(2b2104 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xf00>)
  2b1f62:	0089      	lsls	r1, r1, #2
  2b1f64:	9108      	str	r1, [sp, #32]
  2b1f66:	2100      	movs	r1, #0
  2b1f68:	9507      	str	r5, [sp, #28]
  2b1f6a:	468b      	mov	fp, r1
  2b1f6c:	9317      	str	r3, [sp, #92]
  2b1f6e:	9012      	str	r0, [sp, #72]
  2b1f70:	1c15      	adds	r5, r2, #0
  2b1f72:	9805      	ldr	r0, [sp, #20]
  2b1f74:	6832      	ldr	r2, [r6, #0]
  2b1f76:	4659      	mov	r1, fp
  2b1f78:	004b      	lsls	r3, r1, #1
  2b1f7a:	5812      	ldr	r2, [r2, r0]
  2b1f7c:	9908      	ldr	r1, [sp, #32]
  2b1f7e:	5852      	ldr	r2, [r2, r1]
  2b1f80:	5ad2      	ldrh	r2, [r2, r3]
  2b1f82:	0b52      	lsrs	r2, r2, #13
  2b1f84:	8022      	strh	r2, [r4, #0]
  2b1f86:	6831      	ldr	r1, [r6, #0]
  2b1f88:	0092      	lsls	r2, r2, #2
  2b1f8a:	4691      	mov	r9, r2
  2b1f8c:	5809      	ldr	r1, [r1, r0]
  2b1f8e:	9808      	ldr	r0, [sp, #32]
  2b1f90:	5809      	ldr	r1, [r1, r0]
  2b1f92:	5acf      	ldrh	r7, [r1, r3]
  2b1f94:	4954      	ldr	r1, [pc, #336]	(2b20e8 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xee4>)
  2b1f96:	400f      	ands	r7, r1
  2b1f98:	007b      	lsls	r3, r7, #1
  2b1f9a:	19df      	adds	r7, r3, r7
  2b1f9c:	8067      	strh	r7, [r4, #2]
  2b1f9e:	682b      	ldr	r3, [r5, #0]
  2b1fa0:	2103      	movs	r1, #3
  2b1fa2:	1c38      	adds	r0, r7, #0
  2b1fa4:	58d3      	ldr	r3, [r2, r3]
  2b1fa6:	4698      	mov	r8, r3
  2b1fa8:	f7cd e85a 	blx	27f060 <_stack+0x1ff060>
  2b1fac:	4641      	mov	r1, r8
  2b1fae:	68cb      	ldr	r3, [r1, #12]
  2b1fb0:	0400      	lsls	r0, r0, #16
  2b1fb2:	0bc0      	lsrs	r0, r0, #15
  2b1fb4:	5ac3      	ldrh	r3, [r0, r3]
  2b1fb6:	2203      	movs	r2, #3
  2b1fb8:	401a      	ands	r2, r3
  2b1fba:	3a01      	subs	r2, #1
  2b1fbc:	2a01      	cmp	r2, #1
  2b1fbe:	d800      	bhi.n	2b1fc2 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xdbe>
  2b1fc0:	e11f      	b.n	2b2202 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xffe>
  2b1fc2:	4a4b      	ldr	r2, [pc, #300]	(2b20f0 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xeec>)
  2b1fc4:	9807      	ldr	r0, [sp, #28]
  2b1fc6:	990f      	ldr	r1, [sp, #60]
  2b1fc8:	4013      	ands	r3, r2
  2b1fca:	5842      	ldr	r2, [r0, r1]
  2b1fcc:	8812      	ldrh	r2, [r2, #0]
  2b1fce:	4293      	cmp	r3, r2
  2b1fd0:	d100      	bne.n	2b1fd4 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xdd0>
  2b1fd2:	e116      	b.n	2b2202 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xffe>
  2b1fd4:	9b12      	ldr	r3, [sp, #72]
  2b1fd6:	9a17      	ldr	r2, [sp, #92]
  2b1fd8:	58c3      	ldr	r3, [r0, r3]
  2b1fda:	5882      	ldr	r2, [r0, r2]
  2b1fdc:	4648      	mov	r0, r9
  2b1fde:	4698      	mov	r8, r3
  2b1fe0:	681b      	ldr	r3, [r3, #0]
  2b1fe2:	4692      	mov	sl, r2
  2b1fe4:	007a      	lsls	r2, r7, #1
  2b1fe6:	581b      	ldr	r3, [r3, r0]
  2b1fe8:	4651      	mov	r1, sl
  2b1fea:	5ad3      	ldrh	r3, [r2, r3]
  2b1fec:	005a      	lsls	r2, r3, #1
  2b1fee:	18d3      	adds	r3, r2, r3
  2b1ff0:	680a      	ldr	r2, [r1, #0]
  2b1ff2:	005b      	lsls	r3, r3, #1
  2b1ff4:	18d2      	adds	r2, r2, r3
  2b1ff6:	9206      	str	r2, [sp, #24]
  2b1ff8:	2300      	movs	r3, #0
  2b1ffa:	5ed0      	ldrsh	r0, [r2, r3]
  2b1ffc:	0080      	lsls	r0, r0, #2
  2b1ffe:	f7cc eec8 	blx	27ed90 <_stack+0x1fed90>
  2b2002:	9906      	ldr	r1, [sp, #24]
  2b2004:	9010      	str	r0, [sp, #64]
  2b2006:	2202      	movs	r2, #2
  2b2008:	5e88      	ldrsh	r0, [r1, r2]
  2b200a:	0080      	lsls	r0, r0, #2
  2b200c:	f7cc eec0 	blx	27ed90 <_stack+0x1fed90>
  2b2010:	9b06      	ldr	r3, [sp, #24]
  2b2012:	9011      	str	r0, [sp, #68]
  2b2014:	2104      	movs	r1, #4
  2b2016:	5e58      	ldrsh	r0, [r3, r1]
  2b2018:	f7cc eeba 	blx	27ed90 <_stack+0x1fed90>
  2b201c:	9a10      	ldr	r2, [sp, #64]
  2b201e:	4649      	mov	r1, r9
  2b2020:	6062      	str	r2, [r4, #4]
  2b2022:	9b11      	ldr	r3, [sp, #68]
  2b2024:	60e0      	str	r0, [r4, #12]
  2b2026:	4640      	mov	r0, r8
  2b2028:	60a3      	str	r3, [r4, #8]
  2b202a:	6803      	ldr	r3, [r0, #0]
  2b202c:	1c7a      	adds	r2, r7, #1
  2b202e:	0052      	lsls	r2, r2, #1
  2b2030:	585b      	ldr	r3, [r3, r1]
  2b2032:	4650      	mov	r0, sl
  2b2034:	3702      	adds	r7, #2
  2b2036:	5ad3      	ldrh	r3, [r2, r3]
  2b2038:	007f      	lsls	r7, r7, #1
  2b203a:	005a      	lsls	r2, r3, #1
  2b203c:	18d3      	adds	r3, r2, r3
  2b203e:	6802      	ldr	r2, [r0, #0]
  2b2040:	005b      	lsls	r3, r3, #1
  2b2042:	18d2      	adds	r2, r2, r3
  2b2044:	9206      	str	r2, [sp, #24]
  2b2046:	2100      	movs	r1, #0
  2b2048:	5e50      	ldrsh	r0, [r2, r1]
  2b204a:	0080      	lsls	r0, r0, #2
  2b204c:	f7cc eea0 	blx	27ed90 <_stack+0x1fed90>
  2b2050:	9a06      	ldr	r2, [sp, #24]
  2b2052:	9009      	str	r0, [sp, #36]
  2b2054:	2302      	movs	r3, #2
  2b2056:	5ed0      	ldrsh	r0, [r2, r3]
  2b2058:	0080      	lsls	r0, r0, #2
  2b205a:	f7cc ee9a 	blx	27ed90 <_stack+0x1fed90>
  2b205e:	9906      	ldr	r1, [sp, #24]
  2b2060:	900d      	str	r0, [sp, #52]
  2b2062:	2204      	movs	r2, #4
  2b2064:	5e88      	ldrsh	r0, [r1, r2]
  2b2066:	f7cc ee94 	blx	27ed90 <_stack+0x1fed90>
  2b206a:	9b09      	ldr	r3, [sp, #36]
  2b206c:	4642      	mov	r2, r8
  2b206e:	6123      	str	r3, [r4, #16]
  2b2070:	990d      	ldr	r1, [sp, #52]
  2b2072:	6161      	str	r1, [r4, #20]
  2b2074:	61a0      	str	r0, [r4, #24]
  2b2076:	6813      	ldr	r3, [r2, #0]
  2b2078:	4648      	mov	r0, r9
  2b207a:	4651      	mov	r1, sl
  2b207c:	581b      	ldr	r3, [r3, r0]
  2b207e:	5afb      	ldrh	r3, [r7, r3]
  2b2080:	005f      	lsls	r7, r3, #1
  2b2082:	18ff      	adds	r7, r7, r3
  2b2084:	680b      	ldr	r3, [r1, #0]
  2b2086:	007f      	lsls	r7, r7, #1
  2b2088:	19df      	adds	r7, r3, r7
  2b208a:	2200      	movs	r2, #0
  2b208c:	5eb8      	ldrsh	r0, [r7, r2]
  2b208e:	0080      	lsls	r0, r0, #2
  2b2090:	f7cc ee7e 	blx	27ed90 <_stack+0x1fed90>
  2b2094:	4680      	mov	r8, r0
  2b2096:	2302      	movs	r3, #2
  2b2098:	5ef8      	ldrsh	r0, [r7, r3]
  2b209a:	0080      	lsls	r0, r0, #2
  2b209c:	f7cc ee78 	blx	27ed90 <_stack+0x1fed90>
  2b20a0:	4682      	mov	sl, r0
  2b20a2:	2104      	movs	r1, #4
  2b20a4:	5e78      	ldrsh	r0, [r7, r1]
  2b20a6:	f7cc ee74 	blx	27ed90 <_stack+0x1fed90>
  2b20aa:	4642      	mov	r2, r8
  2b20ac:	4653      	mov	r3, sl
  2b20ae:	61e2      	str	r2, [r4, #28]
  2b20b0:	6223      	str	r3, [r4, #32]
  2b20b2:	6260      	str	r0, [r4, #36]
  2b20b4:	9876      	ldr	r0, [sp, #472]
  2b20b6:	9976      	ldr	r1, [sp, #472]
  2b20b8:	9a14      	ldr	r2, [sp, #80]
  2b20ba:	6800      	ldr	r0, [r0, #0]
  2b20bc:	9b0a      	ldr	r3, [sp, #40]
  2b20be:	684f      	ldr	r7, [r1, #4]
  2b20c0:	4681      	mov	r9, r0
  2b20c2:	980e      	ldr	r0, [sp, #56]
  2b20c4:	f7f1 fae8 	bl	2a3698 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_>
  2b20c8:	2800      	cmp	r0, #0
  2b20ca:	d01d      	beq.n	2b2108 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xf04>
  2b20cc:	9a76      	ldr	r2, [sp, #472]
  2b20ce:	9b77      	ldr	r3, [sp, #476]
  2b20d0:	9878      	ldr	r0, [sp, #480]
  2b20d2:	9200      	str	r2, [sp, #0]
  2b20d4:	9301      	str	r3, [sp, #4]
  2b20d6:	9002      	str	r0, [sp, #8]
  2b20d8:	9822      	ldr	r0, [sp, #136]
  2b20da:	1c21      	adds	r1, r4, #0
  2b20dc:	9a16      	ldr	r2, [sp, #88]
  2b20de:	9b0e      	ldr	r3, [sp, #56]
  2b20e0:	f7ff f890 	bl	2b1204 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_>
  2b20e4:	f7ff f99c 	bl	2b1420 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x21c>
  2b20e8:	00001fff 	.word	0x00001fff
  2b20ec:	00005ffd 	.word	0x00005ffd
  2b20f0:	0000fffc 	.word	0x0000fffc
  2b20f4:	358637bd 	.word	0x358637bd
  2b20f8:	000034dc 	.word	0x000034dc
  2b20fc:	00002fe0 	.word	0x00002fe0
  2b2100:	0000250c 	.word	0x0000250c
  2b2104:	000024c4 	.word	0x000024c4
  2b2108:	980e      	ldr	r0, [sp, #56]
  2b210a:	9976      	ldr	r1, [sp, #472]
  2b210c:	9a0a      	ldr	r2, [sp, #40]
  2b210e:	9b13      	ldr	r3, [sp, #76]
  2b2110:	f7f1 fac2 	bl	2a3698 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_>
  2b2114:	2800      	cmp	r0, #0
  2b2116:	d1d9      	bne.n	2b20cc <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xec8>
  2b2118:	980e      	ldr	r0, [sp, #56]
  2b211a:	9976      	ldr	r1, [sp, #472]
  2b211c:	9a13      	ldr	r2, [sp, #76]
  2b211e:	9b14      	ldr	r3, [sp, #80]
  2b2120:	f7f1 faba 	bl	2a3698 <_ZN16PhysicAttributes17SegmentsIntersectERKN6glitch4core8vector3dIfEES5_S5_S5_>
  2b2124:	2800      	cmp	r0, #0
  2b2126:	d1d1      	bne.n	2b20cc <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xec8>
  2b2128:	9911      	ldr	r1, [sp, #68]
  2b212a:	1c38      	adds	r0, r7, #0
  2b212c:	f7cc ebba 	blx	27e8a4 <_stack+0x1fe8a4>
  2b2130:	9910      	ldr	r1, [sp, #64]
  2b2132:	9006      	str	r0, [sp, #24]
  2b2134:	9809      	ldr	r0, [sp, #36]
  2b2136:	f7cc ebb6 	blx	27e8a4 <_stack+0x1fe8a4>
  2b213a:	1c01      	adds	r1, r0, #0
  2b213c:	9806      	ldr	r0, [sp, #24]
  2b213e:	f7cd e826 	blx	27f18c <_stack+0x1ff18c>
  2b2142:	9910      	ldr	r1, [sp, #64]
  2b2144:	9006      	str	r0, [sp, #24]
  2b2146:	4648      	mov	r0, r9
  2b2148:	f7cc ebac 	blx	27e8a4 <_stack+0x1fe8a4>
  2b214c:	9911      	ldr	r1, [sp, #68]
  2b214e:	9015      	str	r0, [sp, #84]
  2b2150:	980d      	ldr	r0, [sp, #52]
  2b2152:	f7cc eba8 	blx	27e8a4 <_stack+0x1fe8a4>
  2b2156:	1c01      	adds	r1, r0, #0
  2b2158:	9815      	ldr	r0, [sp, #84]
  2b215a:	f7cd e818 	blx	27f18c <_stack+0x1ff18c>
  2b215e:	1c01      	adds	r1, r0, #0
  2b2160:	9806      	ldr	r0, [sp, #24]
  2b2162:	f7cc eba0 	blx	27e8a4 <_stack+0x1fe8a4>
  2b2166:	2100      	movs	r1, #0
  2b2168:	f7cc ec08 	blx	27e97c <_stack+0x1fe97c>
  2b216c:	2800      	cmp	r0, #0
  2b216e:	d048      	beq.n	2b2202 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xffe>
  2b2170:	990d      	ldr	r1, [sp, #52]
  2b2172:	1c38      	adds	r0, r7, #0
  2b2174:	f7cc eb96 	blx	27e8a4 <_stack+0x1fe8a4>
  2b2178:	9909      	ldr	r1, [sp, #36]
  2b217a:	9006      	str	r0, [sp, #24]
  2b217c:	4640      	mov	r0, r8
  2b217e:	f7cc eb92 	blx	27e8a4 <_stack+0x1fe8a4>
  2b2182:	1c01      	adds	r1, r0, #0
  2b2184:	9806      	ldr	r0, [sp, #24]
  2b2186:	f7cd e802 	blx	27f18c <_stack+0x1ff18c>
  2b218a:	9909      	ldr	r1, [sp, #36]
  2b218c:	9006      	str	r0, [sp, #24]
  2b218e:	4648      	mov	r0, r9
  2b2190:	f7cc eb88 	blx	27e8a4 <_stack+0x1fe8a4>
  2b2194:	990d      	ldr	r1, [sp, #52]
  2b2196:	9009      	str	r0, [sp, #36]
  2b2198:	4650      	mov	r0, sl
  2b219a:	f7cc eb84 	blx	27e8a4 <_stack+0x1fe8a4>
  2b219e:	1c01      	adds	r1, r0, #0
  2b21a0:	9809      	ldr	r0, [sp, #36]
  2b21a2:	f7cc eff4 	blx	27f18c <_stack+0x1ff18c>
  2b21a6:	1c01      	adds	r1, r0, #0
  2b21a8:	9806      	ldr	r0, [sp, #24]
  2b21aa:	f7cc eb7c 	blx	27e8a4 <_stack+0x1fe8a4>
  2b21ae:	2100      	movs	r1, #0
  2b21b0:	f7cc ebe4 	blx	27e97c <_stack+0x1fe97c>
  2b21b4:	2800      	cmp	r0, #0
  2b21b6:	d024      	beq.n	2b2202 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xffe>
  2b21b8:	1c38      	adds	r0, r7, #0
  2b21ba:	4651      	mov	r1, sl
  2b21bc:	f7cc eb72 	blx	27e8a4 <_stack+0x1fe8a4>
  2b21c0:	4641      	mov	r1, r8
  2b21c2:	1c07      	adds	r7, r0, #0
  2b21c4:	9810      	ldr	r0, [sp, #64]
  2b21c6:	f7cc eb6e 	blx	27e8a4 <_stack+0x1fe8a4>
  2b21ca:	1c01      	adds	r1, r0, #0
  2b21cc:	1c38      	adds	r0, r7, #0
  2b21ce:	f7cc efde 	blx	27f18c <_stack+0x1ff18c>
  2b21d2:	4641      	mov	r1, r8
  2b21d4:	9006      	str	r0, [sp, #24]
  2b21d6:	4648      	mov	r0, r9
  2b21d8:	f7cc eb64 	blx	27e8a4 <_stack+0x1fe8a4>
  2b21dc:	4651      	mov	r1, sl
  2b21de:	1c07      	adds	r7, r0, #0
  2b21e0:	9811      	ldr	r0, [sp, #68]
  2b21e2:	f7cc eb60 	blx	27e8a4 <_stack+0x1fe8a4>
  2b21e6:	1c01      	adds	r1, r0, #0
  2b21e8:	1c38      	adds	r0, r7, #0
  2b21ea:	f7cc efd0 	blx	27f18c <_stack+0x1ff18c>
  2b21ee:	1c01      	adds	r1, r0, #0
  2b21f0:	9806      	ldr	r0, [sp, #24]
  2b21f2:	f7cc eb58 	blx	27e8a4 <_stack+0x1fe8a4>
  2b21f6:	2100      	movs	r1, #0
  2b21f8:	f7cc ebc0 	blx	27e97c <_stack+0x1fe97c>
  2b21fc:	2800      	cmp	r0, #0
  2b21fe:	d000      	beq.n	2b2202 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xffe>
  2b2200:	e67a      	b.n	2b1ef8 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xcf4>
  2b2202:	9907      	ldr	r1, [sp, #28]
  2b2204:	9a0b      	ldr	r2, [sp, #44]
  2b2206:	2001      	movs	r0, #1
  2b2208:	4483      	add	fp, r0
  2b220a:	588b      	ldr	r3, [r1, r2]
  2b220c:	9805      	ldr	r0, [sp, #20]
  2b220e:	990c      	ldr	r1, [sp, #48]
  2b2210:	681b      	ldr	r3, [r3, #0]
  2b2212:	581b      	ldr	r3, [r3, r0]
  2b2214:	5a5b      	ldrh	r3, [r3, r1]
  2b2216:	455b      	cmp	r3, fp
  2b2218:	dd00      	ble.n	2b221c <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x1018>
  2b221a:	e6aa      	b.n	2b1f72 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xd6e>
  2b221c:	2000      	movs	r0, #0
  2b221e:	f7ff f8ff 	bl	2b1420 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x21c>
  2b2222:	ad63      	add	r5, sp, #396
  2b2224:	4652      	mov	r2, sl
  2b2226:	1c28      	adds	r0, r5, #0
  2b2228:	4651      	mov	r1, sl
  2b222a:	8022      	strh	r2, [r4, #0]
  2b222c:	8067      	strh	r7, [r4, #2]
  2b222e:	1c3a      	adds	r2, r7, #0
  2b2230:	f7f0 fede 	bl	2a2ff0 <_ZN16PhysicAttributes20GetHeightmapPositionEii>
  2b2234:	9b63      	ldr	r3, [sp, #396]
  2b2236:	8862      	ldrh	r2, [r4, #2]
  2b2238:	8821      	ldrh	r1, [r4, #0]
  2b223a:	6063      	str	r3, [r4, #4]
  2b223c:	686b      	ldr	r3, [r5, #4]
  2b223e:	3201      	adds	r2, #1
  2b2240:	60a3      	str	r3, [r4, #8]
  2b2242:	68ab      	ldr	r3, [r5, #8]
  2b2244:	ad60      	add	r5, sp, #384
  2b2246:	1c28      	adds	r0, r5, #0
  2b2248:	60e3      	str	r3, [r4, #12]
  2b224a:	f7f0 fed1 	bl	2a2ff0 <_ZN16PhysicAttributes20GetHeightmapPositionEii>
  2b224e:	9b60      	ldr	r3, [sp, #384]
  2b2250:	8862      	ldrh	r2, [r4, #2]
  2b2252:	8821      	ldrh	r1, [r4, #0]
  2b2254:	6123      	str	r3, [r4, #16]
  2b2256:	686b      	ldr	r3, [r5, #4]
  2b2258:	3202      	adds	r2, #2
  2b225a:	6163      	str	r3, [r4, #20]
  2b225c:	68ab      	ldr	r3, [r5, #8]
  2b225e:	ad5d      	add	r5, sp, #372
  2b2260:	1c28      	adds	r0, r5, #0
  2b2262:	61a3      	str	r3, [r4, #24]
  2b2264:	f7f0 fec4 	bl	2a2ff0 <_ZN16PhysicAttributes20GetHeightmapPositionEii>
  2b2268:	686e      	ldr	r6, [r5, #4]
  2b226a:	985d      	ldr	r0, [sp, #372]
  2b226c:	68ad      	ldr	r5, [r5, #8]
  2b226e:	6921      	ldr	r1, [r4, #16]
  2b2270:	4681      	mov	r9, r0
  2b2272:	61e0      	str	r0, [r4, #28]
  2b2274:	6226      	str	r6, [r4, #32]
  2b2276:	6860      	ldr	r0, [r4, #4]
  2b2278:	6265      	str	r5, [r4, #36]
  2b227a:	468a      	mov	sl, r1
  2b227c:	f7cc eb12 	blx	27e8a4 <_stack+0x1fe8a4>
  2b2280:	6961      	ldr	r1, [r4, #20]
  2b2282:	4680      	mov	r8, r0
  2b2284:	68a0      	ldr	r0, [r4, #8]
  2b2286:	f7cc eb0e 	blx	27e8a4 <_stack+0x1fe8a4>
  2b228a:	69a1      	ldr	r1, [r4, #24]
  2b228c:	4683      	mov	fp, r0
  2b228e:	68e0      	ldr	r0, [r4, #12]
  2b2290:	f7cc eb08 	blx	27e8a4 <_stack+0x1fe8a4>
  2b2294:	4651      	mov	r1, sl
  2b2296:	1c07      	adds	r7, r0, #0
  2b2298:	4648      	mov	r0, r9
  2b229a:	f7cc eb04 	blx	27e8a4 <_stack+0x1fe8a4>
  2b229e:	6961      	ldr	r1, [r4, #20]
  2b22a0:	4681      	mov	r9, r0
  2b22a2:	1c30      	adds	r0, r6, #0
  2b22a4:	f7cc eafe 	blx	27e8a4 <_stack+0x1fe8a4>
  2b22a8:	69a1      	ldr	r1, [r4, #24]
  2b22aa:	4682      	mov	sl, r0
  2b22ac:	1c28      	adds	r0, r5, #0
  2b22ae:	f7cc eafa 	blx	27e8a4 <_stack+0x1fe8a4>
  2b22b2:	2280      	movs	r2, #128
  2b22b4:	0612      	lsls	r2, r2, #24
  2b22b6:	1c11      	adds	r1, r2, #0
  2b22b8:	4459      	add	r1, fp
  2b22ba:	1c06      	adds	r6, r0, #0
  2b22bc:	f7cc ef66 	blx	27f18c <_stack+0x1ff18c>
  2b22c0:	4651      	mov	r1, sl
  2b22c2:	9005      	str	r0, [sp, #20]
  2b22c4:	1c38      	adds	r0, r7, #0
  2b22c6:	f7cc ef62 	blx	27f18c <_stack+0x1ff18c>
  2b22ca:	1c01      	adds	r1, r0, #0
  2b22cc:	9805      	ldr	r0, [sp, #20]
  2b22ce:	f7cc ee86 	blx	27efdc <_stack+0x1fefdc>
  2b22d2:	ad5a      	add	r5, sp, #360
  2b22d4:	905a      	str	r0, [sp, #360]
  2b22d6:	2380      	movs	r3, #128
  2b22d8:	061b      	lsls	r3, r3, #24
  2b22da:	18f9      	adds	r1, r7, r3
  2b22dc:	4648      	mov	r0, r9
  2b22de:	f7cc ef56 	blx	27f18c <_stack+0x1ff18c>
  2b22e2:	1c31      	adds	r1, r6, #0
  2b22e4:	1c07      	adds	r7, r0, #0
  2b22e6:	4640      	mov	r0, r8
  2b22e8:	f7cc ef50 	blx	27f18c <_stack+0x1ff18c>
  2b22ec:	1c01      	adds	r1, r0, #0
  2b22ee:	1c38      	adds	r0, r7, #0
  2b22f0:	f7cc ee74 	blx	27efdc <_stack+0x1fefdc>
  2b22f4:	6068      	str	r0, [r5, #4]
  2b22f6:	2080      	movs	r0, #128
  2b22f8:	0600      	lsls	r0, r0, #24
  2b22fa:	1c01      	adds	r1, r0, #0
  2b22fc:	4441      	add	r1, r8
  2b22fe:	4650      	mov	r0, sl
  2b2300:	f7cc ef44 	blx	27f18c <_stack+0x1ff18c>
  2b2304:	4649      	mov	r1, r9
  2b2306:	1c06      	adds	r6, r0, #0
  2b2308:	4658      	mov	r0, fp
  2b230a:	e5e2      	b.n	2b1ed2 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0xcce>
  2b230c:	ad4e      	add	r5, sp, #312
  2b230e:	4652      	mov	r2, sl
  2b2310:	1c28      	adds	r0, r5, #0
  2b2312:	4651      	mov	r1, sl
  2b2314:	8022      	strh	r2, [r4, #0]
  2b2316:	8067      	strh	r7, [r4, #2]
  2b2318:	1c3a      	adds	r2, r7, #0
  2b231a:	f7f0 fe69 	bl	2a2ff0 <_ZN16PhysicAttributes20GetHeightmapPositionEii>
  2b231e:	9b4e      	ldr	r3, [sp, #312]
  2b2320:	8862      	ldrh	r2, [r4, #2]
  2b2322:	8821      	ldrh	r1, [r4, #0]
  2b2324:	6063      	str	r3, [r4, #4]
  2b2326:	686b      	ldr	r3, [r5, #4]
  2b2328:	3201      	adds	r2, #1
  2b232a:	60a3      	str	r3, [r4, #8]
  2b232c:	68ab      	ldr	r3, [r5, #8]
  2b232e:	ad4b      	add	r5, sp, #300
  2b2330:	1c28      	adds	r0, r5, #0
  2b2332:	60e3      	str	r3, [r4, #12]
  2b2334:	f7f0 fe5c 	bl	2a2ff0 <_ZN16PhysicAttributes20GetHeightmapPositionEii>
  2b2338:	9b4b      	ldr	r3, [sp, #300]
  2b233a:	8862      	ldrh	r2, [r4, #2]
  2b233c:	8821      	ldrh	r1, [r4, #0]
  2b233e:	6123      	str	r3, [r4, #16]
  2b2340:	686b      	ldr	r3, [r5, #4]
  2b2342:	3202      	adds	r2, #2
  2b2344:	6163      	str	r3, [r4, #20]
  2b2346:	68ab      	ldr	r3, [r5, #8]
  2b2348:	ad48      	add	r5, sp, #288
  2b234a:	1c28      	adds	r0, r5, #0
  2b234c:	61a3      	str	r3, [r4, #24]
  2b234e:	f7f0 fe4f 	bl	2a2ff0 <_ZN16PhysicAttributes20GetHeightmapPositionEii>
  2b2352:	686e      	ldr	r6, [r5, #4]
  2b2354:	9848      	ldr	r0, [sp, #288]
  2b2356:	68ad      	ldr	r5, [r5, #8]
  2b2358:	6921      	ldr	r1, [r4, #16]
  2b235a:	4681      	mov	r9, r0
  2b235c:	61e0      	str	r0, [r4, #28]
  2b235e:	6226      	str	r6, [r4, #32]
  2b2360:	6860      	ldr	r0, [r4, #4]
  2b2362:	6265      	str	r5, [r4, #36]
  2b2364:	468a      	mov	sl, r1
  2b2366:	f7cc ea9e 	blx	27e8a4 <_stack+0x1fe8a4>
  2b236a:	6961      	ldr	r1, [r4, #20]
  2b236c:	4680      	mov	r8, r0
  2b236e:	68a0      	ldr	r0, [r4, #8]
  2b2370:	f7cc ea98 	blx	27e8a4 <_stack+0x1fe8a4>
  2b2374:	69a1      	ldr	r1, [r4, #24]
  2b2376:	4683      	mov	fp, r0
  2b2378:	68e0      	ldr	r0, [r4, #12]
  2b237a:	f7cc ea94 	blx	27e8a4 <_stack+0x1fe8a4>
  2b237e:	4651      	mov	r1, sl
  2b2380:	1c07      	adds	r7, r0, #0
  2b2382:	4648      	mov	r0, r9
  2b2384:	f7cc ea8e 	blx	27e8a4 <_stack+0x1fe8a4>
  2b2388:	6961      	ldr	r1, [r4, #20]
  2b238a:	4681      	mov	r9, r0
  2b238c:	1c30      	adds	r0, r6, #0
  2b238e:	f7cc ea8a 	blx	27e8a4 <_stack+0x1fe8a4>
  2b2392:	69a1      	ldr	r1, [r4, #24]
  2b2394:	4682      	mov	sl, r0
  2b2396:	1c28      	adds	r0, r5, #0
  2b2398:	f7cc ea84 	blx	27e8a4 <_stack+0x1fe8a4>
  2b239c:	2280      	movs	r2, #128
  2b239e:	0612      	lsls	r2, r2, #24
  2b23a0:	1c11      	adds	r1, r2, #0
  2b23a2:	4459      	add	r1, fp
  2b23a4:	1c06      	adds	r6, r0, #0
  2b23a6:	f7cc eef2 	blx	27f18c <_stack+0x1ff18c>
  2b23aa:	4651      	mov	r1, sl
  2b23ac:	9005      	str	r0, [sp, #20]
  2b23ae:	1c38      	adds	r0, r7, #0
  2b23b0:	f7cc eeec 	blx	27f18c <_stack+0x1ff18c>
  2b23b4:	1c01      	adds	r1, r0, #0
  2b23b6:	9805      	ldr	r0, [sp, #20]
  2b23b8:	f7cc ee10 	blx	27efdc <_stack+0x1fefdc>
  2b23bc:	ad45      	add	r5, sp, #276
  2b23be:	9045      	str	r0, [sp, #276]
  2b23c0:	e789      	b.n	2b22d6 <_ZN16PhysicAttributes29IntersectSegmentWithHeightMapER10PhysicInfoRKN6glitch4core7plane3dIfEERKNS3_8vector3dIfEESB_PS9_SC_+0x10d2>
