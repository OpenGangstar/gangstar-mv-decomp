/* _ZN15TouchScreenBase10touchBeganERK7Point2DIsEl
 * TouchScreenBase::touchBegan(Point2D<short> const&, long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49609
 * Address: 0x003672fd  Size: 0x98
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49609
 * Status: analysis listing
 */

003672fc <_ZN15TouchScreenBase10touchBeganERK7Point2DIsEl>:
  3672fc:	b5f0      	push	{r4, r5, r6, r7, lr}
  3672fe:	4647      	mov	r7, r8
  367300:	b480      	push	{r7}
  367302:	4b22      	ldr	r3, [pc, #136]	(36738c <_ZN15TouchScreenBase10touchBeganERK7Point2DIsEl+0x90>)
  367304:	1c0e      	adds	r6, r1, #0
  367306:	4922      	ldr	r1, [pc, #136]	(367390 <_ZN15TouchScreenBase10touchBeganERK7Point2DIsEl+0x94>)
  367308:	447b      	add	r3, pc
  36730a:	1c04      	adds	r4, r0, #0
  36730c:	1859      	adds	r1, r3, r1
  36730e:	1c15      	adds	r5, r2, #0
  367310:	f7ff ff1a 	bl	367148 <_ZNK15TouchScreenBase6_traceEPKc>
  367314:	23ea      	movs	r3, #234
  367316:	005b      	lsls	r3, r3, #1
  367318:	58e2      	ldr	r2, [r4, r3]
  36731a:	42aa      	cmp	r2, r5
  36731c:	da01      	bge.n	367322 <_ZN15TouchScreenBase10touchBeganERK7Point2DIsEl+0x26>
  36731e:	1c6a      	adds	r2, r5, #1
  367320:	50e2      	str	r2, [r4, r3]
  367322:	00ea      	lsls	r2, r5, #3
  367324:	1b50      	subs	r0, r2, r5
  367326:	00c3      	lsls	r3, r0, #3
  367328:	18e3      	adds	r3, r4, r3
  36732a:	1c19      	adds	r1, r3, #0
  36732c:	3130      	adds	r1, #48
  36732e:	7909      	ldrb	r1, [r1, #4]
  367330:	2900      	cmp	r1, #0
  367332:	d10d      	bne.n	367350 <_ZN15TouchScreenBase10touchBeganERK7Point2DIsEl+0x54>
  367334:	88b7      	ldrh	r7, [r6, #4]
  367336:	3001      	adds	r0, #1
  367338:	00c0      	lsls	r0, r0, #3
  36733a:	46bc      	mov	ip, r7
  36733c:	88f7      	ldrh	r7, [r6, #6]
  36733e:	1820      	adds	r0, r4, r0
  367340:	6319      	str	r1, [r3, #48]
  367342:	46b8      	mov	r8, r7
  367344:	4667      	mov	r7, ip
  367346:	8087      	strh	r7, [r0, #4]
  367348:	2101      	movs	r1, #1
  36734a:	4647      	mov	r7, r8
  36734c:	80c7      	strh	r7, [r0, #6]
  36734e:	62d9      	str	r1, [r3, #44]
  367350:	1b55      	subs	r5, r2, r5
  367352:	00ed      	lsls	r5, r5, #3
  367354:	1965      	adds	r5, r4, r5
  367356:	1c2b      	adds	r3, r5, #0
  367358:	3310      	adds	r3, #16
  36735a:	8899      	ldrh	r1, [r3, #4]
  36735c:	1c2a      	adds	r2, r5, #0
  36735e:	3218      	adds	r2, #24
  367360:	8091      	strh	r1, [r2, #4]
  367362:	88d9      	ldrh	r1, [r3, #6]
  367364:	34c9      	adds	r4, #201
  367366:	34ff      	adds	r4, #255
  367368:	80d1      	strh	r1, [r2, #6]
  36736a:	88b2      	ldrh	r2, [r6, #4]
  36736c:	809a      	strh	r2, [r3, #4]
  36736e:	88f2      	ldrh	r2, [r6, #6]
  367370:	80da      	strh	r2, [r3, #6]
  367372:	1c2a      	adds	r2, r5, #0
  367374:	2301      	movs	r3, #1
  367376:	3228      	adds	r2, #40
  367378:	7013      	strb	r3, [r2, #0]
  36737a:	3208      	adds	r2, #8
  36737c:	7113      	strb	r3, [r2, #4]
  36737e:	6823      	ldr	r3, [r4, #0]
  367380:	6864      	ldr	r4, [r4, #4]
  367382:	622b      	str	r3, [r5, #32]
  367384:	626c      	str	r4, [r5, #36]
  367386:	bc04      	pop	{r2}
  367388:	4690      	mov	r8, r2
  36738a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36738c:	0030c87c 	.word	0x0030c87c
  367390:	fff51348 	.word	0xfff51348
