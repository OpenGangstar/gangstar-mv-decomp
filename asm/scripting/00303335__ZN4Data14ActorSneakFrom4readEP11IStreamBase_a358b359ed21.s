/* _ZN4Data14ActorSneakFrom4readEP11IStreamBase
 * Data::ActorSneakFrom::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46144
 * Address: 0x00303335  Size: 0xd0
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSneakFrom
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46144
 * Status: analysis listing
 */

00303334 <_ZN4Data14ActorSneakFrom4readEP11IStreamBase>:
  303334:	b5f0      	push	{r4, r5, r6, r7, lr}
  303336:	4647      	mov	r7, r8
  303338:	b480      	push	{r7}
  30333a:	1d03      	adds	r3, r0, #4
  30333c:	b082      	sub	sp, #8
  30333e:	1c04      	adds	r4, r0, #0
  303340:	1c0d      	adds	r5, r1, #0
  303342:	1c08      	adds	r0, r1, #0
  303344:	1c19      	adds	r1, r3, #0
  303346:	4698      	mov	r8, r3
  303348:	f7c5 fe8a 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30334c:	2301      	movs	r3, #1
  30334e:	9301      	str	r3, [sp, #4]
  303350:	af01      	add	r7, sp, #4
  303352:	4e29      	ldr	r6, [pc, #164]	(3033f8 <_ZN4Data14ActorSneakFrom4readEP11IStreamBase+0xc4>)
  303354:	783b      	ldrb	r3, [r7, #0]
  303356:	447e      	add	r6, pc
  303358:	2b00      	cmp	r3, #0
  30335a:	d10f      	bne.n	30337c <_ZN4Data14ActorSneakFrom4readEP11IStreamBase+0x48>
  30335c:	4643      	mov	r3, r8
  30335e:	1de2      	adds	r2, r4, #7
  303360:	7810      	ldrb	r0, [r2, #0]
  303362:	7819      	ldrb	r1, [r3, #0]
  303364:	4041      	eors	r1, r0
  303366:	7019      	strb	r1, [r3, #0]
  303368:	7810      	ldrb	r0, [r2, #0]
  30336a:	4041      	eors	r1, r0
  30336c:	7011      	strb	r1, [r2, #0]
  30336e:	7818      	ldrb	r0, [r3, #0]
  303370:	3a01      	subs	r2, #1
  303372:	4041      	eors	r1, r0
  303374:	7019      	strb	r1, [r3, #0]
  303376:	3301      	adds	r3, #1
  303378:	4293      	cmp	r3, r2
  30337a:	d3f1      	bcc.n	303360 <_ZN4Data14ActorSneakFrom4readEP11IStreamBase+0x2c>
  30337c:	1c21      	adds	r1, r4, #0
  30337e:	3108      	adds	r1, #8
  303380:	1c28      	adds	r0, r5, #0
  303382:	f7e7 ff7d 	bl	2eb280 <_ZN12StreamReader6readAsIbEEvP11IStreamBasePT_>
  303386:	230c      	movs	r3, #12
  303388:	191b      	adds	r3, r3, r4
  30338a:	1c19      	adds	r1, r3, #0
  30338c:	1c28      	adds	r0, r5, #0
  30338e:	4698      	mov	r8, r3
  303390:	f7c5 fe6e 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  303394:	2301      	movs	r3, #1
  303396:	9301      	str	r3, [sp, #4]
  303398:	783b      	ldrb	r3, [r7, #0]
  30339a:	2b00      	cmp	r3, #0
  30339c:	d110      	bne.n	3033c0 <_ZN4Data14ActorSneakFrom4readEP11IStreamBase+0x8c>
  30339e:	1c22      	adds	r2, r4, #0
  3033a0:	4643      	mov	r3, r8
  3033a2:	320f      	adds	r2, #15
  3033a4:	7810      	ldrb	r0, [r2, #0]
  3033a6:	7819      	ldrb	r1, [r3, #0]
  3033a8:	4041      	eors	r1, r0
  3033aa:	7019      	strb	r1, [r3, #0]
  3033ac:	7810      	ldrb	r0, [r2, #0]
  3033ae:	4041      	eors	r1, r0
  3033b0:	7011      	strb	r1, [r2, #0]
  3033b2:	7818      	ldrb	r0, [r3, #0]
  3033b4:	3a01      	subs	r2, #1
  3033b6:	4041      	eors	r1, r0
  3033b8:	7019      	strb	r1, [r3, #0]
  3033ba:	3301      	adds	r3, #1
  3033bc:	4293      	cmp	r3, r2
  3033be:	d3f1      	bcc.n	3033a4 <_ZN4Data14ActorSneakFrom4readEP11IStreamBase+0x70>
  3033c0:	6920      	ldr	r0, [r4, #16]
  3033c2:	2800      	cmp	r0, #0
  3033c4:	d001      	beq.n	3033ca <_ZN4Data14ActorSneakFrom4readEP11IStreamBase+0x96>
  3033c6:	f77e f827 	bl	281418 <_ZdaPv>
  3033ca:	68e0      	ldr	r0, [r4, #12]
  3033cc:	490b      	ldr	r1, [pc, #44]	(3033fc <_ZN4Data14ActorSneakFrom4readEP11IStreamBase+0xc8>)
  3033ce:	4a0c      	ldr	r2, [pc, #48]	(303400 <_ZN4Data14ActorSneakFrom4readEP11IStreamBase+0xcc>)
  3033d0:	2302      	movs	r3, #2
  3033d2:	1871      	adds	r1, r6, r1
  3033d4:	3001      	adds	r0, #1
  3033d6:	f77e f8a3 	bl	281520 <_Z11CustomAllocjPKcii>
  3033da:	68e2      	ldr	r2, [r4, #12]
  3033dc:	1c01      	adds	r1, r0, #0
  3033de:	6120      	str	r0, [r4, #16]
  3033e0:	2300      	movs	r3, #0
  3033e2:	1c28      	adds	r0, r5, #0
  3033e4:	f77e fa50 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  3033e8:	6922      	ldr	r2, [r4, #16]
  3033ea:	68e3      	ldr	r3, [r4, #12]
  3033ec:	2100      	movs	r1, #0
  3033ee:	b002      	add	sp, #8
  3033f0:	54d1      	strb	r1, [r2, r3]
  3033f2:	bc04      	pop	{r2}
  3033f4:	4690      	mov	r8, r2
  3033f6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3033f8:	0037082e 	.word	0x0037082e
  3033fc:	fff48c6c 	.word	0xfff48c6c
  303400:	00000417 	.word	0x00000417
