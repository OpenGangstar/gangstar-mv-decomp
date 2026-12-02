/* _ZN4Data11ActorWalkTo4readEP11IStreamBase
 * Data::ActorWalkTo::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52961
 * Address: 0x003015b9  Size: 0x13c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorWalkTo
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52961
 * Status: analysis listing
 */

003015b8 <_ZN4Data11ActorWalkTo4readEP11IStreamBase>:
  3015b8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3015ba:	4657      	mov	r7, sl
  3015bc:	4646      	mov	r6, r8
  3015be:	b4c0      	push	{r6, r7}
  3015c0:	1d03      	adds	r3, r0, #4
  3015c2:	b083      	sub	sp, #12
  3015c4:	1c04      	adds	r4, r0, #0
  3015c6:	1c0d      	adds	r5, r1, #0
  3015c8:	1c08      	adds	r0, r1, #0
  3015ca:	1c19      	adds	r1, r3, #0
  3015cc:	4698      	mov	r8, r3
  3015ce:	f7c7 fd47 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3015d2:	2301      	movs	r3, #1
  3015d4:	9301      	str	r3, [sp, #4]
  3015d6:	af01      	add	r7, sp, #4
  3015d8:	4e42      	ldr	r6, [pc, #264]	(3016e4 <_ZN4Data11ActorWalkTo4readEP11IStreamBase+0x12c>)
  3015da:	783b      	ldrb	r3, [r7, #0]
  3015dc:	447e      	add	r6, pc
  3015de:	2b00      	cmp	r3, #0
  3015e0:	d10f      	bne.n	301602 <_ZN4Data11ActorWalkTo4readEP11IStreamBase+0x4a>
  3015e2:	4643      	mov	r3, r8
  3015e4:	1de2      	adds	r2, r4, #7
  3015e6:	7810      	ldrb	r0, [r2, #0]
  3015e8:	7819      	ldrb	r1, [r3, #0]
  3015ea:	4041      	eors	r1, r0
  3015ec:	7019      	strb	r1, [r3, #0]
  3015ee:	7810      	ldrb	r0, [r2, #0]
  3015f0:	4041      	eors	r1, r0
  3015f2:	7011      	strb	r1, [r2, #0]
  3015f4:	7818      	ldrb	r0, [r3, #0]
  3015f6:	3a01      	subs	r2, #1
  3015f8:	4041      	eors	r1, r0
  3015fa:	7019      	strb	r1, [r3, #0]
  3015fc:	3301      	adds	r3, #1
  3015fe:	4293      	cmp	r3, r2
  301600:	d3f1      	bcc.n	3015e6 <_ZN4Data11ActorWalkTo4readEP11IStreamBase+0x2e>
  301602:	2308      	movs	r3, #8
  301604:	191b      	adds	r3, r3, r4
  301606:	1c19      	adds	r1, r3, #0
  301608:	1c28      	adds	r0, r5, #0
  30160a:	4698      	mov	r8, r3
  30160c:	f7c7 fd30 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  301610:	2301      	movs	r3, #1
  301612:	9301      	str	r3, [sp, #4]
  301614:	783b      	ldrb	r3, [r7, #0]
  301616:	2b00      	cmp	r3, #0
  301618:	d110      	bne.n	30163c <_ZN4Data11ActorWalkTo4readEP11IStreamBase+0x84>
  30161a:	1c22      	adds	r2, r4, #0
  30161c:	4643      	mov	r3, r8
  30161e:	320b      	adds	r2, #11
  301620:	7810      	ldrb	r0, [r2, #0]
  301622:	7819      	ldrb	r1, [r3, #0]
  301624:	4041      	eors	r1, r0
  301626:	7019      	strb	r1, [r3, #0]
  301628:	7810      	ldrb	r0, [r2, #0]
  30162a:	4041      	eors	r1, r0
  30162c:	7011      	strb	r1, [r2, #0]
  30162e:	7818      	ldrb	r0, [r3, #0]
  301630:	3a01      	subs	r2, #1
  301632:	4041      	eors	r1, r0
  301634:	7019      	strb	r1, [r3, #0]
  301636:	3301      	adds	r3, #1
  301638:	4293      	cmp	r3, r2
  30163a:	d3f1      	bcc.n	301620 <_ZN4Data11ActorWalkTo4readEP11IStreamBase+0x68>
  30163c:	68e0      	ldr	r0, [r4, #12]
  30163e:	2800      	cmp	r0, #0
  301640:	d001      	beq.n	301646 <_ZN4Data11ActorWalkTo4readEP11IStreamBase+0x8e>
  301642:	f77f fee9 	bl	281418 <_ZdaPv>
  301646:	4b28      	ldr	r3, [pc, #160]	(3016e8 <_ZN4Data11ActorWalkTo4readEP11IStreamBase+0x130>)
  301648:	68a0      	ldr	r0, [r4, #8]
  30164a:	4a28      	ldr	r2, [pc, #160]	(3016ec <_ZN4Data11ActorWalkTo4readEP11IStreamBase+0x134>)
  30164c:	18f1      	adds	r1, r6, r3
  30164e:	3001      	adds	r0, #1
  301650:	4698      	mov	r8, r3
  301652:	2302      	movs	r3, #2
  301654:	f77f ff64 	bl	281520 <_Z11CustomAllocjPKcii>
  301658:	68a2      	ldr	r2, [r4, #8]
  30165a:	1c01      	adds	r1, r0, #0
  30165c:	60e0      	str	r0, [r4, #12]
  30165e:	2300      	movs	r3, #0
  301660:	1c28      	adds	r0, r5, #0
  301662:	f780 f911 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  301666:	68a3      	ldr	r3, [r4, #8]
  301668:	68e2      	ldr	r2, [r4, #12]
  30166a:	2100      	movs	r1, #0
  30166c:	1c28      	adds	r0, r5, #0
  30166e:	54d1      	strb	r1, [r2, r3]
  301670:	2310      	movs	r3, #16
  301672:	191b      	adds	r3, r3, r4
  301674:	1c19      	adds	r1, r3, #0
  301676:	469a      	mov	sl, r3
  301678:	f7c7 fcfa 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  30167c:	2301      	movs	r3, #1
  30167e:	9301      	str	r3, [sp, #4]
  301680:	783b      	ldrb	r3, [r7, #0]
  301682:	2b00      	cmp	r3, #0
  301684:	d110      	bne.n	3016a8 <_ZN4Data11ActorWalkTo4readEP11IStreamBase+0xf0>
  301686:	1c22      	adds	r2, r4, #0
  301688:	4653      	mov	r3, sl
  30168a:	3213      	adds	r2, #19
  30168c:	7810      	ldrb	r0, [r2, #0]
  30168e:	7819      	ldrb	r1, [r3, #0]
  301690:	4041      	eors	r1, r0
  301692:	7019      	strb	r1, [r3, #0]
  301694:	7810      	ldrb	r0, [r2, #0]
  301696:	4041      	eors	r1, r0
  301698:	7011      	strb	r1, [r2, #0]
  30169a:	7818      	ldrb	r0, [r3, #0]
  30169c:	3a01      	subs	r2, #1
  30169e:	4041      	eors	r1, r0
  3016a0:	7019      	strb	r1, [r3, #0]
  3016a2:	3301      	adds	r3, #1
  3016a4:	4293      	cmp	r3, r2
  3016a6:	d3f1      	bcc.n	30168c <_ZN4Data11ActorWalkTo4readEP11IStreamBase+0xd4>
  3016a8:	6960      	ldr	r0, [r4, #20]
  3016aa:	2800      	cmp	r0, #0
  3016ac:	d001      	beq.n	3016b2 <_ZN4Data11ActorWalkTo4readEP11IStreamBase+0xfa>
  3016ae:	f77f feb3 	bl	281418 <_ZdaPv>
  3016b2:	6920      	ldr	r0, [r4, #16]
  3016b4:	4643      	mov	r3, r8
  3016b6:	18f1      	adds	r1, r6, r3
  3016b8:	4a0d      	ldr	r2, [pc, #52]	(3016f0 <_ZN4Data11ActorWalkTo4readEP11IStreamBase+0x138>)
  3016ba:	2302      	movs	r3, #2
  3016bc:	3001      	adds	r0, #1
  3016be:	f77f ff2f 	bl	281520 <_Z11CustomAllocjPKcii>
  3016c2:	6922      	ldr	r2, [r4, #16]
  3016c4:	1c01      	adds	r1, r0, #0
  3016c6:	6160      	str	r0, [r4, #20]
  3016c8:	2300      	movs	r3, #0
  3016ca:	1c28      	adds	r0, r5, #0
  3016cc:	f780 f8dc 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  3016d0:	6962      	ldr	r2, [r4, #20]
  3016d2:	6923      	ldr	r3, [r4, #16]
  3016d4:	2100      	movs	r1, #0
  3016d6:	b003      	add	sp, #12
  3016d8:	54d1      	strb	r1, [r2, r3]
  3016da:	bc0c      	pop	{r2, r3}
  3016dc:	4690      	mov	r8, r2
  3016de:	469a      	mov	sl, r3
  3016e0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3016e2:	46c0      	nop			(mov r8, r8)
  3016e4:	003725a8 	.word	0x003725a8
  3016e8:	fff48c6c 	.word	0xfff48c6c
  3016ec:	000005df 	.word	0x000005df
  3016f0:	000005e9 	.word	0x000005e9
