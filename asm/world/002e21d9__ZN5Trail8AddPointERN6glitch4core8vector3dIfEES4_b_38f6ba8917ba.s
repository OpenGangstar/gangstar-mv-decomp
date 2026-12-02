/* _ZN5Trail8AddPointERN6glitch4core8vector3dIfEES4_b
 * Trail::AddPoint(glitch::core::vector3d<float>&, glitch::core::vector3d<float>&, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60941
 * Address: 0x002e21d9  Size: 0x17a
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Trail
 * Source file candidate: Trail.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60941
 * Status: analysis listing
 */

002e21d8 <_ZN5Trail8AddPointERN6glitch4core8vector3dIfEES4_b>:
  2e21d8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e21da:	465f      	mov	r7, fp
  2e21dc:	4656      	mov	r6, sl
  2e21de:	464d      	mov	r5, r9
  2e21e0:	4644      	mov	r4, r8
  2e21e2:	b4f0      	push	{r4, r5, r6, r7}
  2e21e4:	b087      	sub	sp, #28
  2e21e6:	9303      	str	r3, [sp, #12]
  2e21e8:	1c04      	adds	r4, r0, #0
  2e21ea:	6cc0      	ldr	r0, [r0, #76]
  2e21ec:	1c0d      	adds	r5, r1, #0
  2e21ee:	1c16      	adds	r6, r2, #0
  2e21f0:	9004      	str	r0, [sp, #16]
  2e21f2:	2800      	cmp	r0, #0
  2e21f4:	d003      	beq.n	2e21fe <_ZN5Trail8AddPointERN6glitch4core8vector3dIfEES4_b+0x26>
  2e21f6:	6843      	ldr	r3, [r0, #4]
  2e21f8:	3301      	adds	r3, #1
  2e21fa:	6043      	str	r3, [r0, #4]
  2e21fc:	6ce0      	ldr	r0, [r4, #76]
  2e21fe:	2105      	movs	r1, #5
  2e2200:	f149 f996 	bl	42b530 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSE>
  2e2204:	4681      	mov	r9, r0
  2e2206:	4649      	mov	r1, r9
  2e2208:	a804      	add	r0, sp, #16
  2e220a:	6041      	str	r1, [r0, #4]
  2e220c:	682b      	ldr	r3, [r5, #0]
  2e220e:	4683      	mov	fp, r0
  2e2210:	6323      	str	r3, [r4, #48]
  2e2212:	686b      	ldr	r3, [r5, #4]
  2e2214:	6363      	str	r3, [r4, #52]
  2e2216:	68ab      	ldr	r3, [r5, #8]
  2e2218:	63a3      	str	r3, [r4, #56]
  2e221a:	6923      	ldr	r3, [r4, #16]
  2e221c:	1e5f      	subs	r7, r3, #1
  2e221e:	2f00      	cmp	r7, #0
  2e2220:	dd62      	ble.n	2e22e8 <_ZN5Trail8AddPointERN6glitch4core8vector3dIfEES4_b+0x110>
  2e2222:	00f8      	lsls	r0, r7, #3
  2e2224:	1bc2      	subs	r2, r0, r7
  2e2226:	0092      	lsls	r2, r2, #2
  2e2228:	4692      	mov	sl, r2
  2e222a:	00da      	lsls	r2, r3, #3
  2e222c:	1ad2      	subs	r2, r2, r3
  2e222e:	0092      	lsls	r2, r2, #2
  2e2230:	3a38      	subs	r2, #56
  2e2232:	3b02      	subs	r3, #2
  2e2234:	4690      	mov	r8, r2
  2e2236:	19c0      	adds	r0, r0, r7
  2e2238:	00da      	lsls	r2, r3, #3
  2e223a:	00c0      	lsls	r0, r0, #3
  2e223c:	18d3      	adds	r3, r2, r3
  2e223e:	2224      	movs	r2, #36
  2e2240:	1812      	adds	r2, r2, r0
  2e2242:	00db      	lsls	r3, r3, #3
  2e2244:	9502      	str	r5, [sp, #8]
  2e2246:	1c15      	adds	r5, r2, #0
  2e2248:	1c32      	adds	r2, r6, #0
  2e224a:	444b      	add	r3, r9
  2e224c:	1c3e      	adds	r6, r7, #0
  2e224e:	9001      	str	r0, [sp, #4]
  2e2250:	4647      	mov	r7, r8
  2e2252:	46a0      	mov	r8, r4
  2e2254:	4654      	mov	r4, sl
  2e2256:	4692      	mov	sl, r2
  2e2258:	4640      	mov	r0, r8
  2e225a:	6a41      	ldr	r1, [r0, #36]
  2e225c:	3e01      	subs	r6, #1
  2e225e:	190a      	adds	r2, r1, r4
  2e2260:	19c9      	adds	r1, r1, r7
  2e2262:	6808      	ldr	r0, [r1, #0]
  2e2264:	3c1c      	subs	r4, #28
  2e2266:	3f1c      	subs	r7, #28
  2e2268:	6010      	str	r0, [r2, #0]
  2e226a:	6848      	ldr	r0, [r1, #4]
  2e226c:	6050      	str	r0, [r2, #4]
  2e226e:	6888      	ldr	r0, [r1, #8]
  2e2270:	6090      	str	r0, [r2, #8]
  2e2272:	68c8      	ldr	r0, [r1, #12]
  2e2274:	60d0      	str	r0, [r2, #12]
  2e2276:	6908      	ldr	r0, [r1, #16]
  2e2278:	6110      	str	r0, [r2, #16]
  2e227a:	6948      	ldr	r0, [r1, #20]
  2e227c:	6989      	ldr	r1, [r1, #24]
  2e227e:	6150      	str	r0, [r2, #20]
  2e2280:	6191      	str	r1, [r2, #24]
  2e2282:	9901      	ldr	r1, [sp, #4]
  2e2284:	4648      	mov	r0, r9
  2e2286:	1c0a      	adds	r2, r1, #0
  2e2288:	6819      	ldr	r1, [r3, #0]
  2e228a:	444a      	add	r2, r9
  2e228c:	6011      	str	r1, [r2, #0]
  2e228e:	6859      	ldr	r1, [r3, #4]
  2e2290:	6051      	str	r1, [r2, #4]
  2e2292:	6899      	ldr	r1, [r3, #8]
  2e2294:	6091      	str	r1, [r2, #8]
  2e2296:	68d9      	ldr	r1, [r3, #12]
  2e2298:	60d1      	str	r1, [r2, #12]
  2e229a:	6919      	ldr	r1, [r3, #16]
  2e229c:	6111      	str	r1, [r2, #16]
  2e229e:	6959      	ldr	r1, [r3, #20]
  2e22a0:	6151      	str	r1, [r2, #20]
  2e22a2:	6999      	ldr	r1, [r3, #24]
  2e22a4:	6191      	str	r1, [r2, #24]
  2e22a6:	69d9      	ldr	r1, [r3, #28]
  2e22a8:	61d1      	str	r1, [r2, #28]
  2e22aa:	6a19      	ldr	r1, [r3, #32]
  2e22ac:	6211      	str	r1, [r2, #32]
  2e22ae:	6a59      	ldr	r1, [r3, #36]
  2e22b0:	1942      	adds	r2, r0, r5
  2e22b2:	3d48      	subs	r5, #72
  2e22b4:	6011      	str	r1, [r2, #0]
  2e22b6:	6a99      	ldr	r1, [r3, #40]
  2e22b8:	6051      	str	r1, [r2, #4]
  2e22ba:	6ad9      	ldr	r1, [r3, #44]
  2e22bc:	6091      	str	r1, [r2, #8]
  2e22be:	6b19      	ldr	r1, [r3, #48]
  2e22c0:	60d1      	str	r1, [r2, #12]
  2e22c2:	6b59      	ldr	r1, [r3, #52]
  2e22c4:	6111      	str	r1, [r2, #16]
  2e22c6:	6b99      	ldr	r1, [r3, #56]
  2e22c8:	6151      	str	r1, [r2, #20]
  2e22ca:	6bd9      	ldr	r1, [r3, #60]
  2e22cc:	6191      	str	r1, [r2, #24]
  2e22ce:	6c19      	ldr	r1, [r3, #64]
  2e22d0:	61d1      	str	r1, [r2, #28]
  2e22d2:	6c59      	ldr	r1, [r3, #68]
  2e22d4:	3b48      	subs	r3, #72
  2e22d6:	6211      	str	r1, [r2, #32]
  2e22d8:	9901      	ldr	r1, [sp, #4]
  2e22da:	3948      	subs	r1, #72
  2e22dc:	9101      	str	r1, [sp, #4]
  2e22de:	2e00      	cmp	r6, #0
  2e22e0:	d1ba      	bne.n	2e2258 <_ZN5Trail8AddPointERN6glitch4core8vector3dIfEES4_b+0x80>
  2e22e2:	9d02      	ldr	r5, [sp, #8]
  2e22e4:	4644      	mov	r4, r8
  2e22e6:	4656      	mov	r6, sl
  2e22e8:	6a63      	ldr	r3, [r4, #36]
  2e22ea:	6862      	ldr	r2, [r4, #4]
  2e22ec:	619a      	str	r2, [r3, #24]
  2e22ee:	6a63      	ldr	r3, [r4, #36]
  2e22f0:	682a      	ldr	r2, [r5, #0]
  2e22f2:	601a      	str	r2, [r3, #0]
  2e22f4:	686a      	ldr	r2, [r5, #4]
  2e22f6:	605a      	str	r2, [r3, #4]
  2e22f8:	68aa      	ldr	r2, [r5, #8]
  2e22fa:	609a      	str	r2, [r3, #8]
  2e22fc:	6a63      	ldr	r3, [r4, #36]
  2e22fe:	6832      	ldr	r2, [r6, #0]
  2e2300:	60da      	str	r2, [r3, #12]
  2e2302:	6872      	ldr	r2, [r6, #4]
  2e2304:	611a      	str	r2, [r3, #16]
  2e2306:	68b2      	ldr	r2, [r6, #8]
  2e2308:	615a      	str	r2, [r3, #20]
  2e230a:	6ae2      	ldr	r2, [r4, #44]
  2e230c:	6923      	ldr	r3, [r4, #16]
  2e230e:	3201      	adds	r2, #1
  2e2310:	62e2      	str	r2, [r4, #44]
  2e2312:	429a      	cmp	r2, r3
  2e2314:	dc13      	bgt.n	2e233e <_ZN5Trail8AddPointERN6glitch4core8vector3dIfEES4_b+0x166>
  2e2316:	1c13      	adds	r3, r2, #0
  2e2318:	2b02      	cmp	r3, #2
  2e231a:	d013      	beq.n	2e2344 <_ZN5Trail8AddPointERN6glitch4core8vector3dIfEES4_b+0x16c>
  2e231c:	2b01      	cmp	r3, #1
  2e231e:	dd04      	ble.n	2e232a <_ZN5Trail8AddPointERN6glitch4core8vector3dIfEES4_b+0x152>
  2e2320:	1c20      	adds	r0, r4, #0
  2e2322:	2100      	movs	r1, #0
  2e2324:	9a03      	ldr	r2, [sp, #12]
  2e2326:	f7ff fdd3 	bl	2e1ed0 <_ZN5Trail10BuildPointEib>
  2e232a:	4658      	mov	r0, fp
  2e232c:	f7ff fdae 	bl	2e1e8c <_ZN6glitch5video15SMapBufferWriteD1Ev>
  2e2330:	b007      	add	sp, #28
  2e2332:	bc3c      	pop	{r2, r3, r4, r5}
  2e2334:	4690      	mov	r8, r2
  2e2336:	4699      	mov	r9, r3
  2e2338:	46a2      	mov	sl, r4
  2e233a:	46ab      	mov	fp, r5
  2e233c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e233e:	62e3      	str	r3, [r4, #44]
  2e2340:	2b02      	cmp	r3, #2
  2e2342:	d1eb      	bne.n	2e231c <_ZN5Trail8AddPointERN6glitch4core8vector3dIfEES4_b+0x144>
  2e2344:	1c20      	adds	r0, r4, #0
  2e2346:	2101      	movs	r1, #1
  2e2348:	9a03      	ldr	r2, [sp, #12]
  2e234a:	f7ff fdc1 	bl	2e1ed0 <_ZN5Trail10BuildPointEib>
  2e234e:	6ae3      	ldr	r3, [r4, #44]
  2e2350:	e7e4      	b.n	2e231c <_ZN5Trail8AddPointERN6glitch4core8vector3dIfEES4_b+0x144>
