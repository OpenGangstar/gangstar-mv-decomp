/* _ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv
 * SCustomBatchCompileCallback::CreateStaticBodies(glitch::scene::ISceneNode*, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55935
 * Address: 0x00295131  Size: 0x5c0
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SCustomBatchCompileCallback
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55935
 * Status: analysis listing
 */

00295130 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv>:
  295130:	b5f0      	push	{r4, r5, r6, r7, lr}
  295132:	465f      	mov	r7, fp
  295134:	4656      	mov	r6, sl
  295136:	464d      	mov	r5, r9
  295138:	4644      	mov	r4, r8
  29513a:	b4f0      	push	{r4, r5, r6, r7}
  29513c:	4693      	mov	fp, r2
  29513e:	680a      	ldr	r2, [r1, #0]
  295140:	23b8      	movs	r3, #184
  295142:	b0c1      	sub	sp, #260
  295144:	1c0c      	adds	r4, r1, #0
  295146:	58d3      	ldr	r3, [r2, r3]
  295148:	1c08      	adds	r0, r1, #0
  29514a:	2100      	movs	r1, #0
  29514c:	4798      	blx	r3
  29514e:	6823      	ldr	r3, [r4, #0]
  295150:	1c20      	adds	r0, r4, #0
  295152:	2100      	movs	r1, #0
  295154:	6c9b      	ldr	r3, [r3, #72]
  295156:	4798      	blx	r3
  295158:	6822      	ldr	r2, [r4, #0]
  29515a:	23f8      	movs	r3, #248
  29515c:	a83f      	add	r0, sp, #252
  29515e:	58d3      	ldr	r3, [r2, r3]
  295160:	1c21      	adds	r1, r4, #0
  295162:	4798      	blx	r3
  295164:	993f      	ldr	r1, [sp, #252]
  295166:	2200      	movs	r2, #0
  295168:	a83e      	add	r0, sp, #248
  29516a:	680b      	ldr	r3, [r1, #0]
  29516c:	4e84      	ldr	r6, [pc, #528]	(295380 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x250>)
  29516e:	695b      	ldr	r3, [r3, #20]
  295170:	4798      	blx	r3
  295172:	9b3e      	ldr	r3, [sp, #248]
  295174:	447e      	add	r6, pc
  295176:	2200      	movs	r2, #0
  295178:	689b      	ldr	r3, [r3, #8]
  29517a:	933b      	str	r3, [sp, #236]
  29517c:	2b00      	cmp	r3, #0
  29517e:	d003      	beq.n	295188 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x58>
  295180:	681a      	ldr	r2, [r3, #0]
  295182:	3201      	adds	r2, #1
  295184:	601a      	str	r2, [r3, #0]
  295186:	9a3b      	ldr	r2, [sp, #236]
  295188:	a83b      	add	r0, sp, #236
  29518a:	6895      	ldr	r5, [r2, #8]
  29518c:	f7fa fd2e 	bl	28fbec <_ZN5boost13intrusive_ptrIKN6glitch5video14CVertexStreamsEED1Ev>
  295190:	983e      	ldr	r0, [sp, #248]
  295192:	2800      	cmp	r0, #0
  295194:	d001      	beq.n	29519a <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x6a>
  295196:	f7ec ffa9 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  29519a:	983f      	ldr	r0, [sp, #252]
  29519c:	2800      	cmp	r0, #0
  29519e:	d001      	beq.n	2951a4 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x74>
  2951a0:	f7ec ffa4 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2951a4:	2700      	movs	r7, #0
  2951a6:	2d04      	cmp	r5, #4
  2951a8:	d007      	beq.n	2951ba <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x8a>
  2951aa:	b041      	add	sp, #260
  2951ac:	1c38      	adds	r0, r7, #0
  2951ae:	bc3c      	pop	{r2, r3, r4, r5}
  2951b0:	4690      	mov	r8, r2
  2951b2:	4699      	mov	r9, r3
  2951b4:	46a2      	mov	sl, r4
  2951b6:	46ab      	mov	fp, r5
  2951b8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2951ba:	ad38      	add	r5, sp, #224
  2951bc:	1c21      	adds	r1, r4, #0
  2951be:	1c28      	adds	r0, r5, #0
  2951c0:	f154 f9ee 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  2951c4:	6823      	ldr	r3, [r4, #0]
  2951c6:	1c20      	adds	r0, r4, #0
  2951c8:	6b9b      	ldr	r3, [r3, #56]
  2951ca:	4798      	blx	r3
  2951cc:	466a      	mov	r2, sp
  2951ce:	32d4      	adds	r2, #212
  2951d0:	1c01      	adds	r1, r0, #0
  2951d2:	1c10      	adds	r0, r2, #0
  2951d4:	9208      	str	r2, [sp, #32]
  2951d6:	f7fa fd1b 	bl	28fc10 <_ZNK6glitch4core8CMatrix4IfE18getRotationDegreesEv>
  2951da:	9838      	ldr	r0, [sp, #224]
  2951dc:	4969      	ldr	r1, [pc, #420]	(295384 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x254>)
  2951de:	f7e9 ef6a 	blx	27f0b4 <_stack+0x1ff0b4>
  2951e2:	4968      	ldr	r1, [pc, #416]	(295384 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x254>)
  2951e4:	9012      	str	r0, [sp, #72]
  2951e6:	6868      	ldr	r0, [r5, #4]
  2951e8:	f7e9 ef64 	blx	27f0b4 <_stack+0x1ff0b4>
  2951ec:	9b08      	ldr	r3, [sp, #32]
  2951ee:	9011      	str	r0, [sp, #68]
  2951f0:	4965      	ldr	r1, [pc, #404]	(295388 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x258>)
  2951f2:	6898      	ldr	r0, [r3, #8]
  2951f4:	f7e9 efca 	blx	27f18c <_stack+0x1ff18c>
  2951f8:	9010      	str	r0, [sp, #64]
  2951fa:	6822      	ldr	r2, [r4, #0]
  2951fc:	23b8      	movs	r3, #184
  2951fe:	1c20      	adds	r0, r4, #0
  295200:	58d3      	ldr	r3, [r2, r3]
  295202:	2100      	movs	r1, #0
  295204:	4798      	blx	r3
  295206:	6822      	ldr	r2, [r4, #0]
  295208:	23f8      	movs	r3, #248
  29520a:	a83d      	add	r0, sp, #244
  29520c:	58d3      	ldr	r3, [r2, r3]
  29520e:	1c21      	adds	r1, r4, #0
  295210:	4798      	blx	r3
  295212:	993d      	ldr	r1, [sp, #244]
  295214:	a83c      	add	r0, sp, #240
  295216:	2200      	movs	r2, #0
  295218:	680b      	ldr	r3, [r1, #0]
  29521a:	695b      	ldr	r3, [r3, #20]
  29521c:	4798      	blx	r3
  29521e:	993c      	ldr	r1, [sp, #240]
  295220:	4689      	mov	r9, r1
  295222:	2900      	cmp	r1, #0
  295224:	d007      	beq.n	295236 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x106>
  295226:	684b      	ldr	r3, [r1, #4]
  295228:	3301      	adds	r3, #1
  29522a:	604b      	str	r3, [r1, #4]
  29522c:	983c      	ldr	r0, [sp, #240]
  29522e:	2800      	cmp	r0, #0
  295230:	d001      	beq.n	295236 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x106>
  295232:	f7ec ff5b 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  295236:	464a      	mov	r2, r9
  295238:	68d3      	ldr	r3, [r2, #12]
  29523a:	2500      	movs	r5, #0
  29523c:	68db      	ldr	r3, [r3, #12]
  29523e:	9314      	str	r3, [sp, #80]
  295240:	6913      	ldr	r3, [r2, #16]
  295242:	9313      	str	r3, [sp, #76]
  295244:	6893      	ldr	r3, [r2, #8]
  295246:	1c19      	adds	r1, r3, #0
  295248:	3114      	adds	r1, #20
  29524a:	910c      	str	r1, [sp, #48]
  29524c:	695b      	ldr	r3, [r3, #20]
  29524e:	68da      	ldr	r2, [r3, #12]
  295250:	684b      	ldr	r3, [r1, #4]
  295252:	4669      	mov	r1, sp
  295254:	3188      	adds	r1, #136
  295256:	18d3      	adds	r3, r2, r3
  295258:	9315      	str	r3, [sp, #84]
  29525a:	466b      	mov	r3, sp
  29525c:	aa32      	add	r2, sp, #200
  29525e:	3358      	adds	r3, #88
  295260:	4692      	mov	sl, r2
  295262:	6055      	str	r5, [r2, #4]
  295264:	6095      	str	r5, [r2, #8]
  295266:	9532      	str	r5, [sp, #200]
  295268:	930f      	str	r3, [sp, #60]
  29526a:	9106      	str	r1, [sp, #24]
  29526c:	1c0a      	adds	r2, r1, #0
  29526e:	601d      	str	r5, [r3, #0]
  295270:	605d      	str	r5, [r3, #4]
  295272:	609d      	str	r5, [r3, #8]
  295274:	330c      	adds	r3, #12
  295276:	429a      	cmp	r2, r3
  295278:	d1f9      	bne.n	29526e <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x13e>
  29527a:	6823      	ldr	r3, [r4, #0]
  29527c:	1c20      	adds	r0, r4, #0
  29527e:	6b5b      	ldr	r3, [r3, #52]
  295280:	4798      	blx	r3
  295282:	6887      	ldr	r7, [r0, #8]
  295284:	6940      	ldr	r0, [r0, #20]
  295286:	900a      	str	r0, [sp, #40]
  295288:	f7fa fb3c 	bl	28f904 <_ZN13Box2DUserInfo5AllocEv>
  29528c:	2200      	movs	r2, #0
  29528e:	465b      	mov	r3, fp
  295290:	4690      	mov	r8, r2
  295292:	9202      	str	r2, [sp, #8]
  295294:	9303      	str	r3, [sp, #12]
  295296:	1c3a      	adds	r2, r7, #0
  295298:	2100      	movs	r1, #0
  29529a:	9b0a      	ldr	r3, [sp, #40]
  29529c:	9007      	str	r0, [sp, #28]
  29529e:	9500      	str	r5, [sp, #0]
  2952a0:	9501      	str	r5, [sp, #4]
  2952a2:	9504      	str	r5, [sp, #16]
  2952a4:	9505      	str	r5, [sp, #20]
  2952a6:	f7f9 fa89 	bl	28e7bc <_ZN13Box2DUserInfoC1EP11LevelObjectffffbPvff>
  2952aa:	4938      	ldr	r1, [pc, #224]	(29538c <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x25c>)
  2952ac:	4a38      	ldr	r2, [pc, #224]	(295390 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x260>)
  2952ae:	2300      	movs	r3, #0
  2952b0:	468b      	mov	fp, r1
  2952b2:	2080      	movs	r0, #128
  2952b4:	1871      	adds	r1, r6, r1
  2952b6:	910a      	str	r1, [sp, #40]
  2952b8:	f7ec f932 	bl	281520 <_Z11CustomAllocjPKcii>
  2952bc:	1c07      	adds	r7, r0, #0
  2952be:	f7fc f901 	bl	2914c4 <_ZNSt6vectorIP6b2Body13GameAllocatorIS1_EEC1Ej.clone.11>
  2952c2:	2334      	movs	r3, #52
  2952c4:	2201      	movs	r2, #1
  2952c6:	54fa      	strb	r2, [r7, r3]
  2952c8:	4641      	mov	r1, r8
  2952ca:	2335      	movs	r3, #53
  2952cc:	54f9      	strb	r1, [r7, r3]
  2952ce:	2336      	movs	r3, #54
  2952d0:	54f9      	strb	r1, [r7, r3]
  2952d2:	4642      	mov	r2, r8
  2952d4:	2337      	movs	r3, #55
  2952d6:	613d      	str	r5, [r7, #16]
  2952d8:	617d      	str	r5, [r7, #20]
  2952da:	60fd      	str	r5, [r7, #12]
  2952dc:	61bd      	str	r5, [r7, #24]
  2952de:	62fd      	str	r5, [r7, #44]
  2952e0:	633d      	str	r5, [r7, #48]
  2952e2:	54f9      	strb	r1, [r7, r3]
  2952e4:	63ba      	str	r2, [r7, #56]
  2952e6:	9b10      	ldr	r3, [sp, #64]
  2952e8:	1c20      	adds	r0, r4, #0
  2952ea:	62bb      	str	r3, [r7, #40]
  2952ec:	9911      	ldr	r1, [sp, #68]
  2952ee:	6279      	str	r1, [r7, #36]
  2952f0:	9a12      	ldr	r2, [sp, #72]
  2952f2:	623a      	str	r2, [r7, #32]
  2952f4:	9b07      	ldr	r3, [sp, #28]
  2952f6:	61fb      	str	r3, [r7, #28]
  2952f8:	6823      	ldr	r3, [r4, #0]
  2952fa:	6d5b      	ldr	r3, [r3, #84]
  2952fc:	4798      	blx	r3
  2952fe:	4925      	ldr	r1, [pc, #148]	(295394 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x264>)
  295300:	1871      	adds	r1, r6, r1
  295302:	f7e9 ee84 	blx	27f00c <_stack+0x1ff00c>
  295306:	2800      	cmp	r0, #0
  295308:	d04c      	beq.n	2953a4 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x274>
  29530a:	465a      	mov	r2, fp
  29530c:	18b1      	adds	r1, r6, r2
  29530e:	2301      	movs	r3, #1
  295310:	4a21      	ldr	r2, [pc, #132]	(295398 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x268>)
  295312:	202c      	movs	r0, #44
  295314:	f7ec f904 	bl	281520 <_Z11CustomAllocjPKcii>
  295318:	2101      	movs	r1, #1
  29531a:	1c04      	adds	r4, r0, #0
  29531c:	4249      	negs	r1, r1
  29531e:	83a1      	strh	r1, [r4, #28]
  295320:	2100      	movs	r1, #0
  295322:	7621      	strb	r1, [r4, #24]
  295324:	491d      	ldr	r1, [pc, #116]	(29539c <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x26c>)
  295326:	4b1e      	ldr	r3, [pc, #120]	(2953a0 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x270>)
  295328:	2200      	movs	r2, #0
  29532a:	5871      	ldr	r1, [r6, r1]
  29532c:	6082      	str	r2, [r0, #8]
  29532e:	60c3      	str	r3, [r0, #12]
  295330:	83e2      	strh	r2, [r4, #30]
  295332:	6062      	str	r2, [r4, #4]
  295334:	2300      	movs	r3, #0
  295336:	22fe      	movs	r2, #254
  295338:	6103      	str	r3, [r0, #16]
  29533a:	6143      	str	r3, [r0, #20]
  29533c:	3108      	adds	r1, #8
  29533e:	2001      	movs	r0, #1
  295340:	0592      	lsls	r2, r2, #22
  295342:	8360      	strh	r0, [r4, #26]
  295344:	6263      	str	r3, [r4, #36]
  295346:	6223      	str	r3, [r4, #32]
  295348:	6021      	str	r1, [r4, #0]
  29534a:	62a2      	str	r2, [r4, #40]
  29534c:	9915      	ldr	r1, [sp, #84]
  29534e:	680a      	ldr	r2, [r1, #0]
  295350:	9222      	str	r2, [sp, #136]
  295352:	684a      	ldr	r2, [r1, #4]
  295354:	9906      	ldr	r1, [sp, #24]
  295356:	604a      	str	r2, [r1, #4]
  295358:	608b      	str	r3, [r1, #8]
  29535a:	1c08      	adds	r0, r1, #0
  29535c:	f7fa fdc6 	bl	28feec <_ZNK6glitch4core8vector3dIfE9getLengthEv>
  295360:	4908      	ldr	r1, [pc, #32]	(295384 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x254>)
  295362:	f7e9 eea8 	blx	27f0b4 <_stack+0x1ff0b4>
  295366:	62a0      	str	r0, [r4, #40]
  295368:	63bc      	str	r4, [r7, #56]
  29536a:	4648      	mov	r0, r9
  29536c:	f7ec febe 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  295370:	983d      	ldr	r0, [sp, #244]
  295372:	2800      	cmp	r0, #0
  295374:	d100      	bne.n	295378 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x248>
  295376:	e718      	b.n	2951aa <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x7a>
  295378:	f7ec feb8 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  29537c:	e715      	b.n	2951aa <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x7a>
  29537e:	46c0      	nop			(mov r8, r8)
  295380:	003dea10 	.word	0x003dea10
  295384:	42c80000 	.word	0x42c80000
  295388:	3c8efa35 	.word	0x3c8efa35
  29538c:	fff44804 	.word	0xfff44804
  295390:	0000114f 	.word	0x0000114f
  295394:	fff44980 	.word	0xfff44980
  295398:	00001157 	.word	0x00001157
  29539c:	00002cec 	.word	0x00002cec
  2953a0:	3e4ccccd 	.word	0x3e4ccccd
  2953a4:	6823      	ldr	r3, [r4, #0]
  2953a6:	1c20      	adds	r0, r4, #0
  2953a8:	6d5b      	ldr	r3, [r3, #84]
  2953aa:	4798      	blx	r3
  2953ac:	49ca      	ldr	r1, [pc, #808]	(2956d8 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x5a8>)
  2953ae:	1871      	adds	r1, r6, r1
  2953b0:	f7e9 ee2c 	blx	27f00c <_stack+0x1ff00c>
  2953b4:	4680      	mov	r8, r0
  2953b6:	2800      	cmp	r0, #0
  2953b8:	d1a7      	bne.n	29530a <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x1da>
  2953ba:	990a      	ldr	r1, [sp, #40]
  2953bc:	4ac7      	ldr	r2, [pc, #796]	(2956dc <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x5ac>)
  2953be:	2301      	movs	r3, #1
  2953c0:	2044      	movs	r0, #68
  2953c2:	f7ec f8ad 	bl	281520 <_Z11CustomAllocjPKcii>
  2953c6:	4642      	mov	r2, r8
  2953c8:	9007      	str	r0, [sp, #28]
  2953ca:	6082      	str	r2, [r0, #8]
  2953cc:	9907      	ldr	r1, [sp, #28]
  2953ce:	4ac4      	ldr	r2, [pc, #784]	(2956e0 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x5b0>)
  2953d0:	2301      	movs	r3, #1
  2953d2:	610d      	str	r5, [r1, #16]
  2953d4:	60ca      	str	r2, [r1, #12]
  2953d6:	614d      	str	r5, [r1, #20]
  2953d8:	9a07      	ldr	r2, [sp, #28]
  2953da:	2101      	movs	r1, #1
  2953dc:	425b      	negs	r3, r3
  2953de:	8351      	strh	r1, [r2, #26]
  2953e0:	9a07      	ldr	r2, [sp, #28]
  2953e2:	4641      	mov	r1, r8
  2953e4:	8393      	strh	r3, [r2, #28]
  2953e6:	9b07      	ldr	r3, [sp, #28]
  2953e8:	83d9      	strh	r1, [r3, #30]
  2953ea:	9a07      	ldr	r2, [sp, #28]
  2953ec:	2300      	movs	r3, #0
  2953ee:	4641      	mov	r1, r8
  2953f0:	7613      	strb	r3, [r2, #24]
  2953f2:	4bbc      	ldr	r3, [pc, #752]	(2956e4 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x5b4>)
  2953f4:	6411      	str	r1, [r2, #64]
  2953f6:	4649      	mov	r1, r9
  2953f8:	58f3      	ldr	r3, [r6, r3]
  2953fa:	3308      	adds	r3, #8
  2953fc:	6013      	str	r3, [r2, #0]
  2953fe:	2301      	movs	r3, #1
  295400:	6053      	str	r3, [r2, #4]
  295402:	910a      	str	r1, [sp, #40]
  295404:	9915      	ldr	r1, [sp, #84]
  295406:	9a0f      	ldr	r2, [sp, #60]
  295408:	2300      	movs	r3, #0
  29540a:	4689      	mov	r9, r1
  29540c:	990c      	ldr	r1, [sp, #48]
  29540e:	9710      	str	r7, [sp, #64]
  295410:	1c17      	adds	r7, r2, #0
  295412:	4652      	mov	r2, sl
  295414:	469b      	mov	fp, r3
  295416:	9211      	str	r2, [sp, #68]
  295418:	468a      	mov	sl, r1
  29541a:	6823      	ldr	r3, [r4, #0]
  29541c:	1c20      	adds	r0, r4, #0
  29541e:	6b9b      	ldr	r3, [r3, #56]
  295420:	4798      	blx	r3
  295422:	4651      	mov	r1, sl
  295424:	89ce      	ldrh	r6, [r1, #14]
  295426:	2203      	movs	r2, #3
  295428:	465b      	mov	r3, fp
  29542a:	4013      	ands	r3, r2
  29542c:	435e      	muls	r6, r3
  29542e:	1c05      	adds	r5, r0, #0
  295430:	444e      	add	r6, r9
  295432:	6829      	ldr	r1, [r5, #0]
  295434:	6830      	ldr	r0, [r6, #0]
  295436:	f7e9 eeaa 	blx	27f18c <_stack+0x1ff18c>
  29543a:	6929      	ldr	r1, [r5, #16]
  29543c:	4680      	mov	r8, r0
  29543e:	6870      	ldr	r0, [r6, #4]
  295440:	f7e9 eea4 	blx	27f18c <_stack+0x1ff18c>
  295444:	1c01      	adds	r1, r0, #0
  295446:	4640      	mov	r0, r8
  295448:	f7e9 edc8 	blx	27efdc <_stack+0x1fefdc>
  29544c:	6a29      	ldr	r1, [r5, #32]
  29544e:	4680      	mov	r8, r0
  295450:	68b0      	ldr	r0, [r6, #8]
  295452:	f7e9 ee9c 	blx	27f18c <_stack+0x1ff18c>
  295456:	1c01      	adds	r1, r0, #0
  295458:	4640      	mov	r0, r8
  29545a:	f7e9 edc0 	blx	27efdc <_stack+0x1fefdc>
  29545e:	6038      	str	r0, [r7, #0]
  295460:	6869      	ldr	r1, [r5, #4]
  295462:	6830      	ldr	r0, [r6, #0]
  295464:	f7e9 ee92 	blx	27f18c <_stack+0x1ff18c>
  295468:	6969      	ldr	r1, [r5, #20]
  29546a:	4680      	mov	r8, r0
  29546c:	6870      	ldr	r0, [r6, #4]
  29546e:	f7e9 ee8e 	blx	27f18c <_stack+0x1ff18c>
  295472:	1c01      	adds	r1, r0, #0
  295474:	4640      	mov	r0, r8
  295476:	f7e9 edb2 	blx	27efdc <_stack+0x1fefdc>
  29547a:	6a69      	ldr	r1, [r5, #36]
  29547c:	4680      	mov	r8, r0
  29547e:	68b0      	ldr	r0, [r6, #8]
  295480:	f7e9 ee84 	blx	27f18c <_stack+0x1ff18c>
  295484:	1c01      	adds	r1, r0, #0
  295486:	4640      	mov	r0, r8
  295488:	f7e9 eda8 	blx	27efdc <_stack+0x1fefdc>
  29548c:	6078      	str	r0, [r7, #4]
  29548e:	68a9      	ldr	r1, [r5, #8]
  295490:	6830      	ldr	r0, [r6, #0]
  295492:	f7e9 ee7c 	blx	27f18c <_stack+0x1ff18c>
  295496:	69a9      	ldr	r1, [r5, #24]
  295498:	4680      	mov	r8, r0
  29549a:	6870      	ldr	r0, [r6, #4]
  29549c:	f7e9 ee76 	blx	27f18c <_stack+0x1ff18c>
  2954a0:	1c01      	adds	r1, r0, #0
  2954a2:	4640      	mov	r0, r8
  2954a4:	f7e9 ed9a 	blx	27efdc <_stack+0x1fefdc>
  2954a8:	6aa9      	ldr	r1, [r5, #40]
  2954aa:	4680      	mov	r8, r0
  2954ac:	68b0      	ldr	r0, [r6, #8]
  2954ae:	f7e9 ee6e 	blx	27f18c <_stack+0x1ff18c>
  2954b2:	1c01      	adds	r1, r0, #0
  2954b4:	4640      	mov	r0, r8
  2954b6:	f7e9 ed92 	blx	27efdc <_stack+0x1fefdc>
  2954ba:	2201      	movs	r2, #1
  2954bc:	4493      	add	fp, r2
  2954be:	465b      	mov	r3, fp
  2954c0:	60b8      	str	r0, [r7, #8]
  2954c2:	370c      	adds	r7, #12
  2954c4:	2b03      	cmp	r3, #3
  2954c6:	d9a8      	bls.n	29541a <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x2ea>
  2954c8:	9b08      	ldr	r3, [sp, #32]
  2954ca:	990a      	ldr	r1, [sp, #40]
  2954cc:	9a11      	ldr	r2, [sp, #68]
  2954ce:	6898      	ldr	r0, [r3, #8]
  2954d0:	4689      	mov	r9, r1
  2954d2:	4985      	ldr	r1, [pc, #532]	(2956e8 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x5b8>)
  2954d4:	4692      	mov	sl, r2
  2954d6:	f7e9 ee5a 	blx	27f18c <_stack+0x1ff18c>
  2954da:	f7e9 ec00 	blx	27ecdc <_stack+0x1fecdc>
  2954de:	4b7b      	ldr	r3, [pc, #492]	(2956cc <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x59c>)
  2954e0:	4a79      	ldr	r2, [pc, #484]	(2956c8 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x598>)
  2954e2:	f7e9 ece6 	blx	27eeb0 <_stack+0x1feeb0>
  2954e6:	1c04      	adds	r4, r0, #0
  2954e8:	1c0d      	adds	r5, r1, #0
  2954ea:	f7e9 e87a 	blx	27e5e0 <_stack+0x1fe5e0>
  2954ee:	900a      	str	r0, [sp, #40]
  2954f0:	910b      	str	r1, [sp, #44]
  2954f2:	1c20      	adds	r0, r4, #0
  2954f4:	1c29      	adds	r1, r5, #0
  2954f6:	f7e9 e8ec 	blx	27e6d0 <_stack+0x1fe6d0>
  2954fa:	4a75      	ldr	r2, [pc, #468]	(2956d0 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x5a0>)
  2954fc:	4b75      	ldr	r3, [pc, #468]	(2956d4 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x5a4>)
  2954fe:	900c      	str	r0, [sp, #48]
  295500:	910d      	str	r1, [sp, #52]
  295502:	f7e9 ecd6 	blx	27eeb0 <_stack+0x1feeb0>
  295506:	4a72      	ldr	r2, [pc, #456]	(2956d0 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x5a0>)
  295508:	4b72      	ldr	r3, [pc, #456]	(2956d4 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x5a4>)
  29550a:	1c04      	adds	r4, r0, #0
  29550c:	1c0d      	adds	r5, r1, #0
  29550e:	980a      	ldr	r0, [sp, #40]
  295510:	990b      	ldr	r1, [sp, #44]
  295512:	f7e9 ecce 	blx	27eeb0 <_stack+0x1feeb0>
  295516:	9008      	str	r0, [sp, #32]
  295518:	9109      	str	r1, [sp, #36]
  29551a:	9a08      	ldr	r2, [sp, #32]
  29551c:	9b09      	ldr	r3, [sp, #36]
  29551e:	1c20      	adds	r0, r4, #0
  295520:	1c29      	adds	r1, r5, #0
  295522:	f7e9 ea7a 	blx	27ea18 <_stack+0x1fea18>
  295526:	f7e9 eb3e 	blx	27eba4 <_stack+0x1feba4>
  29552a:	9a08      	ldr	r2, [sp, #32]
  29552c:	9b09      	ldr	r3, [sp, #36]
  29552e:	9022      	str	r0, [sp, #136]
  295530:	1c29      	adds	r1, r5, #0
  295532:	1c20      	adds	r0, r4, #0
  295534:	f7e9 ed16 	blx	27ef64 <_stack+0x1fef64>
  295538:	f7e9 eb34 	blx	27eba4 <_stack+0x1feba4>
  29553c:	4a64      	ldr	r2, [pc, #400]	(2956d0 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x5a0>)
  29553e:	4b65      	ldr	r3, [pc, #404]	(2956d4 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x5a4>)
  295540:	9906      	ldr	r1, [sp, #24]
  295542:	9f10      	ldr	r7, [sp, #64]
  295544:	6048      	str	r0, [r1, #4]
  295546:	1c20      	adds	r0, r4, #0
  295548:	1c29      	adds	r1, r5, #0
  29554a:	f7e9 ecb2 	blx	27eeb0 <_stack+0x1feeb0>
  29554e:	1c02      	adds	r2, r0, #0
  295550:	1c0b      	adds	r3, r1, #0
  295552:	980a      	ldr	r0, [sp, #40]
  295554:	990b      	ldr	r1, [sp, #44]
  295556:	f7e9 ea60 	blx	27ea18 <_stack+0x1fea18>
  29555a:	f7e9 eb24 	blx	27eba4 <_stack+0x1feba4>
  29555e:	9a06      	ldr	r2, [sp, #24]
  295560:	6090      	str	r0, [r2, #8]
  295562:	4a5b      	ldr	r2, [pc, #364]	(2956d0 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x5a0>)
  295564:	4b5b      	ldr	r3, [pc, #364]	(2956d4 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x5a4>)
  295566:	9808      	ldr	r0, [sp, #32]
  295568:	9909      	ldr	r1, [sp, #36]
  29556a:	f7e9 eca2 	blx	27eeb0 <_stack+0x1feeb0>
  29556e:	1c02      	adds	r2, r0, #0
  295570:	1c0b      	adds	r3, r1, #0
  295572:	980c      	ldr	r0, [sp, #48]
  295574:	990d      	ldr	r1, [sp, #52]
  295576:	f7e9 ecf6 	blx	27ef64 <_stack+0x1fef64>
  29557a:	f7e9 eb14 	blx	27eba4 <_stack+0x1feba4>
  29557e:	9b06      	ldr	r3, [sp, #24]
  295580:	60d8      	str	r0, [r3, #12]
  295582:	1c18      	adds	r0, r3, #0
  295584:	f7fa fc28 	bl	28fdd8 <_ZN6glitch4core10quaternion9normalizeEv>
  295588:	9a13      	ldr	r2, [sp, #76]
  29558a:	9914      	ldr	r1, [sp, #80]
  29558c:	188b      	adds	r3, r1, r2
  29558e:	88da      	ldrh	r2, [r3, #6]
  295590:	2a00      	cmp	r2, #0
  295592:	d147      	bne.n	295624 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x4f4>
  295594:	2103      	movs	r1, #3
  295596:	9c07      	ldr	r4, [sp, #28]
  295598:	468b      	mov	fp, r1
  29559a:	990f      	ldr	r1, [sp, #60]
  29559c:	ae2f      	add	r6, sp, #188
  29559e:	464a      	mov	r2, r9
  2955a0:	ab2c      	add	r3, sp, #176
  2955a2:	46b9      	mov	r9, r7
  2955a4:	2500      	movs	r5, #0
  2955a6:	1c37      	adds	r7, r6, #0
  2955a8:	4698      	mov	r8, r3
  2955aa:	1c26      	adds	r6, r4, #0
  2955ac:	9208      	str	r2, [sp, #32]
  2955ae:	4654      	mov	r4, sl
  2955b0:	468a      	mov	sl, r1
  2955b2:	465b      	mov	r3, fp
  2955b4:	402b      	ands	r3, r5
  2955b6:	005a      	lsls	r2, r3, #1
  2955b8:	18d3      	adds	r3, r2, r3
  2955ba:	009b      	lsls	r3, r3, #2
  2955bc:	4651      	mov	r1, sl
  2955be:	585a      	ldr	r2, [r3, r1]
  2955c0:	4453      	add	r3, sl
  2955c2:	1c38      	adds	r0, r7, #0
  2955c4:	6022      	str	r2, [r4, #0]
  2955c6:	685a      	ldr	r2, [r3, #4]
  2955c8:	689b      	ldr	r3, [r3, #8]
  2955ca:	9906      	ldr	r1, [sp, #24]
  2955cc:	6062      	str	r2, [r4, #4]
  2955ce:	60a3      	str	r3, [r4, #8]
  2955d0:	1c22      	adds	r2, r4, #0
  2955d2:	f7f8 ffb7 	bl	28e544 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  2955d6:	6838      	ldr	r0, [r7, #0]
  2955d8:	4944      	ldr	r1, [pc, #272]	(2956ec <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x5bc>)
  2955da:	f7e9 ed6c 	blx	27f0b4 <_stack+0x1ff0b4>
  2955de:	6230      	str	r0, [r6, #32]
  2955e0:	9906      	ldr	r1, [sp, #24]
  2955e2:	4640      	mov	r0, r8
  2955e4:	1c22      	adds	r2, r4, #0
  2955e6:	f7f8 ffad 	bl	28e544 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  2955ea:	4642      	mov	r2, r8
  2955ec:	6850      	ldr	r0, [r2, #4]
  2955ee:	493f      	ldr	r1, [pc, #252]	(2956ec <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x5bc>)
  2955f0:	f7e9 ed60 	blx	27f0b4 <_stack+0x1ff0b4>
  2955f4:	3501      	adds	r5, #1
  2955f6:	6270      	str	r0, [r6, #36]
  2955f8:	3608      	adds	r6, #8
  2955fa:	2d03      	cmp	r5, #3
  2955fc:	d9d9      	bls.n	2955b2 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x482>
  2955fe:	9b08      	ldr	r3, [sp, #32]
  295600:	9907      	ldr	r1, [sp, #28]
  295602:	464f      	mov	r7, r9
  295604:	4699      	mov	r9, r3
  295606:	2304      	movs	r3, #4
  295608:	640b      	str	r3, [r1, #64]
  29560a:	23fe      	movs	r3, #254
  29560c:	059b      	lsls	r3, r3, #22
  29560e:	614b      	str	r3, [r1, #20]
  295610:	2300      	movs	r3, #0
  295612:	610b      	str	r3, [r1, #16]
  295614:	9a07      	ldr	r2, [sp, #28]
  295616:	2301      	movs	r3, #1
  295618:	8353      	strh	r3, [r2, #26]
  29561a:	9907      	ldr	r1, [sp, #28]
  29561c:	425b      	negs	r3, r3
  29561e:	838b      	strh	r3, [r1, #28]
  295620:	63b9      	str	r1, [r7, #56]
  295622:	e6a2      	b.n	29536a <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x23a>
  295624:	891a      	ldrh	r2, [r3, #8]
  295626:	2a00      	cmp	r2, #0
  295628:	d0b4      	beq.n	295594 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x464>
  29562a:	895b      	ldrh	r3, [r3, #10]
  29562c:	2b00      	cmp	r3, #0
  29562e:	d0b1      	beq.n	295594 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x464>
  295630:	464b      	mov	r3, r9
  295632:	2203      	movs	r2, #3
  295634:	2500      	movs	r5, #0
  295636:	ae29      	add	r6, sp, #164
  295638:	4693      	mov	fp, r2
  29563a:	9308      	str	r3, [sp, #32]
  29563c:	4653      	mov	r3, sl
  29563e:	46b0      	mov	r8, r6
  295640:	1c2e      	adds	r6, r5, #0
  295642:	1c1d      	adds	r5, r3, #0
  295644:	465b      	mov	r3, fp
  295646:	a926      	add	r1, sp, #152
  295648:	4033      	ands	r3, r6
  29564a:	46b9      	mov	r9, r7
  29564c:	9c07      	ldr	r4, [sp, #28]
  29564e:	468a      	mov	sl, r1
  295650:	9f0f      	ldr	r7, [sp, #60]
  295652:	2b02      	cmp	r3, #2
  295654:	d029      	beq.n	2956aa <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x57a>
  295656:	2b03      	cmp	r3, #3
  295658:	d02e      	beq.n	2956b8 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x588>
  29565a:	005a      	lsls	r2, r3, #1
  29565c:	18d3      	adds	r3, r2, r3
  29565e:	009b      	lsls	r3, r3, #2
  295660:	59da      	ldr	r2, [r3, r7]
  295662:	18fb      	adds	r3, r7, r3
  295664:	602a      	str	r2, [r5, #0]
  295666:	685a      	ldr	r2, [r3, #4]
  295668:	689b      	ldr	r3, [r3, #8]
  29566a:	606a      	str	r2, [r5, #4]
  29566c:	60ab      	str	r3, [r5, #8]
  29566e:	1c2a      	adds	r2, r5, #0
  295670:	4640      	mov	r0, r8
  295672:	9906      	ldr	r1, [sp, #24]
  295674:	f7f8 ff66 	bl	28e544 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  295678:	4641      	mov	r1, r8
  29567a:	6808      	ldr	r0, [r1, #0]
  29567c:	491b      	ldr	r1, [pc, #108]	(2956ec <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x5bc>)
  29567e:	f7e9 ed1a 	blx	27f0b4 <_stack+0x1ff0b4>
  295682:	6220      	str	r0, [r4, #32]
  295684:	9906      	ldr	r1, [sp, #24]
  295686:	4650      	mov	r0, sl
  295688:	1c2a      	adds	r2, r5, #0
  29568a:	f7f8 ff5b 	bl	28e544 <_ZNK6glitch4core10quaternionmlERKNS0_8vector3dIfEE>
  29568e:	4652      	mov	r2, sl
  295690:	6850      	ldr	r0, [r2, #4]
  295692:	4916      	ldr	r1, [pc, #88]	(2956ec <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x5bc>)
  295694:	f7e9 ed0e 	blx	27f0b4 <_stack+0x1ff0b4>
  295698:	3601      	adds	r6, #1
  29569a:	6260      	str	r0, [r4, #36]
  29569c:	3408      	adds	r4, #8
  29569e:	2e03      	cmp	r6, #3
  2956a0:	d8ad      	bhi.n	2955fe <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x4ce>
  2956a2:	465b      	mov	r3, fp
  2956a4:	4033      	ands	r3, r6
  2956a6:	2b02      	cmp	r3, #2
  2956a8:	d1d5      	bne.n	295656 <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x526>
  2956aa:	6a7b      	ldr	r3, [r7, #36]
  2956ac:	602b      	str	r3, [r5, #0]
  2956ae:	6abb      	ldr	r3, [r7, #40]
  2956b0:	606b      	str	r3, [r5, #4]
  2956b2:	6afb      	ldr	r3, [r7, #44]
  2956b4:	60ab      	str	r3, [r5, #8]
  2956b6:	e7da      	b.n	29566e <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x53e>
  2956b8:	69bb      	ldr	r3, [r7, #24]
  2956ba:	602b      	str	r3, [r5, #0]
  2956bc:	69fb      	ldr	r3, [r7, #28]
  2956be:	606b      	str	r3, [r5, #4]
  2956c0:	6a3b      	ldr	r3, [r7, #32]
  2956c2:	60ab      	str	r3, [r5, #8]
  2956c4:	e7d3      	b.n	29566e <_ZN27SCustomBatchCompileCallback18CreateStaticBodiesEPN6glitch5scene10ISceneNodeEPv+0x53e>
  2956c6:	46c0      	nop			(mov r8, r8)
  2956c8:	00000000 	.word	0x00000000
  2956cc:	3fe00000 	.word	0x3fe00000
  2956d0:	00000000 	.word	0x00000000
  2956d4:	00000000 	.word	0x00000000
  2956d8:	fff44988 	.word	0xfff44988
  2956dc:	0000115b 	.word	0x0000115b
  2956e0:	3e4ccccd 	.word	0x3e4ccccd
  2956e4:	000035ac 	.word	0x000035ac
  2956e8:	3c8efa35 	.word	0x3c8efa35
  2956ec:	42c80000 	.word	0x42c80000
