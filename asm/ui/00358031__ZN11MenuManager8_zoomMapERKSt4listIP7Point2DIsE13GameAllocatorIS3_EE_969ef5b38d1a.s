/* _ZN11MenuManager8_zoomMapERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE
 * MenuManager::_zoomMap(std::list<Point2D<short>*, GameAllocator<Point2D<short>*> > const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57847
 * Address: 0x00358031  Size: 0x3a0
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager_Map.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57847
 * Status: analysis listing
 */

00358030 <_ZN11MenuManager8_zoomMapERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE>:
  358030:	b5f0      	push	{r4, r5, r6, r7, lr}
  358032:	465f      	mov	r7, fp
  358034:	4656      	mov	r6, sl
  358036:	464d      	mov	r5, r9
  358038:	4644      	mov	r4, r8
  35803a:	b4f0      	push	{r4, r5, r6, r7}
  35803c:	b08d      	sub	sp, #52
  35803e:	1c04      	adds	r4, r0, #0
  358040:	1c0d      	adds	r5, r1, #0
  358042:	f72a f9e1 	bl	282408 <_ZN11Application11GetInstanceEv>
  358046:	2300      	movs	r3, #0
  358048:	a90b      	add	r1, sp, #44
  35804a:	aa0a      	add	r2, sp, #40
  35804c:	930b      	str	r3, [sp, #44]
  35804e:	930a      	str	r3, [sp, #40]
  358050:	f72b fb4a 	bl	2836e8 <_ZNK11Application21GetScreenScaleFactorsERfS0_>
  358054:	68a3      	ldr	r3, [r4, #8]
  358056:	6862      	ldr	r2, [r4, #4]
  358058:	9302      	str	r3, [sp, #8]
  35805a:	682b      	ldr	r3, [r5, #0]
  35805c:	4690      	mov	r8, r2
  35805e:	689e      	ldr	r6, [r3, #8]
  358060:	686b      	ldr	r3, [r5, #4]
  358062:	2204      	movs	r2, #4
  358064:	5eb0      	ldrsh	r0, [r6, r2]
  358066:	689d      	ldr	r5, [r3, #8]
  358068:	2204      	movs	r2, #4
  35806a:	5eab      	ldrsh	r3, [r5, r2]
  35806c:	1ac0      	subs	r0, r0, r3
  35806e:	f726 ee90 	blx	27ed90 <_stack+0x1fed90>
  358072:	1c07      	adds	r7, r0, #0
  358074:	2306      	movs	r3, #6
  358076:	5ef0      	ldrsh	r0, [r6, r3]
  358078:	2206      	movs	r2, #6
  35807a:	5eab      	ldrsh	r3, [r5, r2]
  35807c:	1ac0      	subs	r0, r0, r3
  35807e:	f726 ee88 	blx	27ed90 <_stack+0x1fed90>
  358082:	990a      	ldr	r1, [sp, #40]
  358084:	f727 e816 	blx	27f0b4 <_stack+0x1ff0b4>
  358088:	990b      	ldr	r1, [sp, #44]
  35808a:	1c05      	adds	r5, r0, #0
  35808c:	1c38      	adds	r0, r7, #0
  35808e:	f727 e812 	blx	27f0b4 <_stack+0x1ff0b4>
  358092:	1c01      	adds	r1, r0, #0
  358094:	f727 e87a 	blx	27f18c <_stack+0x1ff18c>
  358098:	1c29      	adds	r1, r5, #0
  35809a:	1c06      	adds	r6, r0, #0
  35809c:	1c28      	adds	r0, r5, #0
  35809e:	f727 e876 	blx	27f18c <_stack+0x1ff18c>
  3580a2:	1c01      	adds	r1, r0, #0
  3580a4:	1c30      	adds	r0, r6, #0
  3580a6:	f726 ef9a 	blx	27efdc <_stack+0x1fefdc>
  3580aa:	f726 eb06 	blx	27e6b8 <_stack+0x1fe6b8>
  3580ae:	f726 ec72 	blx	27e994 <_stack+0x1fe994>
  3580b2:	6ba3      	ldr	r3, [r4, #56]
  3580b4:	1c06      	adds	r6, r0, #0
  3580b6:	6a25      	ldr	r5, [r4, #32]
  3580b8:	1ac0      	subs	r0, r0, r3
  3580ba:	17c2      	asrs	r2, r0, #31
  3580bc:	1880      	adds	r0, r0, r2
  3580be:	4050      	eors	r0, r2
  3580c0:	429e      	cmp	r6, r3
  3580c2:	da21      	bge.n	358108 <_ZN11MenuManager8_zoomMapERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0xd8>
  3580c4:	f726 ee64 	blx	27ed90 <_stack+0x1fed90>
  3580c8:	6c21      	ldr	r1, [r4, #64]
  3580ca:	f727 e860 	blx	27f18c <_stack+0x1ff18c>
  3580ce:	1c01      	adds	r1, r0, #0
  3580d0:	1c28      	adds	r0, r5, #0
  3580d2:	f726 ef84 	blx	27efdc <_stack+0x1fefdc>
  3580d6:	6a67      	ldr	r7, [r4, #36]
  3580d8:	6220      	str	r0, [r4, #32]
  3580da:	1c39      	adds	r1, r7, #0
  3580dc:	f726 ec4e 	blx	27e97c <_stack+0x1fe97c>
  3580e0:	2800      	cmp	r0, #0
  3580e2:	d123      	bne.n	35812c <_ZN11MenuManager8_zoomMapERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0xfc>
  3580e4:	63a6      	str	r6, [r4, #56]
  3580e6:	6a20      	ldr	r0, [r4, #32]
  3580e8:	1c29      	adds	r1, r5, #0
  3580ea:	f726 ea4a 	blx	27e580 <_stack+0x1fe580>
  3580ee:	2800      	cmp	r0, #0
  3580f0:	d024      	beq.n	35813c <_ZN11MenuManager8_zoomMapERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x10c>
  3580f2:	f762 ff9d 	bl	2bb030 <_ZN3Map11getInstanceEv>
  3580f6:	6a23      	ldr	r3, [r4, #32]
  3580f8:	b00d      	add	sp, #52
  3580fa:	6083      	str	r3, [r0, #8]
  3580fc:	bc3c      	pop	{r2, r3, r4, r5}
  3580fe:	4690      	mov	r8, r2
  358100:	4699      	mov	r9, r3
  358102:	46a2      	mov	sl, r4
  358104:	46ab      	mov	fp, r5
  358106:	bdf0      	pop	{r4, r5, r6, r7, pc}
  358108:	429e      	cmp	r6, r3
  35810a:	ddeb      	ble.n	3580e4 <_ZN11MenuManager8_zoomMapERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0xb4>
  35810c:	f726 ee40 	blx	27ed90 <_stack+0x1fed90>
  358110:	6c21      	ldr	r1, [r4, #64]
  358112:	f727 e83c 	blx	27f18c <_stack+0x1ff18c>
  358116:	1c01      	adds	r1, r0, #0
  358118:	1c28      	adds	r0, r5, #0
  35811a:	f726 ebc4 	blx	27e8a4 <_stack+0x1fe8a4>
  35811e:	6aa7      	ldr	r7, [r4, #40]
  358120:	6220      	str	r0, [r4, #32]
  358122:	1c39      	adds	r1, r7, #0
  358124:	f726 ee52 	blx	27edcc <_stack+0x1fedcc>
  358128:	2800      	cmp	r0, #0
  35812a:	d0db      	beq.n	3580e4 <_ZN11MenuManager8_zoomMapERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0xb4>
  35812c:	6227      	str	r7, [r4, #32]
  35812e:	63a6      	str	r6, [r4, #56]
  358130:	6a20      	ldr	r0, [r4, #32]
  358132:	1c29      	adds	r1, r5, #0
  358134:	f726 ea24 	blx	27e580 <_stack+0x1fe580>
  358138:	2800      	cmp	r0, #0
  35813a:	d1da      	bne.n	3580f2 <_ZN11MenuManager8_zoomMapERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0xc2>
  35813c:	2103      	movs	r1, #3
  35813e:	4640      	mov	r0, r8
  358140:	f726 eb5c 	blx	27e7fc <_stack+0x1fe7fc>
  358144:	9005      	str	r0, [sp, #20]
  358146:	f762 ff73 	bl	2bb030 <_ZN3Map11getInstanceEv>
  35814a:	21fe      	movs	r1, #254
  35814c:	6806      	ldr	r6, [r0, #0]
  35814e:	0589      	lsls	r1, r1, #22
  358150:	980b      	ldr	r0, [sp, #44]
  358152:	f726 eba8 	blx	27e8a4 <_stack+0x1fe8a4>
  358156:	499c      	ldr	r1, [pc, #624]	(3583c8 <_ZN11MenuManager8_zoomMapERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x398>)
  358158:	f727 e818 	blx	27f18c <_stack+0x1ff18c>
  35815c:	21fe      	movs	r1, #254
  35815e:	4680      	mov	r8, r0
  358160:	0589      	lsls	r1, r1, #22
  358162:	980a      	ldr	r0, [sp, #40]
  358164:	f726 eb9e 	blx	27e8a4 <_stack+0x1fe8a4>
  358168:	4998      	ldr	r1, [pc, #608]	(3583cc <_ZN11MenuManager8_zoomMapERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x39c>)
  35816a:	f727 e810 	blx	27f18c <_stack+0x1ff18c>
  35816e:	4682      	mov	sl, r0
  358170:	6a70      	ldr	r0, [r6, #36]
  358172:	f726 ee0e 	blx	27ed90 <_stack+0x1fed90>
  358176:	1c01      	adds	r1, r0, #0
  358178:	4640      	mov	r0, r8
  35817a:	f726 ef30 	blx	27efdc <_stack+0x1fefdc>
  35817e:	9004      	str	r0, [sp, #16]
  358180:	20fe      	movs	r0, #254
  358182:	1c29      	adds	r1, r5, #0
  358184:	0580      	lsls	r0, r0, #22
  358186:	f726 ef96 	blx	27f0b4 <_stack+0x1ff0b4>
  35818a:	4683      	mov	fp, r0
  35818c:	6ab0      	ldr	r0, [r6, #40]
  35818e:	f726 ee00 	blx	27ed90 <_stack+0x1fed90>
  358192:	1c01      	adds	r1, r0, #0
  358194:	4650      	mov	r0, sl
  358196:	f726 ef22 	blx	27efdc <_stack+0x1fefdc>
  35819a:	1c06      	adds	r6, r0, #0
  35819c:	20fe      	movs	r0, #254
  35819e:	6a21      	ldr	r1, [r4, #32]
  3581a0:	0580      	lsls	r0, r0, #22
  3581a2:	f726 ef88 	blx	27f0b4 <_stack+0x1ff0b4>
  3581a6:	1c05      	adds	r5, r0, #0
  3581a8:	1c29      	adds	r1, r5, #0
  3581aa:	9804      	ldr	r0, [sp, #16]
  3581ac:	f726 efee 	blx	27f18c <_stack+0x1ff18c>
  3581b0:	f726 ebf0 	blx	27e994 <_stack+0x1fe994>
  3581b4:	1c29      	adds	r1, r5, #0
  3581b6:	9009      	str	r0, [sp, #36]
  3581b8:	1c30      	adds	r0, r6, #0
  3581ba:	f726 efe8 	blx	27f18c <_stack+0x1ff18c>
  3581be:	f726 ebea 	blx	27e994 <_stack+0x1fe994>
  3581c2:	9008      	str	r0, [sp, #32]
  3581c4:	9809      	ldr	r0, [sp, #36]
  3581c6:	f726 ede4 	blx	27ed90 <_stack+0x1fed90>
  3581ca:	9007      	str	r0, [sp, #28]
  3581cc:	9808      	ldr	r0, [sp, #32]
  3581ce:	f726 ede0 	blx	27ed90 <_stack+0x1fed90>
  3581d2:	68a5      	ldr	r5, [r4, #8]
  3581d4:	9006      	str	r0, [sp, #24]
  3581d6:	6920      	ldr	r0, [r4, #16]
  3581d8:	0feb      	lsrs	r3, r5, #31
  3581da:	195b      	adds	r3, r3, r5
  3581dc:	105b      	asrs	r3, r3, #1
  3581de:	4699      	mov	r9, r3
  3581e0:	4448      	add	r0, r9
  3581e2:	f726 edd6 	blx	27ed90 <_stack+0x1fed90>
  3581e6:	21bf      	movs	r1, #191
  3581e8:	9001      	str	r0, [sp, #4]
  3581ea:	0609      	lsls	r1, r1, #24
  3581ec:	4650      	mov	r0, sl
  3581ee:	f726 efce 	blx	27f18c <_stack+0x1ff18c>
  3581f2:	1c01      	adds	r1, r0, #0
  3581f4:	9801      	ldr	r0, [sp, #4]
  3581f6:	f726 eef2 	blx	27efdc <_stack+0x1fefdc>
  3581fa:	f726 ebcc 	blx	27e994 <_stack+0x1fe994>
  3581fe:	f726 edc8 	blx	27ed90 <_stack+0x1fed90>
  358202:	6867      	ldr	r7, [r4, #4]
  358204:	1c31      	adds	r1, r6, #0
  358206:	9001      	str	r0, [sp, #4]
  358208:	4658      	mov	r0, fp
  35820a:	f726 efc0 	blx	27f18c <_stack+0x1ff18c>
  35820e:	1c01      	adds	r1, r0, #0
  358210:	9801      	ldr	r0, [sp, #4]
  358212:	f726 ef50 	blx	27f0b4 <_stack+0x1ff0b4>
  358216:	1c01      	adds	r1, r0, #0
  358218:	9806      	ldr	r0, [sp, #24]
  35821a:	f726 efb8 	blx	27f18c <_stack+0x1ff18c>
  35821e:	f726 ebba 	blx	27e994 <_stack+0x1fe994>
  358222:	0ffe      	lsrs	r6, r7, #31
  358224:	9001      	str	r0, [sp, #4]
  358226:	68e0      	ldr	r0, [r4, #12]
  358228:	19f6      	adds	r6, r6, r7
  35822a:	1076      	asrs	r6, r6, #1
  35822c:	1830      	adds	r0, r6, r0
  35822e:	f726 edb0 	blx	27ed90 <_stack+0x1fed90>
  358232:	21bf      	movs	r1, #191
  358234:	9003      	str	r0, [sp, #12]
  358236:	0609      	lsls	r1, r1, #24
  358238:	4640      	mov	r0, r8
  35823a:	f726 efa8 	blx	27f18c <_stack+0x1ff18c>
  35823e:	1c01      	adds	r1, r0, #0
  358240:	9803      	ldr	r0, [sp, #12]
  358242:	f726 eecc 	blx	27efdc <_stack+0x1fefdc>
  358246:	f726 eba6 	blx	27e994 <_stack+0x1fe994>
  35824a:	f726 eda2 	blx	27ed90 <_stack+0x1fed90>
  35824e:	4659      	mov	r1, fp
  358250:	9003      	str	r0, [sp, #12]
  358252:	9804      	ldr	r0, [sp, #16]
  358254:	f726 ef9a 	blx	27f18c <_stack+0x1ff18c>
  358258:	1c01      	adds	r1, r0, #0
  35825a:	9803      	ldr	r0, [sp, #12]
  35825c:	f726 ef2a 	blx	27f0b4 <_stack+0x1ff0b4>
  358260:	1c01      	adds	r1, r0, #0
  358262:	9807      	ldr	r0, [sp, #28]
  358264:	f726 ef92 	blx	27f18c <_stack+0x1ff18c>
  358268:	f726 eb94 	blx	27e994 <_stack+0x1fe994>
  35826c:	1b80      	subs	r0, r0, r6
  35826e:	f726 ed90 	blx	27ed90 <_stack+0x1fed90>
  358272:	21fc      	movs	r1, #252
  358274:	1c06      	adds	r6, r0, #0
  358276:	0589      	lsls	r1, r1, #22
  358278:	4640      	mov	r0, r8
  35827a:	f726 ef88 	blx	27f18c <_stack+0x1ff18c>
  35827e:	1c01      	adds	r1, r0, #0
  358280:	1c30      	adds	r0, r6, #0
  358282:	f726 eeac 	blx	27efdc <_stack+0x1fefdc>
  358286:	f726 eb86 	blx	27e994 <_stack+0x1fe994>
  35828a:	9b01      	ldr	r3, [sp, #4]
  35828c:	464a      	mov	r2, r9
  35828e:	1c06      	adds	r6, r0, #0
  358290:	60e0      	str	r0, [r4, #12]
  358292:	1a98      	subs	r0, r3, r2
  358294:	f726 ed7c 	blx	27ed90 <_stack+0x1fed90>
  358298:	21fc      	movs	r1, #252
  35829a:	4681      	mov	r9, r0
  35829c:	0589      	lsls	r1, r1, #22
  35829e:	4650      	mov	r0, sl
  3582a0:	f726 ef74 	blx	27f18c <_stack+0x1ff18c>
  3582a4:	1c01      	adds	r1, r0, #0
  3582a6:	4648      	mov	r0, r9
  3582a8:	f726 ee98 	blx	27efdc <_stack+0x1fefdc>
  3582ac:	f726 eb72 	blx	27e994 <_stack+0x1fe994>
  3582b0:	9a05      	ldr	r2, [sp, #20]
  3582b2:	19f3      	adds	r3, r6, r7
  3582b4:	4699      	mov	r9, r3
  3582b6:	6163      	str	r3, [r4, #20]
  3582b8:	1943      	adds	r3, r0, r5
  3582ba:	61a3      	str	r3, [r4, #24]
  3582bc:	4253      	negs	r3, r2
  3582be:	4682      	mov	sl, r0
  3582c0:	6120      	str	r0, [r4, #16]
  3582c2:	429e      	cmp	r6, r3
  3582c4:	dd41      	ble.n	35834a <_ZN11MenuManager8_zoomMapERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x31a>
  3582c6:	2103      	movs	r1, #3
  3582c8:	9805      	ldr	r0, [sp, #20]
  3582ca:	f726 ea98 	blx	27e7fc <_stack+0x1fe7fc>
  3582ce:	f726 ed60 	blx	27ed90 <_stack+0x1fed90>
  3582d2:	4683      	mov	fp, r0
  3582d4:	4648      	mov	r0, r9
  3582d6:	f726 ed5c 	blx	27ed90 <_stack+0x1fed90>
  3582da:	4641      	mov	r1, r8
  3582dc:	4681      	mov	r9, r0
  3582de:	9807      	ldr	r0, [sp, #28]
  3582e0:	f726 ee7c 	blx	27efdc <_stack+0x1fefdc>
  3582e4:	4659      	mov	r1, fp
  3582e6:	f726 ee7a 	blx	27efdc <_stack+0x1fefdc>
  3582ea:	1c06      	adds	r6, r0, #0
  3582ec:	1c31      	adds	r1, r6, #0
  3582ee:	4648      	mov	r0, r9
  3582f0:	f726 eb44 	blx	27e97c <_stack+0x1fe97c>
  3582f4:	2800      	cmp	r0, #0
  3582f6:	d012      	beq.n	35831e <_ZN11MenuManager8_zoomMapERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x2ee>
  3582f8:	9b09      	ldr	r3, [sp, #36]
  3582fa:	1bd8      	subs	r0, r3, r7
  3582fc:	f726 ed48 	blx	27ed90 <_stack+0x1fed90>
  358300:	1c01      	adds	r1, r0, #0
  358302:	4640      	mov	r0, r8
  358304:	f726 ee6a 	blx	27efdc <_stack+0x1fefdc>
  358308:	1c01      	adds	r1, r0, #0
  35830a:	4658      	mov	r0, fp
  35830c:	f726 ee66 	blx	27efdc <_stack+0x1fefdc>
  358310:	f726 eb40 	blx	27e994 <_stack+0x1fe994>
  358314:	60e0      	str	r0, [r4, #12]
  358316:	1c30      	adds	r0, r6, #0
  358318:	f726 eb3c 	blx	27e994 <_stack+0x1fe994>
  35831c:	6160      	str	r0, [r4, #20]
  35831e:	9a02      	ldr	r2, [sp, #8]
  358320:	17d6      	asrs	r6, r2, #31
  358322:	0f76      	lsrs	r6, r6, #29
  358324:	18b6      	adds	r6, r6, r2
  358326:	10f6      	asrs	r6, r6, #3
  358328:	4273      	negs	r3, r6
  35832a:	459a      	cmp	sl, r3
  35832c:	dc18      	bgt.n	358360 <_ZN11MenuManager8_zoomMapERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x330>
  35832e:	1bad      	subs	r5, r5, r6
  358330:	6123      	str	r3, [r4, #16]
  358332:	61a5      	str	r5, [r4, #24]
  358334:	f762 fe7c 	bl	2bb030 <_ZN3Map11getInstanceEv>
  358338:	68e3      	ldr	r3, [r4, #12]
  35833a:	61c3      	str	r3, [r0, #28]
  35833c:	6923      	ldr	r3, [r4, #16]
  35833e:	6203      	str	r3, [r0, #32]
  358340:	6963      	ldr	r3, [r4, #20]
  358342:	6243      	str	r3, [r0, #36]
  358344:	69a3      	ldr	r3, [r4, #24]
  358346:	6283      	str	r3, [r0, #40]
  358348:	e6d3      	b.n	3580f2 <_ZN11MenuManager8_zoomMapERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0xc2>
  35834a:	1abf      	subs	r7, r7, r2
  35834c:	9a02      	ldr	r2, [sp, #8]
  35834e:	60e3      	str	r3, [r4, #12]
  358350:	6167      	str	r7, [r4, #20]
  358352:	17d6      	asrs	r6, r2, #31
  358354:	0f76      	lsrs	r6, r6, #29
  358356:	18b6      	adds	r6, r6, r2
  358358:	10f6      	asrs	r6, r6, #3
  35835a:	4273      	negs	r3, r6
  35835c:	459a      	cmp	sl, r3
  35835e:	dde6      	ble.n	35832e <_ZN11MenuManager8_zoomMapERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x2fe>
  358360:	21fe      	movs	r1, #254
  358362:	0589      	lsls	r1, r1, #22
  358364:	980a      	ldr	r0, [sp, #40]
  358366:	f726 ea9e 	blx	27e8a4 <_stack+0x1fe8a4>
  35836a:	4918      	ldr	r1, [pc, #96]	(3583cc <_ZN11MenuManager8_zoomMapERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x39c>)
  35836c:	f726 ef0e 	blx	27f18c <_stack+0x1ff18c>
  358370:	4680      	mov	r8, r0
  358372:	1c30      	adds	r0, r6, #0
  358374:	f726 ed0c 	blx	27ed90 <_stack+0x1fed90>
  358378:	1c06      	adds	r6, r0, #0
  35837a:	69a0      	ldr	r0, [r4, #24]
  35837c:	f726 ed08 	blx	27ed90 <_stack+0x1fed90>
  358380:	4641      	mov	r1, r8
  358382:	4682      	mov	sl, r0
  358384:	9806      	ldr	r0, [sp, #24]
  358386:	f726 ee2a 	blx	27efdc <_stack+0x1fefdc>
  35838a:	1c31      	adds	r1, r6, #0
  35838c:	f726 ee26 	blx	27efdc <_stack+0x1fefdc>
  358390:	1c07      	adds	r7, r0, #0
  358392:	1c39      	adds	r1, r7, #0
  358394:	4650      	mov	r0, sl
  358396:	f726 eaf2 	blx	27e97c <_stack+0x1fe97c>
  35839a:	2800      	cmp	r0, #0
  35839c:	d0ca      	beq.n	358334 <_ZN11MenuManager8_zoomMapERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x304>
  35839e:	9b08      	ldr	r3, [sp, #32]
  3583a0:	1b58      	subs	r0, r3, r5
  3583a2:	f726 ecf6 	blx	27ed90 <_stack+0x1fed90>
  3583a6:	1c01      	adds	r1, r0, #0
  3583a8:	4640      	mov	r0, r8
  3583aa:	f726 ee18 	blx	27efdc <_stack+0x1fefdc>
  3583ae:	1c01      	adds	r1, r0, #0
  3583b0:	1c30      	adds	r0, r6, #0
  3583b2:	f726 ee14 	blx	27efdc <_stack+0x1fefdc>
  3583b6:	f726 eaee 	blx	27e994 <_stack+0x1fe994>
  3583ba:	6120      	str	r0, [r4, #16]
  3583bc:	1c38      	adds	r0, r7, #0
  3583be:	f726 eaea 	blx	27e994 <_stack+0x1fe994>
  3583c2:	61a0      	str	r0, [r4, #24]
  3583c4:	e7b6      	b.n	358334 <_ZN11MenuManager8_zoomMapERKSt4listIP7Point2DIsE13GameAllocatorIS3_EE+0x304>
  3583c6:	46c0      	nop			(mov r8, r8)
  3583c8:	43f00000 	.word	0x43f00000
  3583cc:	43a00000 	.word	0x43a00000
