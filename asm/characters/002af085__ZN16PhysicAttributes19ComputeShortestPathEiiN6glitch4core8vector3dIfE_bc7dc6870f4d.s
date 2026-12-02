/* _ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f
 * PhysicAttributes::ComputeShortestPath(int, int, glitch::core::vector3d<float>, glitch::core::vector3d<float>, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62959
 * Address: 0x002af085  Size: 0x7c0
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62959
 * Status: analysis listing
 */

002af084 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f>:
  2af084:	b5f0      	push	{r4, r5, r6, r7, lr}
  2af086:	465f      	mov	r7, fp
  2af088:	4656      	mov	r6, sl
  2af08a:	464d      	mov	r5, r9
  2af08c:	4644      	mov	r4, r8
  2af08e:	b4f0      	push	{r4, r5, r6, r7}
  2af090:	26e4      	movs	r6, #228
  2af092:	b0f9      	sub	sp, #484
  2af094:	0076      	lsls	r6, r6, #1
  2af096:	446e      	add	r6, sp
  2af098:	4c8b      	ldr	r4, [pc, #556]	(2af2c8 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x244>)
  2af09a:	1c0f      	adds	r7, r1, #0
  2af09c:	46b3      	mov	fp, r6
  2af09e:	4669      	mov	r1, sp
  2af0a0:	2600      	movs	r6, #0
  2af0a2:	3174      	adds	r1, #116
  2af0a4:	4682      	mov	sl, r0
  2af0a6:	ad6f      	add	r5, sp, #444
  2af0a8:	4658      	mov	r0, fp
  2af0aa:	447c      	add	r4, pc
  2af0ac:	6046      	str	r6, [r0, #4]
  2af0ae:	6086      	str	r6, [r0, #8]
  2af0b0:	606e      	str	r6, [r5, #4]
  2af0b2:	1c08      	adds	r0, r1, #0
  2af0b4:	60ae      	str	r6, [r5, #8]
  2af0b6:	940b      	str	r4, [sp, #44]
  2af0b8:	9216      	str	r2, [sp, #88]
  2af0ba:	1c1c      	adds	r4, r3, #0
  2af0bc:	9111      	str	r1, [sp, #68]
  2af0be:	9672      	str	r6, [sp, #456]
  2af0c0:	966f      	str	r6, [sp, #444]
  2af0c2:	f7f6 f86d 	bl	2a51a0 <_ZN10PhysicInfoC1Ev>
  2af0c6:	4a81      	ldr	r2, [pc, #516]	(2af2cc <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x248>)
  2af0c8:	980b      	ldr	r0, [sp, #44]
  2af0ca:	4651      	mov	r1, sl
  2af0cc:	9215      	str	r2, [sp, #84]
  2af0ce:	5883      	ldr	r3, [r0, r2]
  2af0d0:	881a      	ldrh	r2, [r3, #0]
  2af0d2:	3203      	adds	r2, #3
  2af0d4:	801a      	strh	r2, [r3, #0]
  2af0d6:	23d0      	movs	r3, #208
  2af0d8:	435f      	muls	r7, r3
  2af0da:	6b0b      	ldr	r3, [r1, #48]
  2af0dc:	4a7c      	ldr	r2, [pc, #496]	(2af2d0 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x24c>)
  2af0de:	19db      	adds	r3, r3, r7
  2af0e0:	8859      	ldrh	r1, [r3, #2]
  2af0e2:	4291      	cmp	r1, r2
  2af0e4:	d100      	bne.n	2af0e8 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x64>
  2af0e6:	e37f      	b.n	2af7e8 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x764>
  2af0e8:	9f82      	ldr	r7, [sp, #520]
  2af0ea:	4650      	mov	r0, sl
  2af0ec:	683a      	ldr	r2, [r7, #0]
  2af0ee:	6482      	str	r2, [r0, #72]
  2af0f0:	687a      	ldr	r2, [r7, #4]
  2af0f2:	64c2      	str	r2, [r0, #76]
  2af0f4:	68ba      	ldr	r2, [r7, #8]
  2af0f6:	6502      	str	r2, [r0, #80]
  2af0f8:	885f      	ldrh	r7, [r3, #2]
  2af0fa:	881b      	ldrh	r3, [r3, #0]
  2af0fc:	9a82      	ldr	r2, [sp, #520]
  2af0fe:	9306      	str	r3, [sp, #24]
  2af100:	6811      	ldr	r1, [r2, #0]
  2af102:	6820      	ldr	r0, [r4, #0]
  2af104:	f7cf ebce 	blx	27e8a4 <_stack+0x1fe8a4>
  2af108:	9b82      	ldr	r3, [sp, #520]
  2af10a:	4681      	mov	r9, r0
  2af10c:	6860      	ldr	r0, [r4, #4]
  2af10e:	6859      	ldr	r1, [r3, #4]
  2af110:	f7cf ebc8 	blx	27e8a4 <_stack+0x1fe8a4>
  2af114:	9009      	str	r0, [sp, #36]
  2af116:	68a0      	ldr	r0, [r4, #8]
  2af118:	9c82      	ldr	r4, [sp, #520]
  2af11a:	68a1      	ldr	r1, [r4, #8]
  2af11c:	f7cf ebc2 	blx	27e8a4 <_stack+0x1fe8a4>
  2af120:	ac63      	add	r4, sp, #396
  2af122:	4680      	mov	r8, r0
  2af124:	8027      	strh	r7, [r4, #0]
  2af126:	2018      	movs	r0, #24
  2af128:	466f      	mov	r7, sp
  2af12a:	5bc7      	ldrh	r7, [r0, r7]
  2af12c:	4649      	mov	r1, r9
  2af12e:	4648      	mov	r0, r9
  2af130:	8067      	strh	r7, [r4, #2]
  2af132:	2701      	movs	r7, #1
  2af134:	427f      	negs	r7, r7
  2af136:	80a7      	strh	r7, [r4, #4]
  2af138:	80e7      	strh	r7, [r4, #6]
  2af13a:	f7d0 e828 	blx	27f18c <_stack+0x1ff18c>
  2af13e:	4681      	mov	r9, r0
  2af140:	9809      	ldr	r0, [sp, #36]
  2af142:	1c01      	adds	r1, r0, #0
  2af144:	f7d0 e822 	blx	27f18c <_stack+0x1ff18c>
  2af148:	1c01      	adds	r1, r0, #0
  2af14a:	4648      	mov	r0, r9
  2af14c:	f7cf ef46 	blx	27efdc <_stack+0x1fefdc>
  2af150:	4641      	mov	r1, r8
  2af152:	4681      	mov	r9, r0
  2af154:	4640      	mov	r0, r8
  2af156:	f7d0 e81a 	blx	27f18c <_stack+0x1ff18c>
  2af15a:	1c01      	adds	r1, r0, #0
  2af15c:	4648      	mov	r0, r9
  2af15e:	f7cf ef3e 	blx	27efdc <_stack+0x1fefdc>
  2af162:	2100      	movs	r1, #0
  2af164:	f7cf ef3a 	blx	27efdc <_stack+0x1fefdc>
  2af168:	2300      	movs	r3, #0
  2af16a:	60e3      	str	r3, [r4, #12]
  2af16c:	6869      	ldr	r1, [r5, #4]
  2af16e:	68ab      	ldr	r3, [r5, #8]
  2af170:	60a0      	str	r0, [r4, #8]
  2af172:	8226      	strh	r6, [r4, #16]
  2af174:	8266      	strh	r6, [r4, #18]
  2af176:	82a7      	strh	r7, [r4, #20]
  2af178:	4299      	cmp	r1, r3
  2af17a:	d100      	bne.n	2af17e <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0xfa>
  2af17c:	e357      	b.n	2af82e <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x7aa>
  2af17e:	1c0b      	adds	r3, r1, #0
  2af180:	ccc4      	ldmia	r4!, {r2, r6, r7}
  2af182:	c3c4      	stmia	r3!, {r2, r6, r7}
  2af184:	cc03      	ldmia	r4!, {r0, r1}
  2af186:	c303      	stmia	r3!, {r0, r1}
  2af188:	8822      	ldrh	r2, [r4, #0]
  2af18a:	801a      	strh	r2, [r3, #0]
  2af18c:	686b      	ldr	r3, [r5, #4]
  2af18e:	3318      	adds	r3, #24
  2af190:	606b      	str	r3, [r5, #4]
  2af192:	9c16      	ldr	r4, [sp, #88]
  2af194:	9a6f      	ldr	r2, [sp, #444]
  2af196:	4e4f      	ldr	r6, [pc, #316]	(2af2d4 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x250>)
  2af198:	466f      	mov	r7, sp
  2af19a:	4668      	mov	r0, sp
  2af19c:	37b1      	adds	r7, #177
  2af19e:	30a5      	adds	r0, #165
  2af1a0:	37ff      	adds	r7, #255
  2af1a2:	00a4      	lsls	r4, r4, #2
  2af1a4:	30ff      	adds	r0, #255
  2af1a6:	4651      	mov	r1, sl
  2af1a8:	9713      	str	r7, [sp, #76]
  2af1aa:	940e      	str	r4, [sp, #56]
  2af1ac:	1a9b      	subs	r3, r3, r2
  2af1ae:	960f      	str	r6, [sp, #60]
  2af1b0:	9010      	str	r0, [sp, #64]
  2af1b2:	911b      	str	r1, [sp, #108]
  2af1b4:	465f      	mov	r7, fp
  2af1b6:	4a48      	ldr	r2, [pc, #288]	(2af2d8 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x254>)
  2af1b8:	10db      	asrs	r3, r3, #3
  2af1ba:	4353      	muls	r3, r2
  2af1bc:	2b00      	cmp	r3, #0
  2af1be:	d100      	bne.n	2af1c2 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x13e>
  2af1c0:	e21a      	b.n	2af5f8 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x574>
  2af1c2:	24ba      	movs	r4, #186
  2af1c4:	0064      	lsls	r4, r4, #1
  2af1c6:	446c      	add	r4, sp
  2af1c8:	1c20      	adds	r0, r4, #0
  2af1ca:	991b      	ldr	r1, [sp, #108]
  2af1cc:	1c2a      	adds	r2, r5, #0
  2af1ce:	ab75      	add	r3, sp, #468
  2af1d0:	f7f6 f9ee 	bl	2a55b0 <_ZN16PhysicAttributes17FindLowerCostNodeEPSt6vectorI9AStarNode13GameAllocatorIS1_EEPi>
  2af1d4:	4e41      	ldr	r6, [pc, #260]	(2af2dc <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x258>)
  2af1d6:	980b      	ldr	r0, [sp, #44]
  2af1d8:	8862      	ldrh	r2, [r4, #2]
  2af1da:	46a0      	mov	r8, r4
  2af1dc:	5983      	ldr	r3, [r0, r6]
  2af1de:	9614      	str	r6, [sp, #80]
  2af1e0:	4641      	mov	r1, r8
  2af1e2:	681b      	ldr	r3, [r3, #0]
  2af1e4:	0092      	lsls	r2, r2, #2
  2af1e6:	8808      	ldrh	r0, [r1, #0]
  2af1e8:	2103      	movs	r1, #3
  2af1ea:	58d4      	ldr	r4, [r2, r3]
  2af1ec:	f7cf ef38 	blx	27f060 <_stack+0x1ff060>
  2af1f0:	69a3      	ldr	r3, [r4, #24]
  2af1f2:	9e15      	ldr	r6, [sp, #84]
  2af1f4:	9c0b      	ldr	r4, [sp, #44]
  2af1f6:	0400      	lsls	r0, r0, #16
  2af1f8:	0bc0      	lsrs	r0, r0, #15
  2af1fa:	59a2      	ldr	r2, [r4, r6]
  2af1fc:	8812      	ldrh	r2, [r2, #0]
  2af1fe:	3202      	adds	r2, #2
  2af200:	52c2      	strh	r2, [r0, r3]
  2af202:	6879      	ldr	r1, [r7, #4]
  2af204:	68bb      	ldr	r3, [r7, #8]
  2af206:	4299      	cmp	r1, r3
  2af208:	d100      	bne.n	2af20c <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x188>
  2af20a:	e2b5      	b.n	2af778 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x6f4>
  2af20c:	1c0b      	adds	r3, r1, #0
  2af20e:	4642      	mov	r2, r8
  2af210:	ca51      	ldmia	r2!, {r0, r4, r6}
  2af212:	c351      	stmia	r3!, {r0, r4, r6}
  2af214:	ca03      	ldmia	r2!, {r0, r1}
  2af216:	c303      	stmia	r3!, {r0, r1}
  2af218:	8812      	ldrh	r2, [r2, #0]
  2af21a:	801a      	strh	r2, [r3, #0]
  2af21c:	687b      	ldr	r3, [r7, #4]
  2af21e:	3318      	adds	r3, #24
  2af220:	607b      	str	r3, [r7, #4]
  2af222:	9b75      	ldr	r3, [sp, #468]
  2af224:	6869      	ldr	r1, [r5, #4]
  2af226:	005a      	lsls	r2, r3, #1
  2af228:	18d3      	adds	r3, r2, r3
  2af22a:	682a      	ldr	r2, [r5, #0]
  2af22c:	00db      	lsls	r3, r3, #3
  2af22e:	18d2      	adds	r2, r2, r3
  2af230:	1c10      	adds	r0, r2, #0
  2af232:	3018      	adds	r0, #24
  2af234:	4288      	cmp	r0, r1
  2af236:	d005      	beq.n	2af244 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x1c0>
  2af238:	2300      	movs	r3, #0
  2af23a:	9300      	str	r3, [sp, #0]
  2af23c:	ab77      	add	r3, sp, #476
  2af23e:	f7f6 f963 	bl	2a5508 <_ZN9stlp_priv6__copyIP9AStarNodeS2_iEET0_T_S4_S3_RKSt26random_access_iterator_tagPT1_>
  2af242:	6868      	ldr	r0, [r5, #4]
  2af244:	9e14      	ldr	r6, [sp, #80]
  2af246:	9b0b      	ldr	r3, [sp, #44]
  2af248:	3818      	subs	r0, #24
  2af24a:	2201      	movs	r2, #1
  2af24c:	599b      	ldr	r3, [r3, r6]
  2af24e:	466e      	mov	r6, sp
  2af250:	365d      	adds	r6, #93
  2af252:	36ff      	adds	r6, #255
  2af254:	960c      	str	r6, [sp, #48]
  2af256:	6068      	str	r0, [r5, #4]
  2af258:	9209      	str	r2, [sp, #36]
  2af25a:	2400      	movs	r4, #0
  2af25c:	930d      	str	r3, [sp, #52]
  2af25e:	4646      	mov	r6, r8
  2af260:	46b9      	mov	r9, r7
  2af262:	980d      	ldr	r0, [sp, #52]
  2af264:	8871      	ldrh	r1, [r6, #2]
  2af266:	6807      	ldr	r7, [r0, #0]
  2af268:	9107      	str	r1, [sp, #28]
  2af26a:	8833      	ldrh	r3, [r6, #0]
  2af26c:	0089      	lsls	r1, r1, #2
  2af26e:	587a      	ldr	r2, [r7, r1]
  2af270:	1c18      	adds	r0, r3, #0
  2af272:	4688      	mov	r8, r1
  2af274:	2103      	movs	r1, #3
  2af276:	4692      	mov	sl, r2
  2af278:	9306      	str	r3, [sp, #24]
  2af27a:	f7cf eef2 	blx	27f060 <_stack+0x1ff060>
  2af27e:	0400      	lsls	r0, r0, #16
  2af280:	0c00      	lsrs	r0, r0, #16
  2af282:	9008      	str	r0, [sp, #32]
  2af284:	0043      	lsls	r3, r0, #1
  2af286:	4650      	mov	r0, sl
  2af288:	5902      	ldr	r2, [r0, r4]
  2af28a:	4911      	ldr	r1, [pc, #68]	(2af2d0 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x24c>)
  2af28c:	5ad2      	ldrh	r2, [r2, r3]
  2af28e:	4693      	mov	fp, r2
  2af290:	1902      	adds	r2, r0, r4
  2af292:	68d2      	ldr	r2, [r2, #12]
  2af294:	5ad2      	ldrh	r2, [r2, r3]
  2af296:	4692      	mov	sl, r2
  2af298:	458b      	cmp	fp, r1
  2af29a:	d100      	bne.n	2af29e <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x21a>
  2af29c:	e0e8      	b.n	2af470 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x3ec>
  2af29e:	0092      	lsls	r2, r2, #2
  2af2a0:	920a      	str	r2, [sp, #40]
  2af2a2:	980f      	ldr	r0, [sp, #60]
  2af2a4:	9a0b      	ldr	r2, [sp, #44]
  2af2a6:	990e      	ldr	r1, [sp, #56]
  2af2a8:	5813      	ldr	r3, [r2, r0]
  2af2aa:	9a0a      	ldr	r2, [sp, #40]
  2af2ac:	681b      	ldr	r3, [r3, #0]
  2af2ae:	585b      	ldr	r3, [r3, r1]
  2af2b0:	490b      	ldr	r1, [pc, #44]	(2af2e0 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x25c>)
  2af2b2:	5898      	ldr	r0, [r3, r2]
  2af2b4:	f7cf e964 	blx	27e580 <_stack+0x1fe580>
  2af2b8:	2800      	cmp	r0, #0
  2af2ba:	d000      	beq.n	2af2be <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x23a>
  2af2bc:	e0d8      	b.n	2af470 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x3ec>
  2af2be:	9b16      	ldr	r3, [sp, #88]
  2af2c0:	2b01      	cmp	r3, #1
  2af2c2:	d100      	bne.n	2af2c6 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x242>
  2af2c4:	e183      	b.n	2af5ce <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x54a>
  2af2c6:	e00d      	b.n	2af2e4 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x260>
  2af2c8:	003c4ada 	.word	0x003c4ada
  2af2cc:	00001c30 	.word	0x00001c30
  2af2d0:	0000ffff 	.word	0x0000ffff
  2af2d4:	00001e34 	.word	0x00001e34
  2af2d8:	aaaaaaab 	.word	0xaaaaaaab
  2af2dc:	00003640 	.word	0x00003640
  2af2e0:	4479c000 	.word	0x4479c000
  2af2e4:	2103      	movs	r1, #3
  2af2e6:	4658      	mov	r0, fp
  2af2e8:	f7cf eeba 	blx	27f060 <_stack+0x1ff060>
  2af2ec:	990a      	ldr	r1, [sp, #40]
  2af2ee:	0400      	lsls	r0, r0, #16
  2af2f0:	0bc0      	lsrs	r0, r0, #15
  2af2f2:	9008      	str	r0, [sp, #32]
  2af2f4:	587b      	ldr	r3, [r7, r1]
  2af2f6:	9a0b      	ldr	r2, [sp, #44]
  2af2f8:	699b      	ldr	r3, [r3, #24]
  2af2fa:	5a1b      	ldrh	r3, [r3, r0]
  2af2fc:	4698      	mov	r8, r3
  2af2fe:	9b15      	ldr	r3, [sp, #84]
  2af300:	58d7      	ldr	r7, [r2, r3]
  2af302:	883b      	ldrh	r3, [r7, #0]
  2af304:	3302      	adds	r3, #2
  2af306:	4598      	cmp	r8, r3
  2af308:	d100      	bne.n	2af30c <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x288>
  2af30a:	e0b1      	b.n	2af470 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x3ec>
  2af30c:	9813      	ldr	r0, [sp, #76]
  2af30e:	9907      	ldr	r1, [sp, #28]
  2af310:	9a06      	ldr	r2, [sp, #24]
  2af312:	f7ff fe2f 	bl	2aef74 <_ZN16PhysicAttributes12GetTriCenterEtt>
  2af316:	9810      	ldr	r0, [sp, #64]
  2af318:	4651      	mov	r1, sl
  2af31a:	465a      	mov	r2, fp
  2af31c:	f7ff fe2a 	bl	2aef74 <_ZN16PhysicAttributes12GetTriCenterEtt>
  2af320:	883f      	ldrh	r7, [r7, #0]
  2af322:	3701      	adds	r7, #1
  2af324:	45b8      	cmp	r8, r7
  2af326:	d100      	bne.n	2af32a <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x2a6>
  2af328:	e16c      	b.n	2af604 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x580>
  2af32a:	8830      	ldrh	r0, [r6, #0]
  2af32c:	9a10      	ldr	r2, [sp, #64]
  2af32e:	9b13      	ldr	r3, [sp, #76]
  2af330:	9019      	str	r0, [sp, #100]
  2af332:	8871      	ldrh	r1, [r6, #2]
  2af334:	6812      	ldr	r2, [r2, #0]
  2af336:	6818      	ldr	r0, [r3, #0]
  2af338:	9118      	str	r1, [sp, #96]
  2af33a:	1c11      	adds	r1, r2, #0
  2af33c:	9205      	str	r2, [sp, #20]
  2af33e:	f7cf eab2 	blx	27e8a4 <_stack+0x1fe8a4>
  2af342:	4680      	mov	r8, r0
  2af344:	9810      	ldr	r0, [sp, #64]
  2af346:	9913      	ldr	r1, [sp, #76]
  2af348:	6840      	ldr	r0, [r0, #4]
  2af34a:	9004      	str	r0, [sp, #16]
  2af34c:	6848      	ldr	r0, [r1, #4]
  2af34e:	9904      	ldr	r1, [sp, #16]
  2af350:	f7cf eaa8 	blx	27e8a4 <_stack+0x1fe8a4>
  2af354:	9a10      	ldr	r2, [sp, #64]
  2af356:	9b13      	ldr	r3, [sp, #76]
  2af358:	9012      	str	r0, [sp, #72]
  2af35a:	6892      	ldr	r2, [r2, #8]
  2af35c:	6898      	ldr	r0, [r3, #8]
  2af35e:	1c11      	adds	r1, r2, #0
  2af360:	9203      	str	r2, [sp, #12]
  2af362:	f7cf eaa0 	blx	27e8a4 <_stack+0x1fe8a4>
  2af366:	990f      	ldr	r1, [sp, #60]
  2af368:	9017      	str	r0, [sp, #92]
  2af36a:	980b      	ldr	r0, [sp, #44]
  2af36c:	9a0e      	ldr	r2, [sp, #56]
  2af36e:	5843      	ldr	r3, [r0, r1]
  2af370:	4641      	mov	r1, r8
  2af372:	4640      	mov	r0, r8
  2af374:	681b      	ldr	r3, [r3, #0]
  2af376:	589b      	ldr	r3, [r3, r2]
  2af378:	931a      	str	r3, [sp, #104]
  2af37a:	f7cf ef08 	blx	27f18c <_stack+0x1ff18c>
  2af37e:	4680      	mov	r8, r0
  2af380:	9812      	ldr	r0, [sp, #72]
  2af382:	1c01      	adds	r1, r0, #0
  2af384:	f7cf ef02 	blx	27f18c <_stack+0x1ff18c>
  2af388:	1c01      	adds	r1, r0, #0
  2af38a:	4640      	mov	r0, r8
  2af38c:	f7cf ee26 	blx	27efdc <_stack+0x1fefdc>
  2af390:	4680      	mov	r8, r0
  2af392:	9817      	ldr	r0, [sp, #92]
  2af394:	1c01      	adds	r1, r0, #0
  2af396:	f7cf eefa 	blx	27f18c <_stack+0x1ff18c>
  2af39a:	1c01      	adds	r1, r0, #0
  2af39c:	4640      	mov	r0, r8
  2af39e:	f7cf ee1e 	blx	27efdc <_stack+0x1fefdc>
  2af3a2:	9a0a      	ldr	r2, [sp, #40]
  2af3a4:	9b1a      	ldr	r3, [sp, #104]
  2af3a6:	5899      	ldr	r1, [r3, r2]
  2af3a8:	f7cf eef0 	blx	27f18c <_stack+0x1ff18c>
  2af3ac:	1c01      	adds	r1, r0, #0
  2af3ae:	68f0      	ldr	r0, [r6, #12]
  2af3b0:	f7cf ee14 	blx	27efdc <_stack+0x1fefdc>
  2af3b4:	9002      	str	r0, [sp, #8]
  2af3b6:	9b82      	ldr	r3, [sp, #520]
  2af3b8:	9805      	ldr	r0, [sp, #20]
  2af3ba:	6819      	ldr	r1, [r3, #0]
  2af3bc:	f7cf ea72 	blx	27e8a4 <_stack+0x1fe8a4>
  2af3c0:	9a82      	ldr	r2, [sp, #520]
  2af3c2:	4680      	mov	r8, r0
  2af3c4:	9804      	ldr	r0, [sp, #16]
  2af3c6:	6851      	ldr	r1, [r2, #4]
  2af3c8:	f7cf ea6c 	blx	27e8a4 <_stack+0x1fe8a4>
  2af3cc:	9b82      	ldr	r3, [sp, #520]
  2af3ce:	9006      	str	r0, [sp, #24]
  2af3d0:	9803      	ldr	r0, [sp, #12]
  2af3d2:	6899      	ldr	r1, [r3, #8]
  2af3d4:	f7cf ea66 	blx	27e8a4 <_stack+0x1fe8a4>
  2af3d8:	9007      	str	r0, [sp, #28]
  2af3da:	980c      	ldr	r0, [sp, #48]
  2af3dc:	4659      	mov	r1, fp
  2af3de:	4653      	mov	r3, sl
  2af3e0:	1c02      	adds	r2, r0, #0
  2af3e2:	8001      	strh	r1, [r0, #0]
  2af3e4:	8043      	strh	r3, [r0, #2]
  2af3e6:	a819      	add	r0, sp, #100
  2af3e8:	8801      	ldrh	r1, [r0, #0]
  2af3ea:	1c10      	adds	r0, r2, #0
  2af3ec:	8091      	strh	r1, [r2, #4]
  2af3ee:	aa18      	add	r2, sp, #96
  2af3f0:	8813      	ldrh	r3, [r2, #0]
  2af3f2:	4641      	mov	r1, r8
  2af3f4:	80c3      	strh	r3, [r0, #6]
  2af3f6:	4640      	mov	r0, r8
  2af3f8:	f7cf eec8 	blx	27f18c <_stack+0x1ff18c>
  2af3fc:	4680      	mov	r8, r0
  2af3fe:	9806      	ldr	r0, [sp, #24]
  2af400:	1c01      	adds	r1, r0, #0
  2af402:	f7cf eec4 	blx	27f18c <_stack+0x1ff18c>
  2af406:	1c01      	adds	r1, r0, #0
  2af408:	4640      	mov	r0, r8
  2af40a:	f7cf ede8 	blx	27efdc <_stack+0x1fefdc>
  2af40e:	4680      	mov	r8, r0
  2af410:	9807      	ldr	r0, [sp, #28]
  2af412:	1c01      	adds	r1, r0, #0
  2af414:	f7cf eeba 	blx	27f18c <_stack+0x1ff18c>
  2af418:	1c01      	adds	r1, r0, #0
  2af41a:	4640      	mov	r0, r8
  2af41c:	f7cf edde 	blx	27efdc <_stack+0x1fefdc>
  2af420:	1c01      	adds	r1, r0, #0
  2af422:	9802      	ldr	r0, [sp, #8]
  2af424:	f7cf edda 	blx	27efdc <_stack+0x1fefdc>
  2af428:	990c      	ldr	r1, [sp, #48]
  2af42a:	9a02      	ldr	r2, [sp, #8]
  2af42c:	2300      	movs	r3, #0
  2af42e:	820b      	strh	r3, [r1, #16]
  2af430:	824b      	strh	r3, [r1, #18]
  2af432:	2301      	movs	r3, #1
  2af434:	425b      	negs	r3, r3
  2af436:	6088      	str	r0, [r1, #8]
  2af438:	60ca      	str	r2, [r1, #12]
  2af43a:	828b      	strh	r3, [r1, #20]
  2af43c:	980b      	ldr	r0, [sp, #44]
  2af43e:	9914      	ldr	r1, [sp, #80]
  2af440:	9a0a      	ldr	r2, [sp, #40]
  2af442:	5843      	ldr	r3, [r0, r1]
  2af444:	9808      	ldr	r0, [sp, #32]
  2af446:	681b      	ldr	r3, [r3, #0]
  2af448:	589b      	ldr	r3, [r3, r2]
  2af44a:	699b      	ldr	r3, [r3, #24]
  2af44c:	521f      	strh	r7, [r3, r0]
  2af44e:	6869      	ldr	r1, [r5, #4]
  2af450:	68ab      	ldr	r3, [r5, #8]
  2af452:	468c      	mov	ip, r1
  2af454:	459c      	cmp	ip, r3
  2af456:	d100      	bne.n	2af45a <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x3d6>
  2af458:	e1a3      	b.n	2af7a2 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x71e>
  2af45a:	9a0c      	ldr	r2, [sp, #48]
  2af45c:	1c0b      	adds	r3, r1, #0
  2af45e:	ca83      	ldmia	r2!, {r0, r1, r7}
  2af460:	c383      	stmia	r3!, {r0, r1, r7}
  2af462:	ca81      	ldmia	r2!, {r0, r7}
  2af464:	c381      	stmia	r3!, {r0, r7}
  2af466:	8812      	ldrh	r2, [r2, #0]
  2af468:	801a      	strh	r2, [r3, #0]
  2af46a:	686b      	ldr	r3, [r5, #4]
  2af46c:	3318      	adds	r3, #24
  2af46e:	606b      	str	r3, [r5, #4]
  2af470:	9809      	ldr	r0, [sp, #36]
  2af472:	3404      	adds	r4, #4
  2af474:	3001      	adds	r0, #1
  2af476:	9009      	str	r0, [sp, #36]
  2af478:	2c0c      	cmp	r4, #12
  2af47a:	d000      	beq.n	2af47e <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x3fa>
  2af47c:	e6f1      	b.n	2af262 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x1de>
  2af47e:	9911      	ldr	r1, [sp, #68]
  2af480:	ab51      	add	r3, sp, #324
  2af482:	48d5      	ldr	r0, [pc, #852]	(2af7d8 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x754>)
  2af484:	880a      	ldrh	r2, [r1, #0]
  2af486:	8849      	ldrh	r1, [r1, #2]
  2af488:	464f      	mov	r7, r9
  2af48a:	805a      	strh	r2, [r3, #2]
  2af48c:	8019      	strh	r1, [r3, #0]
  2af48e:	682a      	ldr	r2, [r5, #0]
  2af490:	686b      	ldr	r3, [r5, #4]
  2af492:	1a9b      	subs	r3, r3, r2
  2af494:	10d9      	asrs	r1, r3, #3
  2af496:	4341      	muls	r1, r0
  2af498:	2900      	cmp	r1, #0
  2af49a:	d100      	bne.n	2af49e <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x41a>
  2af49c:	e68b      	b.n	2af1b6 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x132>
  2af49e:	9851      	ldr	r0, [sp, #324]
  2af4a0:	6814      	ldr	r4, [r2, #0]
  2af4a2:	4284      	cmp	r4, r0
  2af4a4:	d000      	beq.n	2af4a8 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x424>
  2af4a6:	e182      	b.n	2af7ae <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x72a>
  2af4a8:	9a1b      	ldr	r2, [sp, #108]
  2af4aa:	46cb      	mov	fp, r9
  2af4ac:	2600      	movs	r6, #0
  2af4ae:	4692      	mov	sl, r2
  2af4b0:	4651      	mov	r1, sl
  2af4b2:	2300      	movs	r3, #0
  2af4b4:	654b      	str	r3, [r1, #84]
  2af4b6:	6bca      	ldr	r2, [r1, #60]
  2af4b8:	6c09      	ldr	r1, [r1, #64]
  2af4ba:	428a      	cmp	r2, r1
  2af4bc:	d006      	beq.n	2af4cc <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x448>
  2af4be:	9300      	str	r3, [sp, #0]
  2af4c0:	1c08      	adds	r0, r1, #0
  2af4c2:	ab76      	add	r3, sp, #472
  2af4c4:	f7f6 f820 	bl	2a5508 <_ZN9stlp_priv6__copyIP9AStarNodeS2_iEET0_T_S4_S3_RKSt26random_access_iterator_tagPT1_>
  2af4c8:	4657      	mov	r7, sl
  2af4ca:	6438      	str	r0, [r7, #64]
  2af4cc:	1c70      	adds	r0, r6, #1
  2af4ce:	d100      	bne.n	2af4d2 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x44e>
  2af4d0:	e17e      	b.n	2af7d0 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x74c>
  2af4d2:	4651      	mov	r1, sl
  2af4d4:	4fc0      	ldr	r7, [pc, #768]	(2af7d8 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x754>)
  2af4d6:	ac51      	add	r4, sp, #324
  2af4d8:	313c      	adds	r1, #60
  2af4da:	1c33      	adds	r3, r6, #0
  2af4dc:	46a0      	mov	r8, r4
  2af4de:	9109      	str	r1, [sp, #36]
  2af4e0:	4654      	mov	r4, sl
  2af4e2:	46b2      	mov	sl, r6
  2af4e4:	1c2e      	adds	r6, r5, #0
  2af4e6:	465d      	mov	r5, fp
  2af4e8:	6d62      	ldr	r2, [r4, #84]
  2af4ea:	6c60      	ldr	r0, [r4, #68]
  2af4ec:	6be1      	ldr	r1, [r4, #60]
  2af4ee:	3201      	adds	r2, #1
  2af4f0:	6562      	str	r2, [r4, #84]
  2af4f2:	005a      	lsls	r2, r3, #1
  2af4f4:	18d3      	adds	r3, r2, r3
  2af4f6:	682a      	ldr	r2, [r5, #0]
  2af4f8:	00db      	lsls	r3, r3, #3
  2af4fa:	18d2      	adds	r2, r2, r3
  2af4fc:	6c23      	ldr	r3, [r4, #64]
  2af4fe:	1ac3      	subs	r3, r0, r3
  2af500:	10db      	asrs	r3, r3, #3
  2af502:	437b      	muls	r3, r7
  2af504:	2b00      	cmp	r3, #0
  2af506:	d000      	beq.n	2af50a <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x486>
  2af508:	e142      	b.n	2af790 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x70c>
  2af50a:	9809      	ldr	r0, [sp, #36]
  2af50c:	2300      	movs	r3, #0
  2af50e:	f7f6 fd9b 	bl	2a6048 <_ZNSt6vectorI9AStarNode13GameAllocatorIS0_EE22_M_insert_overflow_auxEPS0_RKS0_RKSt12__false_typejb.clone.8>
  2af512:	682b      	ldr	r3, [r5, #0]
  2af514:	6830      	ldr	r0, [r6, #0]
  2af516:	3b18      	subs	r3, #24
  2af518:	889a      	ldrh	r2, [r3, #4]
  2af51a:	88d9      	ldrh	r1, [r3, #6]
  2af51c:	6873      	ldr	r3, [r6, #4]
  2af51e:	4693      	mov	fp, r2
  2af520:	4699      	mov	r9, r3
  2af522:	1a1b      	subs	r3, r3, r0
  2af524:	10db      	asrs	r3, r3, #3
  2af526:	1c3a      	adds	r2, r7, #0
  2af528:	435a      	muls	r2, r3
  2af52a:	4694      	mov	ip, r2
  2af52c:	2a00      	cmp	r2, #0
  2af52e:	d01a      	beq.n	2af566 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x4e2>
  2af530:	4643      	mov	r3, r8
  2af532:	465a      	mov	r2, fp
  2af534:	801a      	strh	r2, [r3, #0]
  2af536:	8059      	strh	r1, [r3, #2]
  2af538:	6819      	ldr	r1, [r3, #0]
  2af53a:	6802      	ldr	r2, [r0, #0]
  2af53c:	2300      	movs	r3, #0
  2af53e:	468b      	mov	fp, r1
  2af540:	455a      	cmp	r2, fp
  2af542:	d100      	bne.n	2af546 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x4c2>
  2af544:	e120      	b.n	2af788 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x704>
  2af546:	1c21      	adds	r1, r4, #0
  2af548:	4664      	mov	r4, ip
  2af54a:	46b4      	mov	ip, r6
  2af54c:	2218      	movs	r2, #24
  2af54e:	465e      	mov	r6, fp
  2af550:	46e3      	mov	fp, ip
  2af552:	468c      	mov	ip, r1
  2af554:	e004      	b.n	2af560 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x4dc>
  2af556:	5881      	ldr	r1, [r0, r2]
  2af558:	3218      	adds	r2, #24
  2af55a:	42b1      	cmp	r1, r6
  2af55c:	d100      	bne.n	2af560 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x4dc>
  2af55e:	e111      	b.n	2af784 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x700>
  2af560:	3301      	adds	r3, #1
  2af562:	429c      	cmp	r4, r3
  2af564:	d8f7      	bhi.n	2af556 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x4d2>
  2af566:	46ab      	mov	fp, r5
  2af568:	4581      	cmp	r9, r0
  2af56a:	d00c      	beq.n	2af586 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x502>
  2af56c:	464b      	mov	r3, r9
  2af56e:	3b18      	subs	r3, #24
  2af570:	4a9a      	ldr	r2, [pc, #616]	(2af7dc <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x758>)
  2af572:	1a1b      	subs	r3, r3, r0
  2af574:	08db      	lsrs	r3, r3, #3
  2af576:	435a      	muls	r2, r3
  2af578:	4b99      	ldr	r3, [pc, #612]	(2af7e0 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x75c>)
  2af57a:	401a      	ands	r2, r3
  2af57c:	2318      	movs	r3, #24
  2af57e:	425b      	negs	r3, r3
  2af580:	4353      	muls	r3, r2
  2af582:	3b18      	subs	r3, #24
  2af584:	4499      	add	r9, r3
  2af586:	464a      	mov	r2, r9
  2af588:	2a00      	cmp	r2, #0
  2af58a:	d002      	beq.n	2af592 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x50e>
  2af58c:	2100      	movs	r1, #0
  2af58e:	f7d1 ff13 	bl	2813b8 <_Z10CustomFreePvi>
  2af592:	465c      	mov	r4, fp
  2af594:	6863      	ldr	r3, [r4, #4]
  2af596:	9872      	ldr	r0, [sp, #456]
  2af598:	4283      	cmp	r3, r0
  2af59a:	d00c      	beq.n	2af5b6 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x532>
  2af59c:	1c1a      	adds	r2, r3, #0
  2af59e:	3a18      	subs	r2, #24
  2af5a0:	498e      	ldr	r1, [pc, #568]	(2af7dc <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x758>)
  2af5a2:	1a12      	subs	r2, r2, r0
  2af5a4:	08d2      	lsrs	r2, r2, #3
  2af5a6:	4351      	muls	r1, r2
  2af5a8:	4a8d      	ldr	r2, [pc, #564]	(2af7e0 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x75c>)
  2af5aa:	4011      	ands	r1, r2
  2af5ac:	2218      	movs	r2, #24
  2af5ae:	4252      	negs	r2, r2
  2af5b0:	434a      	muls	r2, r1
  2af5b2:	3a18      	subs	r2, #24
  2af5b4:	189b      	adds	r3, r3, r2
  2af5b6:	2b00      	cmp	r3, #0
  2af5b8:	d002      	beq.n	2af5c0 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x53c>
  2af5ba:	2100      	movs	r1, #0
  2af5bc:	f7d1 fefc 	bl	2813b8 <_Z10CustomFreePvi>
  2af5c0:	b079      	add	sp, #484
  2af5c2:	bc3c      	pop	{r2, r3, r4, r5}
  2af5c4:	4690      	mov	r8, r2
  2af5c6:	4699      	mov	r9, r3
  2af5c8:	46a2      	mov	sl, r4
  2af5ca:	46ab      	mov	fp, r5
  2af5cc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2af5ce:	980b      	ldr	r0, [sp, #44]
  2af5d0:	4b84      	ldr	r3, [pc, #528]	(2af7e4 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x760>)
  2af5d2:	4641      	mov	r1, r8
  2af5d4:	58c3      	ldr	r3, [r0, r3]
  2af5d6:	9808      	ldr	r0, [sp, #32]
  2af5d8:	681b      	ldr	r3, [r3, #0]
  2af5da:	585b      	ldr	r3, [r3, r1]
  2af5dc:	5c1a      	ldrb	r2, [r3, r0]
  2af5de:	9809      	ldr	r0, [sp, #36]
  2af5e0:	2303      	movs	r3, #3
  2af5e2:	1c11      	adds	r1, r2, #0
  2af5e4:	4019      	ands	r1, r3
  2af5e6:	4281      	cmp	r1, r0
  2af5e8:	d100      	bne.n	2af5ec <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x568>
  2af5ea:	e741      	b.n	2af470 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x3ec>
  2af5ec:	1092      	asrs	r2, r2, #2
  2af5ee:	401a      	ands	r2, r3
  2af5f0:	4282      	cmp	r2, r0
  2af5f2:	d000      	beq.n	2af5f6 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x572>
  2af5f4:	e676      	b.n	2af2e4 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x260>
  2af5f6:	e73b      	b.n	2af470 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x3ec>
  2af5f8:	981b      	ldr	r0, [sp, #108]
  2af5fa:	2601      	movs	r6, #1
  2af5fc:	46bb      	mov	fp, r7
  2af5fe:	4682      	mov	sl, r0
  2af600:	4276      	negs	r6, r6
  2af602:	e755      	b.n	2af4b0 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x42c>
  2af604:	990c      	ldr	r1, [sp, #48]
  2af606:	6828      	ldr	r0, [r5, #0]
  2af608:	686b      	ldr	r3, [r5, #4]
  2af60a:	465a      	mov	r2, fp
  2af60c:	800a      	strh	r2, [r1, #0]
  2af60e:	4a72      	ldr	r2, [pc, #456]	(2af7d8 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x754>)
  2af610:	1a1b      	subs	r3, r3, r0
  2af612:	4657      	mov	r7, sl
  2af614:	10db      	asrs	r3, r3, #3
  2af616:	804f      	strh	r7, [r1, #2]
  2af618:	1c11      	adds	r1, r2, #0
  2af61a:	4359      	muls	r1, r3
  2af61c:	4680      	mov	r8, r0
  2af61e:	2900      	cmp	r1, #0
  2af620:	d100      	bne.n	2af624 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x5a0>
  2af622:	e0fe      	b.n	2af822 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x79e>
  2af624:	9f0c      	ldr	r7, [sp, #48]
  2af626:	6803      	ldr	r3, [r0, #0]
  2af628:	683f      	ldr	r7, [r7, #0]
  2af62a:	46ba      	mov	sl, r7
  2af62c:	2700      	movs	r7, #0
  2af62e:	4553      	cmp	r3, sl
  2af630:	d01e      	beq.n	2af670 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x5ec>
  2af632:	1c0a      	adds	r2, r1, #0
  2af634:	1c29      	adds	r1, r5, #0
  2af636:	46a4      	mov	ip, r4
  2af638:	4645      	mov	r5, r8
  2af63a:	2718      	movs	r7, #24
  2af63c:	46b0      	mov	r8, r6
  2af63e:	2300      	movs	r3, #0
  2af640:	4656      	mov	r6, sl
  2af642:	1c14      	adds	r4, r2, #0
  2af644:	468a      	mov	sl, r1
  2af646:	e007      	b.n	2af658 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x5d4>
  2af648:	19ea      	adds	r2, r5, r7
  2af64a:	6811      	ldr	r1, [r2, #0]
  2af64c:	1c38      	adds	r0, r7, #0
  2af64e:	3018      	adds	r0, #24
  2af650:	428e      	cmp	r6, r1
  2af652:	d100      	bne.n	2af656 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x5d2>
  2af654:	e0a0      	b.n	2af798 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x714>
  2af656:	1c07      	adds	r7, r0, #0
  2af658:	3301      	adds	r3, #1
  2af65a:	429c      	cmp	r4, r3
  2af65c:	d8f4      	bhi.n	2af648 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x5c4>
  2af65e:	2118      	movs	r1, #24
  2af660:	4646      	mov	r6, r8
  2af662:	4249      	negs	r1, r1
  2af664:	46a8      	mov	r8, r5
  2af666:	2718      	movs	r7, #24
  2af668:	4664      	mov	r4, ip
  2af66a:	4655      	mov	r5, sl
  2af66c:	4488      	add	r8, r1
  2af66e:	427f      	negs	r7, r7
  2af670:	9b10      	ldr	r3, [sp, #64]
  2af672:	9a13      	ldr	r2, [sp, #76]
  2af674:	6819      	ldr	r1, [r3, #0]
  2af676:	6810      	ldr	r0, [r2, #0]
  2af678:	f7cf e914 	blx	27e8a4 <_stack+0x1fe8a4>
  2af67c:	9a10      	ldr	r2, [sp, #64]
  2af67e:	9913      	ldr	r1, [sp, #76]
  2af680:	4682      	mov	sl, r0
  2af682:	6848      	ldr	r0, [r1, #4]
  2af684:	6851      	ldr	r1, [r2, #4]
  2af686:	f7cf e90e 	blx	27e8a4 <_stack+0x1fe8a4>
  2af68a:	9b13      	ldr	r3, [sp, #76]
  2af68c:	9a10      	ldr	r2, [sp, #64]
  2af68e:	4683      	mov	fp, r0
  2af690:	6898      	ldr	r0, [r3, #8]
  2af692:	6891      	ldr	r1, [r2, #8]
  2af694:	f7cf e906 	blx	27e8a4 <_stack+0x1fe8a4>
  2af698:	990f      	ldr	r1, [sp, #60]
  2af69a:	9006      	str	r0, [sp, #24]
  2af69c:	980b      	ldr	r0, [sp, #44]
  2af69e:	9a0e      	ldr	r2, [sp, #56]
  2af6a0:	5843      	ldr	r3, [r0, r1]
  2af6a2:	4651      	mov	r1, sl
  2af6a4:	4650      	mov	r0, sl
  2af6a6:	681b      	ldr	r3, [r3, #0]
  2af6a8:	589b      	ldr	r3, [r3, r2]
  2af6aa:	9308      	str	r3, [sp, #32]
  2af6ac:	f7cf ed6e 	blx	27f18c <_stack+0x1ff18c>
  2af6b0:	4659      	mov	r1, fp
  2af6b2:	4682      	mov	sl, r0
  2af6b4:	4658      	mov	r0, fp
  2af6b6:	f7cf ed6a 	blx	27f18c <_stack+0x1ff18c>
  2af6ba:	1c01      	adds	r1, r0, #0
  2af6bc:	4650      	mov	r0, sl
  2af6be:	f7cf ec8e 	blx	27efdc <_stack+0x1fefdc>
  2af6c2:	4682      	mov	sl, r0
  2af6c4:	9806      	ldr	r0, [sp, #24]
  2af6c6:	1c01      	adds	r1, r0, #0
  2af6c8:	f7cf ed60 	blx	27f18c <_stack+0x1ff18c>
  2af6cc:	1c01      	adds	r1, r0, #0
  2af6ce:	4650      	mov	r0, sl
  2af6d0:	f7cf ec84 	blx	27efdc <_stack+0x1fefdc>
  2af6d4:	9b08      	ldr	r3, [sp, #32]
  2af6d6:	9a0a      	ldr	r2, [sp, #40]
  2af6d8:	5899      	ldr	r1, [r3, r2]
  2af6da:	f7cf ed58 	blx	27f18c <_stack+0x1ff18c>
  2af6de:	1c01      	adds	r1, r0, #0
  2af6e0:	68f0      	ldr	r0, [r6, #12]
  2af6e2:	f7cf ec7c 	blx	27efdc <_stack+0x1fefdc>
  2af6e6:	4643      	mov	r3, r8
  2af6e8:	4682      	mov	sl, r0
  2af6ea:	4651      	mov	r1, sl
  2af6ec:	68d8      	ldr	r0, [r3, #12]
  2af6ee:	f7cf e8a4 	blx	27e838 <_stack+0x1fe838>
  2af6f2:	2800      	cmp	r0, #0
  2af6f4:	d100      	bne.n	2af6f8 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x674>
  2af6f6:	e6bb      	b.n	2af470 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x3ec>
  2af6f8:	8833      	ldrh	r3, [r6, #0]
  2af6fa:	4640      	mov	r0, r8
  2af6fc:	8083      	strh	r3, [r0, #4]
  2af6fe:	682b      	ldr	r3, [r5, #0]
  2af700:	8872      	ldrh	r2, [r6, #2]
  2af702:	19db      	adds	r3, r3, r7
  2af704:	80da      	strh	r2, [r3, #6]
  2af706:	682b      	ldr	r3, [r5, #0]
  2af708:	9a82      	ldr	r2, [sp, #520]
  2af70a:	9910      	ldr	r1, [sp, #64]
  2af70c:	19db      	adds	r3, r3, r7
  2af70e:	9307      	str	r3, [sp, #28]
  2af710:	6808      	ldr	r0, [r1, #0]
  2af712:	6811      	ldr	r1, [r2, #0]
  2af714:	f7cf e8c6 	blx	27e8a4 <_stack+0x1fe8a4>
  2af718:	9b10      	ldr	r3, [sp, #64]
  2af71a:	9a82      	ldr	r2, [sp, #520]
  2af71c:	4680      	mov	r8, r0
  2af71e:	6858      	ldr	r0, [r3, #4]
  2af720:	6851      	ldr	r1, [r2, #4]
  2af722:	f7cf e8c0 	blx	27e8a4 <_stack+0x1fe8a4>
  2af726:	9b10      	ldr	r3, [sp, #64]
  2af728:	9a82      	ldr	r2, [sp, #520]
  2af72a:	4683      	mov	fp, r0
  2af72c:	6898      	ldr	r0, [r3, #8]
  2af72e:	6891      	ldr	r1, [r2, #8]
  2af730:	f7cf e8b8 	blx	27e8a4 <_stack+0x1fe8a4>
  2af734:	4641      	mov	r1, r8
  2af736:	9006      	str	r0, [sp, #24]
  2af738:	4640      	mov	r0, r8
  2af73a:	f7cf ed28 	blx	27f18c <_stack+0x1ff18c>
  2af73e:	4659      	mov	r1, fp
  2af740:	4680      	mov	r8, r0
  2af742:	4658      	mov	r0, fp
  2af744:	f7cf ed22 	blx	27f18c <_stack+0x1ff18c>
  2af748:	1c01      	adds	r1, r0, #0
  2af74a:	4640      	mov	r0, r8
  2af74c:	f7cf ec46 	blx	27efdc <_stack+0x1fefdc>
  2af750:	4680      	mov	r8, r0
  2af752:	9806      	ldr	r0, [sp, #24]
  2af754:	1c01      	adds	r1, r0, #0
  2af756:	f7cf ed1a 	blx	27f18c <_stack+0x1ff18c>
  2af75a:	1c01      	adds	r1, r0, #0
  2af75c:	4640      	mov	r0, r8
  2af75e:	f7cf ec3e 	blx	27efdc <_stack+0x1fefdc>
  2af762:	1c01      	adds	r1, r0, #0
  2af764:	4650      	mov	r0, sl
  2af766:	f7cf ec3a 	blx	27efdc <_stack+0x1fefdc>
  2af76a:	9b07      	ldr	r3, [sp, #28]
  2af76c:	6098      	str	r0, [r3, #8]
  2af76e:	682b      	ldr	r3, [r5, #0]
  2af770:	19db      	adds	r3, r3, r7
  2af772:	4657      	mov	r7, sl
  2af774:	60df      	str	r7, [r3, #12]
  2af776:	e67b      	b.n	2af470 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x3ec>
  2af778:	1c38      	adds	r0, r7, #0
  2af77a:	4642      	mov	r2, r8
  2af77c:	2301      	movs	r3, #1
  2af77e:	f7f6 fc63 	bl	2a6048 <_ZNSt6vectorI9AStarNode13GameAllocatorIS0_EE22_M_insert_overflow_auxEPS0_RKS0_RKSt12__false_typejb.clone.8>
  2af782:	e54e      	b.n	2af222 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x19e>
  2af784:	4664      	mov	r4, ip
  2af786:	465e      	mov	r6, fp
  2af788:	4553      	cmp	r3, sl
  2af78a:	d000      	beq.n	2af78e <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x70a>
  2af78c:	e6ac      	b.n	2af4e8 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x464>
  2af78e:	e6ea      	b.n	2af566 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x4e2>
  2af790:	9809      	ldr	r0, [sp, #36]
  2af792:	f7f6 ff45 	bl	2a6620 <_ZNSt6vectorI9AStarNode13GameAllocatorIS0_EE18_M_fill_insert_auxEPS0_jRKS0_RKSt12__false_type.clone.10>
  2af796:	e6bc      	b.n	2af512 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x48e>
  2af798:	4646      	mov	r6, r8
  2af79a:	4664      	mov	r4, ip
  2af79c:	4655      	mov	r5, sl
  2af79e:	4690      	mov	r8, r2
  2af7a0:	e766      	b.n	2af670 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x5ec>
  2af7a2:	1c28      	adds	r0, r5, #0
  2af7a4:	9a0c      	ldr	r2, [sp, #48]
  2af7a6:	2301      	movs	r3, #1
  2af7a8:	f7f6 fc4e 	bl	2a6048 <_ZNSt6vectorI9AStarNode13GameAllocatorIS0_EE22_M_insert_overflow_auxEPS0_RKS0_RKSt12__false_typejb.clone.8>
  2af7ac:	e660      	b.n	2af470 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x3ec>
  2af7ae:	2418      	movs	r4, #24
  2af7b0:	2600      	movs	r6, #0
  2af7b2:	4690      	mov	r8, r2
  2af7b4:	3601      	adds	r6, #1
  2af7b6:	42b1      	cmp	r1, r6
  2af7b8:	d800      	bhi.n	2af7bc <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x738>
  2af7ba:	e4fc      	b.n	2af1b6 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x132>
  2af7bc:	4642      	mov	r2, r8
  2af7be:	5912      	ldr	r2, [r2, r4]
  2af7c0:	3418      	adds	r4, #24
  2af7c2:	4694      	mov	ip, r2
  2af7c4:	4560      	cmp	r0, ip
  2af7c6:	d1f5      	bne.n	2af7b4 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x730>
  2af7c8:	9b1b      	ldr	r3, [sp, #108]
  2af7ca:	46bb      	mov	fp, r7
  2af7cc:	469a      	mov	sl, r3
  2af7ce:	e66f      	b.n	2af4b0 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x42c>
  2af7d0:	686d      	ldr	r5, [r5, #4]
  2af7d2:	986f      	ldr	r0, [sp, #444]
  2af7d4:	46a9      	mov	r9, r5
  2af7d6:	e6c7      	b.n	2af568 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x4e4>
  2af7d8:	aaaaaaab 	.word	0xaaaaaaab
  2af7dc:	0aaaaaab 	.word	0x0aaaaaab
  2af7e0:	1fffffff 	.word	0x1fffffff
  2af7e4:	00001f88 	.word	0x00001f88
  2af7e8:	686b      	ldr	r3, [r5, #4]
  2af7ea:	986f      	ldr	r0, [sp, #444]
  2af7ec:	4283      	cmp	r3, r0
  2af7ee:	d00c      	beq.n	2af80a <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x786>
  2af7f0:	1c1a      	adds	r2, r3, #0
  2af7f2:	3a18      	subs	r2, #24
  2af7f4:	4911      	ldr	r1, [pc, #68]	(2af83c <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x7b8>)
  2af7f6:	1a12      	subs	r2, r2, r0
  2af7f8:	08d2      	lsrs	r2, r2, #3
  2af7fa:	4351      	muls	r1, r2
  2af7fc:	4a10      	ldr	r2, [pc, #64]	(2af840 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x7bc>)
  2af7fe:	4011      	ands	r1, r2
  2af800:	2218      	movs	r2, #24
  2af802:	4252      	negs	r2, r2
  2af804:	434a      	muls	r2, r1
  2af806:	3a18      	subs	r2, #24
  2af808:	189b      	adds	r3, r3, r2
  2af80a:	2b00      	cmp	r3, #0
  2af80c:	d002      	beq.n	2af814 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x790>
  2af80e:	2100      	movs	r1, #0
  2af810:	f7d1 fdd2 	bl	2813b8 <_Z10CustomFreePvi>
  2af814:	465e      	mov	r6, fp
  2af816:	6873      	ldr	r3, [r6, #4]
  2af818:	9872      	ldr	r0, [sp, #456]
  2af81a:	4283      	cmp	r3, r0
  2af81c:	d000      	beq.n	2af820 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x79c>
  2af81e:	e6bd      	b.n	2af59c <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x518>
  2af820:	e6c9      	b.n	2af5b6 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x532>
  2af822:	2318      	movs	r3, #24
  2af824:	425b      	negs	r3, r3
  2af826:	2718      	movs	r7, #24
  2af828:	4498      	add	r8, r3
  2af82a:	427f      	negs	r7, r7
  2af82c:	e720      	b.n	2af670 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x5ec>
  2af82e:	2301      	movs	r3, #1
  2af830:	1c28      	adds	r0, r5, #0
  2af832:	1c22      	adds	r2, r4, #0
  2af834:	f7f6 fc08 	bl	2a6048 <_ZNSt6vectorI9AStarNode13GameAllocatorIS0_EE22_M_insert_overflow_auxEPS0_RKS0_RKSt12__false_typejb.clone.8>
  2af838:	686b      	ldr	r3, [r5, #4]
  2af83a:	e4aa      	b.n	2af192 <_ZN16PhysicAttributes19ComputeShortestPathEiiN6glitch4core8vector3dIfEES3_f+0x10e>
  2af83c:	0aaaaaab 	.word	0x0aaaaaab
  2af840:	1fffffff 	.word	0x1fffffff
