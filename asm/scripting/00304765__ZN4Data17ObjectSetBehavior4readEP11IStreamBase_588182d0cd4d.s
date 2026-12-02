/* _ZN4Data17ObjectSetBehavior4readEP11IStreamBase
 * Data::ObjectSetBehavior::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58570
 * Address: 0x00304765  Size: 0x100
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectSetBehavior
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58570
 * Status: analysis listing
 */

00304764 <_ZN4Data17ObjectSetBehavior4readEP11IStreamBase>:
  304764:	b5f0      	push	{r4, r5, r6, r7, lr}
  304766:	4647      	mov	r7, r8
  304768:	b480      	push	{r7}
  30476a:	1d03      	adds	r3, r0, #4
  30476c:	b082      	sub	sp, #8
  30476e:	1c04      	adds	r4, r0, #0
  304770:	1c0d      	adds	r5, r1, #0
  304772:	1c08      	adds	r0, r1, #0
  304774:	1c19      	adds	r1, r3, #0
  304776:	4698      	mov	r8, r3
  304778:	f7c4 fc72 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30477c:	2301      	movs	r3, #1
  30477e:	9301      	str	r3, [sp, #4]
  304780:	af01      	add	r7, sp, #4
  304782:	4e35      	ldr	r6, [pc, #212]	(304858 <_ZN4Data17ObjectSetBehavior4readEP11IStreamBase+0xf4>)
  304784:	783b      	ldrb	r3, [r7, #0]
  304786:	447e      	add	r6, pc
  304788:	2b00      	cmp	r3, #0
  30478a:	d10f      	bne.n	3047ac <_ZN4Data17ObjectSetBehavior4readEP11IStreamBase+0x48>
  30478c:	4643      	mov	r3, r8
  30478e:	1de2      	adds	r2, r4, #7
  304790:	7810      	ldrb	r0, [r2, #0]
  304792:	7819      	ldrb	r1, [r3, #0]
  304794:	4041      	eors	r1, r0
  304796:	7019      	strb	r1, [r3, #0]
  304798:	7810      	ldrb	r0, [r2, #0]
  30479a:	4041      	eors	r1, r0
  30479c:	7011      	strb	r1, [r2, #0]
  30479e:	7818      	ldrb	r0, [r3, #0]
  3047a0:	3a01      	subs	r2, #1
  3047a2:	4041      	eors	r1, r0
  3047a4:	7019      	strb	r1, [r3, #0]
  3047a6:	3301      	adds	r3, #1
  3047a8:	4293      	cmp	r3, r2
  3047aa:	d3f1      	bcc.n	304790 <_ZN4Data17ObjectSetBehavior4readEP11IStreamBase+0x2c>
  3047ac:	2308      	movs	r3, #8
  3047ae:	191b      	adds	r3, r3, r4
  3047b0:	1c19      	adds	r1, r3, #0
  3047b2:	1c28      	adds	r0, r5, #0
  3047b4:	4698      	mov	r8, r3
  3047b6:	f7c4 fc53 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3047ba:	2301      	movs	r3, #1
  3047bc:	9301      	str	r3, [sp, #4]
  3047be:	783b      	ldrb	r3, [r7, #0]
  3047c0:	2b00      	cmp	r3, #0
  3047c2:	d110      	bne.n	3047e6 <_ZN4Data17ObjectSetBehavior4readEP11IStreamBase+0x82>
  3047c4:	1c22      	adds	r2, r4, #0
  3047c6:	4643      	mov	r3, r8
  3047c8:	320b      	adds	r2, #11
  3047ca:	7810      	ldrb	r0, [r2, #0]
  3047cc:	7819      	ldrb	r1, [r3, #0]
  3047ce:	4041      	eors	r1, r0
  3047d0:	7019      	strb	r1, [r3, #0]
  3047d2:	7810      	ldrb	r0, [r2, #0]
  3047d4:	4041      	eors	r1, r0
  3047d6:	7011      	strb	r1, [r2, #0]
  3047d8:	7818      	ldrb	r0, [r3, #0]
  3047da:	3a01      	subs	r2, #1
  3047dc:	4041      	eors	r1, r0
  3047de:	7019      	strb	r1, [r3, #0]
  3047e0:	3301      	adds	r3, #1
  3047e2:	4293      	cmp	r3, r2
  3047e4:	d3f1      	bcc.n	3047ca <_ZN4Data17ObjectSetBehavior4readEP11IStreamBase+0x66>
  3047e6:	230c      	movs	r3, #12
  3047e8:	191b      	adds	r3, r3, r4
  3047ea:	1c19      	adds	r1, r3, #0
  3047ec:	1c28      	adds	r0, r5, #0
  3047ee:	4698      	mov	r8, r3
  3047f0:	f7c4 fc3e 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  3047f4:	2301      	movs	r3, #1
  3047f6:	9301      	str	r3, [sp, #4]
  3047f8:	783b      	ldrb	r3, [r7, #0]
  3047fa:	2b00      	cmp	r3, #0
  3047fc:	d110      	bne.n	304820 <_ZN4Data17ObjectSetBehavior4readEP11IStreamBase+0xbc>
  3047fe:	1c22      	adds	r2, r4, #0
  304800:	4643      	mov	r3, r8
  304802:	320f      	adds	r2, #15
  304804:	7810      	ldrb	r0, [r2, #0]
  304806:	7819      	ldrb	r1, [r3, #0]
  304808:	4041      	eors	r1, r0
  30480a:	7019      	strb	r1, [r3, #0]
  30480c:	7810      	ldrb	r0, [r2, #0]
  30480e:	4041      	eors	r1, r0
  304810:	7011      	strb	r1, [r2, #0]
  304812:	7818      	ldrb	r0, [r3, #0]
  304814:	3a01      	subs	r2, #1
  304816:	4041      	eors	r1, r0
  304818:	7019      	strb	r1, [r3, #0]
  30481a:	3301      	adds	r3, #1
  30481c:	4293      	cmp	r3, r2
  30481e:	d3f1      	bcc.n	304804 <_ZN4Data17ObjectSetBehavior4readEP11IStreamBase+0xa0>
  304820:	6920      	ldr	r0, [r4, #16]
  304822:	2800      	cmp	r0, #0
  304824:	d001      	beq.n	30482a <_ZN4Data17ObjectSetBehavior4readEP11IStreamBase+0xc6>
  304826:	f77c fdf7 	bl	281418 <_ZdaPv>
  30482a:	68e0      	ldr	r0, [r4, #12]
  30482c:	490b      	ldr	r1, [pc, #44]	(30485c <_ZN4Data17ObjectSetBehavior4readEP11IStreamBase+0xf8>)
  30482e:	4a0c      	ldr	r2, [pc, #48]	(304860 <_ZN4Data17ObjectSetBehavior4readEP11IStreamBase+0xfc>)
  304830:	2302      	movs	r3, #2
  304832:	1871      	adds	r1, r6, r1
  304834:	3001      	adds	r0, #1
  304836:	f77c fe73 	bl	281520 <_Z11CustomAllocjPKcii>
  30483a:	68e2      	ldr	r2, [r4, #12]
  30483c:	1c01      	adds	r1, r0, #0
  30483e:	6120      	str	r0, [r4, #16]
  304840:	2300      	movs	r3, #0
  304842:	1c28      	adds	r0, r5, #0
  304844:	f77d f820 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  304848:	6922      	ldr	r2, [r4, #16]
  30484a:	68e3      	ldr	r3, [r4, #12]
  30484c:	2100      	movs	r1, #0
  30484e:	b002      	add	sp, #8
  304850:	54d1      	strb	r1, [r2, r3]
  304852:	bc04      	pop	{r2}
  304854:	4690      	mov	r8, r2
  304856:	bdf0      	pop	{r4, r5, r6, r7, pc}
  304858:	0036f3fe 	.word	0x0036f3fe
  30485c:	fff48c6c 	.word	0xfff48c6c
  304860:	000007d1 	.word	0x000007d1
