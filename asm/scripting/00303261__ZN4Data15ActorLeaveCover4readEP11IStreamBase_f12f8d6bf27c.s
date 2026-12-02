/* _ZN4Data15ActorLeaveCover4readEP11IStreamBase
 * Data::ActorLeaveCover::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65294
 * Address: 0x00303261  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorLeaveCover
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65294
 * Status: analysis listing
 */

00303260 <_ZN4Data15ActorLeaveCover4readEP11IStreamBase>:
  303260:	b5f0      	push	{r4, r5, r6, r7, lr}
  303262:	4647      	mov	r7, r8
  303264:	b480      	push	{r7}
  303266:	1d03      	adds	r3, r0, #4
  303268:	b082      	sub	sp, #8
  30326a:	1c04      	adds	r4, r0, #0
  30326c:	1c0e      	adds	r6, r1, #0
  30326e:	1c08      	adds	r0, r1, #0
  303270:	1c19      	adds	r1, r3, #0
  303272:	4698      	mov	r8, r3
  303274:	f7c5 fef4 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  303278:	2301      	movs	r3, #1
  30327a:	9301      	str	r3, [sp, #4]
  30327c:	af01      	add	r7, sp, #4
  30327e:	4d27      	ldr	r5, [pc, #156]	(30331c <_ZN4Data15ActorLeaveCover4readEP11IStreamBase+0xbc>)
  303280:	783b      	ldrb	r3, [r7, #0]
  303282:	447d      	add	r5, pc
  303284:	2b00      	cmp	r3, #0
  303286:	d10f      	bne.n	3032a8 <_ZN4Data15ActorLeaveCover4readEP11IStreamBase+0x48>
  303288:	4643      	mov	r3, r8
  30328a:	1de2      	adds	r2, r4, #7
  30328c:	7810      	ldrb	r0, [r2, #0]
  30328e:	7819      	ldrb	r1, [r3, #0]
  303290:	4041      	eors	r1, r0
  303292:	7019      	strb	r1, [r3, #0]
  303294:	7810      	ldrb	r0, [r2, #0]
  303296:	4041      	eors	r1, r0
  303298:	7011      	strb	r1, [r2, #0]
  30329a:	7818      	ldrb	r0, [r3, #0]
  30329c:	3a01      	subs	r2, #1
  30329e:	4041      	eors	r1, r0
  3032a0:	7019      	strb	r1, [r3, #0]
  3032a2:	3301      	adds	r3, #1
  3032a4:	4293      	cmp	r3, r2
  3032a6:	d3f1      	bcc.n	30328c <_ZN4Data15ActorLeaveCover4readEP11IStreamBase+0x2c>
  3032a8:	2308      	movs	r3, #8
  3032aa:	191b      	adds	r3, r3, r4
  3032ac:	1c19      	adds	r1, r3, #0
  3032ae:	1c30      	adds	r0, r6, #0
  3032b0:	4698      	mov	r8, r3
  3032b2:	f7c5 fedd 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  3032b6:	2301      	movs	r3, #1
  3032b8:	9301      	str	r3, [sp, #4]
  3032ba:	783b      	ldrb	r3, [r7, #0]
  3032bc:	2b00      	cmp	r3, #0
  3032be:	d110      	bne.n	3032e2 <_ZN4Data15ActorLeaveCover4readEP11IStreamBase+0x82>
  3032c0:	1c22      	adds	r2, r4, #0
  3032c2:	4643      	mov	r3, r8
  3032c4:	320b      	adds	r2, #11
  3032c6:	7810      	ldrb	r0, [r2, #0]
  3032c8:	7819      	ldrb	r1, [r3, #0]
  3032ca:	4041      	eors	r1, r0
  3032cc:	7019      	strb	r1, [r3, #0]
  3032ce:	7810      	ldrb	r0, [r2, #0]
  3032d0:	4041      	eors	r1, r0
  3032d2:	7011      	strb	r1, [r2, #0]
  3032d4:	7818      	ldrb	r0, [r3, #0]
  3032d6:	3a01      	subs	r2, #1
  3032d8:	4041      	eors	r1, r0
  3032da:	7019      	strb	r1, [r3, #0]
  3032dc:	3301      	adds	r3, #1
  3032de:	4293      	cmp	r3, r2
  3032e0:	d3f1      	bcc.n	3032c6 <_ZN4Data15ActorLeaveCover4readEP11IStreamBase+0x66>
  3032e2:	68e0      	ldr	r0, [r4, #12]
  3032e4:	2800      	cmp	r0, #0
  3032e6:	d001      	beq.n	3032ec <_ZN4Data15ActorLeaveCover4readEP11IStreamBase+0x8c>
  3032e8:	f77e f896 	bl	281418 <_ZdaPv>
  3032ec:	68a0      	ldr	r0, [r4, #8]
  3032ee:	490c      	ldr	r1, [pc, #48]	(303320 <_ZN4Data15ActorLeaveCover4readEP11IStreamBase+0xc0>)
  3032f0:	4a0c      	ldr	r2, [pc, #48]	(303324 <_ZN4Data15ActorLeaveCover4readEP11IStreamBase+0xc4>)
  3032f2:	2302      	movs	r3, #2
  3032f4:	1869      	adds	r1, r5, r1
  3032f6:	3001      	adds	r0, #1
  3032f8:	f77e f912 	bl	281520 <_Z11CustomAllocjPKcii>
  3032fc:	68a2      	ldr	r2, [r4, #8]
  3032fe:	1c01      	adds	r1, r0, #0
  303300:	60e0      	str	r0, [r4, #12]
  303302:	2300      	movs	r3, #0
  303304:	1c30      	adds	r0, r6, #0
  303306:	f77e fabf 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  30330a:	68e2      	ldr	r2, [r4, #12]
  30330c:	68a3      	ldr	r3, [r4, #8]
  30330e:	2100      	movs	r1, #0
  303310:	b002      	add	sp, #8
  303312:	54d1      	strb	r1, [r2, r3]
  303314:	bc04      	pop	{r2}
  303316:	4690      	mov	r8, r2
  303318:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30331a:	46c0      	nop			(mov r8, r8)
  30331c:	00370902 	.word	0x00370902
  303320:	fff48c6c 	.word	0xfff48c6c
  303324:	00000256 	.word	0x00000256
