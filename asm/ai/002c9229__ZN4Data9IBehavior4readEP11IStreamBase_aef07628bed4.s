/* _ZN4Data9IBehavior4readEP11IStreamBase
 * Data::IBehavior::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52460
 * Address: 0x002c9229  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: explicit Data record responsibility:IBehavior:Data::IBehavior
 * Source file candidate: BehaviorManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52460
 * Status: analysis listing
 */

002c9228 <_ZN4Data9IBehavior4readEP11IStreamBase>:
  2c9228:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c922a:	4647      	mov	r7, r8
  2c922c:	b480      	push	{r7}
  2c922e:	1d03      	adds	r3, r0, #4
  2c9230:	b082      	sub	sp, #8
  2c9232:	1c04      	adds	r4, r0, #0
  2c9234:	1c0e      	adds	r6, r1, #0
  2c9236:	1c08      	adds	r0, r1, #0
  2c9238:	1c19      	adds	r1, r3, #0
  2c923a:	4698      	mov	r8, r3
  2c923c:	f7ff ff10 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2c9240:	2301      	movs	r3, #1
  2c9242:	9301      	str	r3, [sp, #4]
  2c9244:	af01      	add	r7, sp, #4
  2c9246:	4d27      	ldr	r5, [pc, #156]	(2c92e4 <_ZN4Data9IBehavior4readEP11IStreamBase+0xbc>)
  2c9248:	783b      	ldrb	r3, [r7, #0]
  2c924a:	447d      	add	r5, pc
  2c924c:	2b00      	cmp	r3, #0
  2c924e:	d10f      	bne.n	2c9270 <_ZN4Data9IBehavior4readEP11IStreamBase+0x48>
  2c9250:	4643      	mov	r3, r8
  2c9252:	1de2      	adds	r2, r4, #7
  2c9254:	7810      	ldrb	r0, [r2, #0]
  2c9256:	7819      	ldrb	r1, [r3, #0]
  2c9258:	4041      	eors	r1, r0
  2c925a:	7019      	strb	r1, [r3, #0]
  2c925c:	7810      	ldrb	r0, [r2, #0]
  2c925e:	4041      	eors	r1, r0
  2c9260:	7011      	strb	r1, [r2, #0]
  2c9262:	7818      	ldrb	r0, [r3, #0]
  2c9264:	3a01      	subs	r2, #1
  2c9266:	4041      	eors	r1, r0
  2c9268:	7019      	strb	r1, [r3, #0]
  2c926a:	3301      	adds	r3, #1
  2c926c:	4293      	cmp	r3, r2
  2c926e:	d3f1      	bcc.n	2c9254 <_ZN4Data9IBehavior4readEP11IStreamBase+0x2c>
  2c9270:	2308      	movs	r3, #8
  2c9272:	191b      	adds	r3, r3, r4
  2c9274:	1c19      	adds	r1, r3, #0
  2c9276:	1c30      	adds	r0, r6, #0
  2c9278:	4698      	mov	r8, r3
  2c927a:	f7ff fef9 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  2c927e:	2301      	movs	r3, #1
  2c9280:	9301      	str	r3, [sp, #4]
  2c9282:	783b      	ldrb	r3, [r7, #0]
  2c9284:	2b00      	cmp	r3, #0
  2c9286:	d110      	bne.n	2c92aa <_ZN4Data9IBehavior4readEP11IStreamBase+0x82>
  2c9288:	1c22      	adds	r2, r4, #0
  2c928a:	4643      	mov	r3, r8
  2c928c:	320b      	adds	r2, #11
  2c928e:	7810      	ldrb	r0, [r2, #0]
  2c9290:	7819      	ldrb	r1, [r3, #0]
  2c9292:	4041      	eors	r1, r0
  2c9294:	7019      	strb	r1, [r3, #0]
  2c9296:	7810      	ldrb	r0, [r2, #0]
  2c9298:	4041      	eors	r1, r0
  2c929a:	7011      	strb	r1, [r2, #0]
  2c929c:	7818      	ldrb	r0, [r3, #0]
  2c929e:	3a01      	subs	r2, #1
  2c92a0:	4041      	eors	r1, r0
  2c92a2:	7019      	strb	r1, [r3, #0]
  2c92a4:	3301      	adds	r3, #1
  2c92a6:	4293      	cmp	r3, r2
  2c92a8:	d3f1      	bcc.n	2c928e <_ZN4Data9IBehavior4readEP11IStreamBase+0x66>
  2c92aa:	68e0      	ldr	r0, [r4, #12]
  2c92ac:	2800      	cmp	r0, #0
  2c92ae:	d001      	beq.n	2c92b4 <_ZN4Data9IBehavior4readEP11IStreamBase+0x8c>
  2c92b0:	f7b8 f8b2 	bl	281418 <_ZdaPv>
  2c92b4:	68a0      	ldr	r0, [r4, #8]
  2c92b6:	490c      	ldr	r1, [pc, #48]	(2c92e8 <_ZN4Data9IBehavior4readEP11IStreamBase+0xc0>)
  2c92b8:	2238      	movs	r2, #56
  2c92ba:	2302      	movs	r3, #2
  2c92bc:	1869      	adds	r1, r5, r1
  2c92be:	3001      	adds	r0, #1
  2c92c0:	f7b8 f92e 	bl	281520 <_Z11CustomAllocjPKcii>
  2c92c4:	68a2      	ldr	r2, [r4, #8]
  2c92c6:	1c01      	adds	r1, r0, #0
  2c92c8:	60e0      	str	r0, [r4, #12]
  2c92ca:	2300      	movs	r3, #0
  2c92cc:	1c30      	adds	r0, r6, #0
  2c92ce:	f7b8 fadb 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  2c92d2:	68e2      	ldr	r2, [r4, #12]
  2c92d4:	68a3      	ldr	r3, [r4, #8]
  2c92d6:	2100      	movs	r1, #0
  2c92d8:	b002      	add	sp, #8
  2c92da:	54d1      	strb	r1, [r2, r3]
  2c92dc:	bc04      	pop	{r2}
  2c92de:	4690      	mov	r8, r2
  2c92e0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c92e2:	46c0      	nop			(mov r8, r8)
  2c92e4:	003aa93a 	.word	0x003aa93a
  2c92e8:	fff46c78 	.word	0xfff46c78
