/* _ZN4Data14VehicleDriveTo4readEP11IStreamBase
 * Data::VehicleDriveTo::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51791
 * Address: 0x003035c9  Size: 0x144
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::VehicleDriveTo
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51791
 * Status: analysis listing
 */

003035c8 <_ZN4Data14VehicleDriveTo4readEP11IStreamBase>:
  3035c8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3035ca:	4657      	mov	r7, sl
  3035cc:	4646      	mov	r6, r8
  3035ce:	b4c0      	push	{r6, r7}
  3035d0:	1d03      	adds	r3, r0, #4
  3035d2:	b083      	sub	sp, #12
  3035d4:	1c04      	adds	r4, r0, #0
  3035d6:	1c0d      	adds	r5, r1, #0
  3035d8:	1c08      	adds	r0, r1, #0
  3035da:	1c19      	adds	r1, r3, #0
  3035dc:	4698      	mov	r8, r3
  3035de:	f7c5 fd3f 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3035e2:	2301      	movs	r3, #1
  3035e4:	9301      	str	r3, [sp, #4]
  3035e6:	af01      	add	r7, sp, #4
  3035e8:	4e44      	ldr	r6, [pc, #272]	(3036fc <_ZN4Data14VehicleDriveTo4readEP11IStreamBase+0x134>)
  3035ea:	783b      	ldrb	r3, [r7, #0]
  3035ec:	447e      	add	r6, pc
  3035ee:	2b00      	cmp	r3, #0
  3035f0:	d10f      	bne.n	303612 <_ZN4Data14VehicleDriveTo4readEP11IStreamBase+0x4a>
  3035f2:	4643      	mov	r3, r8
  3035f4:	1de2      	adds	r2, r4, #7
  3035f6:	7810      	ldrb	r0, [r2, #0]
  3035f8:	7819      	ldrb	r1, [r3, #0]
  3035fa:	4041      	eors	r1, r0
  3035fc:	7019      	strb	r1, [r3, #0]
  3035fe:	7810      	ldrb	r0, [r2, #0]
  303600:	4041      	eors	r1, r0
  303602:	7011      	strb	r1, [r2, #0]
  303604:	7818      	ldrb	r0, [r3, #0]
  303606:	3a01      	subs	r2, #1
  303608:	4041      	eors	r1, r0
  30360a:	7019      	strb	r1, [r3, #0]
  30360c:	3301      	adds	r3, #1
  30360e:	4293      	cmp	r3, r2
  303610:	d3f1      	bcc.n	3035f6 <_ZN4Data14VehicleDriveTo4readEP11IStreamBase+0x2e>
  303612:	2308      	movs	r3, #8
  303614:	191b      	adds	r3, r3, r4
  303616:	1c19      	adds	r1, r3, #0
  303618:	1c28      	adds	r0, r5, #0
  30361a:	4698      	mov	r8, r3
  30361c:	f7c5 fd28 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  303620:	2301      	movs	r3, #1
  303622:	9301      	str	r3, [sp, #4]
  303624:	783b      	ldrb	r3, [r7, #0]
  303626:	2b00      	cmp	r3, #0
  303628:	d110      	bne.n	30364c <_ZN4Data14VehicleDriveTo4readEP11IStreamBase+0x84>
  30362a:	1c22      	adds	r2, r4, #0
  30362c:	4643      	mov	r3, r8
  30362e:	320b      	adds	r2, #11
  303630:	7810      	ldrb	r0, [r2, #0]
  303632:	7819      	ldrb	r1, [r3, #0]
  303634:	4041      	eors	r1, r0
  303636:	7019      	strb	r1, [r3, #0]
  303638:	7810      	ldrb	r0, [r2, #0]
  30363a:	4041      	eors	r1, r0
  30363c:	7011      	strb	r1, [r2, #0]
  30363e:	7818      	ldrb	r0, [r3, #0]
  303640:	3a01      	subs	r2, #1
  303642:	4041      	eors	r1, r0
  303644:	7019      	strb	r1, [r3, #0]
  303646:	3301      	adds	r3, #1
  303648:	4293      	cmp	r3, r2
  30364a:	d3f1      	bcc.n	303630 <_ZN4Data14VehicleDriveTo4readEP11IStreamBase+0x68>
  30364c:	68e0      	ldr	r0, [r4, #12]
  30364e:	2800      	cmp	r0, #0
  303650:	d001      	beq.n	303656 <_ZN4Data14VehicleDriveTo4readEP11IStreamBase+0x8e>
  303652:	f77d fee1 	bl	281418 <_ZdaPv>
  303656:	4b2a      	ldr	r3, [pc, #168]	(303700 <_ZN4Data14VehicleDriveTo4readEP11IStreamBase+0x138>)
  303658:	68a0      	ldr	r0, [r4, #8]
  30365a:	4a2a      	ldr	r2, [pc, #168]	(303704 <_ZN4Data14VehicleDriveTo4readEP11IStreamBase+0x13c>)
  30365c:	18f1      	adds	r1, r6, r3
  30365e:	3001      	adds	r0, #1
  303660:	4698      	mov	r8, r3
  303662:	2302      	movs	r3, #2
  303664:	f77d ff5c 	bl	281520 <_Z11CustomAllocjPKcii>
  303668:	68a2      	ldr	r2, [r4, #8]
  30366a:	1c01      	adds	r1, r0, #0
  30366c:	60e0      	str	r0, [r4, #12]
  30366e:	2300      	movs	r3, #0
  303670:	1c28      	adds	r0, r5, #0
  303672:	f77e f909 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  303676:	68e2      	ldr	r2, [r4, #12]
  303678:	68a3      	ldr	r3, [r4, #8]
  30367a:	2100      	movs	r1, #0
  30367c:	1c28      	adds	r0, r5, #0
  30367e:	54d1      	strb	r1, [r2, r3]
  303680:	1c21      	adds	r1, r4, #0
  303682:	3110      	adds	r1, #16
  303684:	f7e7 fdfc 	bl	2eb280 <_ZN12StreamReader6readAsIbEEvP11IStreamBasePT_>
  303688:	2314      	movs	r3, #20
  30368a:	191b      	adds	r3, r3, r4
  30368c:	1c19      	adds	r1, r3, #0
  30368e:	1c28      	adds	r0, r5, #0
  303690:	469a      	mov	sl, r3
  303692:	f7c5 fced 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  303696:	2301      	movs	r3, #1
  303698:	9301      	str	r3, [sp, #4]
  30369a:	783b      	ldrb	r3, [r7, #0]
  30369c:	2b00      	cmp	r3, #0
  30369e:	d110      	bne.n	3036c2 <_ZN4Data14VehicleDriveTo4readEP11IStreamBase+0xfa>
  3036a0:	1c22      	adds	r2, r4, #0
  3036a2:	4653      	mov	r3, sl
  3036a4:	3217      	adds	r2, #23
  3036a6:	7810      	ldrb	r0, [r2, #0]
  3036a8:	7819      	ldrb	r1, [r3, #0]
  3036aa:	4041      	eors	r1, r0
  3036ac:	7019      	strb	r1, [r3, #0]
  3036ae:	7810      	ldrb	r0, [r2, #0]
  3036b0:	4041      	eors	r1, r0
  3036b2:	7011      	strb	r1, [r2, #0]
  3036b4:	7818      	ldrb	r0, [r3, #0]
  3036b6:	3a01      	subs	r2, #1
  3036b8:	4041      	eors	r1, r0
  3036ba:	7019      	strb	r1, [r3, #0]
  3036bc:	3301      	adds	r3, #1
  3036be:	4293      	cmp	r3, r2
  3036c0:	d3f1      	bcc.n	3036a6 <_ZN4Data14VehicleDriveTo4readEP11IStreamBase+0xde>
  3036c2:	69a0      	ldr	r0, [r4, #24]
  3036c4:	2800      	cmp	r0, #0
  3036c6:	d001      	beq.n	3036cc <_ZN4Data14VehicleDriveTo4readEP11IStreamBase+0x104>
  3036c8:	f77d fea6 	bl	281418 <_ZdaPv>
  3036cc:	6960      	ldr	r0, [r4, #20]
  3036ce:	4643      	mov	r3, r8
  3036d0:	18f1      	adds	r1, r6, r3
  3036d2:	4a0d      	ldr	r2, [pc, #52]	(303708 <_ZN4Data14VehicleDriveTo4readEP11IStreamBase+0x140>)
  3036d4:	2302      	movs	r3, #2
  3036d6:	3001      	adds	r0, #1
  3036d8:	f77d ff22 	bl	281520 <_Z11CustomAllocjPKcii>
  3036dc:	6962      	ldr	r2, [r4, #20]
  3036de:	1c01      	adds	r1, r0, #0
  3036e0:	61a0      	str	r0, [r4, #24]
  3036e2:	2300      	movs	r3, #0
  3036e4:	1c28      	adds	r0, r5, #0
  3036e6:	f77e f8cf 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  3036ea:	69a2      	ldr	r2, [r4, #24]
  3036ec:	6963      	ldr	r3, [r4, #20]
  3036ee:	2100      	movs	r1, #0
  3036f0:	b003      	add	sp, #12
  3036f2:	54d1      	strb	r1, [r2, r3]
  3036f4:	bc0c      	pop	{r2, r3}
  3036f6:	4690      	mov	r8, r2
  3036f8:	469a      	mov	sl, r3
  3036fa:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3036fc:	00370598 	.word	0x00370598
  303700:	fff48c6c 	.word	0xfff48c6c
  303704:	00000bb9 	.word	0x00000bb9
  303708:	00000bc7 	.word	0x00000bc7
