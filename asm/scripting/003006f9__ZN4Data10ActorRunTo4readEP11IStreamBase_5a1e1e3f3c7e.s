/* _ZN4Data10ActorRunTo4readEP11IStreamBase
 * Data::ActorRunTo::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56116
 * Address: 0x003006f9  Size: 0x13c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorRunTo
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56116
 * Status: analysis listing
 */

003006f8 <_ZN4Data10ActorRunTo4readEP11IStreamBase>:
  3006f8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3006fa:	4657      	mov	r7, sl
  3006fc:	4646      	mov	r6, r8
  3006fe:	b4c0      	push	{r6, r7}
  300700:	1d03      	adds	r3, r0, #4
  300702:	b083      	sub	sp, #12
  300704:	1c04      	adds	r4, r0, #0
  300706:	1c0d      	adds	r5, r1, #0
  300708:	1c08      	adds	r0, r1, #0
  30070a:	1c19      	adds	r1, r3, #0
  30070c:	4698      	mov	r8, r3
  30070e:	f7c8 fca7 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  300712:	2301      	movs	r3, #1
  300714:	9301      	str	r3, [sp, #4]
  300716:	af01      	add	r7, sp, #4
  300718:	4e42      	ldr	r6, [pc, #264]	(300824 <_ZN4Data10ActorRunTo4readEP11IStreamBase+0x12c>)
  30071a:	783b      	ldrb	r3, [r7, #0]
  30071c:	447e      	add	r6, pc
  30071e:	2b00      	cmp	r3, #0
  300720:	d10f      	bne.n	300742 <_ZN4Data10ActorRunTo4readEP11IStreamBase+0x4a>
  300722:	4643      	mov	r3, r8
  300724:	1de2      	adds	r2, r4, #7
  300726:	7810      	ldrb	r0, [r2, #0]
  300728:	7819      	ldrb	r1, [r3, #0]
  30072a:	4041      	eors	r1, r0
  30072c:	7019      	strb	r1, [r3, #0]
  30072e:	7810      	ldrb	r0, [r2, #0]
  300730:	4041      	eors	r1, r0
  300732:	7011      	strb	r1, [r2, #0]
  300734:	7818      	ldrb	r0, [r3, #0]
  300736:	3a01      	subs	r2, #1
  300738:	4041      	eors	r1, r0
  30073a:	7019      	strb	r1, [r3, #0]
  30073c:	3301      	adds	r3, #1
  30073e:	4293      	cmp	r3, r2
  300740:	d3f1      	bcc.n	300726 <_ZN4Data10ActorRunTo4readEP11IStreamBase+0x2e>
  300742:	2308      	movs	r3, #8
  300744:	191b      	adds	r3, r3, r4
  300746:	1c19      	adds	r1, r3, #0
  300748:	1c28      	adds	r0, r5, #0
  30074a:	4698      	mov	r8, r3
  30074c:	f7c8 fc90 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  300750:	2301      	movs	r3, #1
  300752:	9301      	str	r3, [sp, #4]
  300754:	783b      	ldrb	r3, [r7, #0]
  300756:	2b00      	cmp	r3, #0
  300758:	d110      	bne.n	30077c <_ZN4Data10ActorRunTo4readEP11IStreamBase+0x84>
  30075a:	1c22      	adds	r2, r4, #0
  30075c:	4643      	mov	r3, r8
  30075e:	320b      	adds	r2, #11
  300760:	7810      	ldrb	r0, [r2, #0]
  300762:	7819      	ldrb	r1, [r3, #0]
  300764:	4041      	eors	r1, r0
  300766:	7019      	strb	r1, [r3, #0]
  300768:	7810      	ldrb	r0, [r2, #0]
  30076a:	4041      	eors	r1, r0
  30076c:	7011      	strb	r1, [r2, #0]
  30076e:	7818      	ldrb	r0, [r3, #0]
  300770:	3a01      	subs	r2, #1
  300772:	4041      	eors	r1, r0
  300774:	7019      	strb	r1, [r3, #0]
  300776:	3301      	adds	r3, #1
  300778:	4293      	cmp	r3, r2
  30077a:	d3f1      	bcc.n	300760 <_ZN4Data10ActorRunTo4readEP11IStreamBase+0x68>
  30077c:	68e0      	ldr	r0, [r4, #12]
  30077e:	2800      	cmp	r0, #0
  300780:	d001      	beq.n	300786 <_ZN4Data10ActorRunTo4readEP11IStreamBase+0x8e>
  300782:	f780 fe49 	bl	281418 <_ZdaPv>
  300786:	4b28      	ldr	r3, [pc, #160]	(300828 <_ZN4Data10ActorRunTo4readEP11IStreamBase+0x130>)
  300788:	68a0      	ldr	r0, [r4, #8]
  30078a:	4a28      	ldr	r2, [pc, #160]	(30082c <_ZN4Data10ActorRunTo4readEP11IStreamBase+0x134>)
  30078c:	18f1      	adds	r1, r6, r3
  30078e:	3001      	adds	r0, #1
  300790:	4698      	mov	r8, r3
  300792:	2302      	movs	r3, #2
  300794:	f780 fec4 	bl	281520 <_Z11CustomAllocjPKcii>
  300798:	68a2      	ldr	r2, [r4, #8]
  30079a:	1c01      	adds	r1, r0, #0
  30079c:	60e0      	str	r0, [r4, #12]
  30079e:	2300      	movs	r3, #0
  3007a0:	1c28      	adds	r0, r5, #0
  3007a2:	f781 f871 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  3007a6:	68a3      	ldr	r3, [r4, #8]
  3007a8:	68e2      	ldr	r2, [r4, #12]
  3007aa:	2100      	movs	r1, #0
  3007ac:	1c28      	adds	r0, r5, #0
  3007ae:	54d1      	strb	r1, [r2, r3]
  3007b0:	2310      	movs	r3, #16
  3007b2:	191b      	adds	r3, r3, r4
  3007b4:	1c19      	adds	r1, r3, #0
  3007b6:	469a      	mov	sl, r3
  3007b8:	f7c8 fc5a 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  3007bc:	2301      	movs	r3, #1
  3007be:	9301      	str	r3, [sp, #4]
  3007c0:	783b      	ldrb	r3, [r7, #0]
  3007c2:	2b00      	cmp	r3, #0
  3007c4:	d110      	bne.n	3007e8 <_ZN4Data10ActorRunTo4readEP11IStreamBase+0xf0>
  3007c6:	1c22      	adds	r2, r4, #0
  3007c8:	4653      	mov	r3, sl
  3007ca:	3213      	adds	r2, #19
  3007cc:	7810      	ldrb	r0, [r2, #0]
  3007ce:	7819      	ldrb	r1, [r3, #0]
  3007d0:	4041      	eors	r1, r0
  3007d2:	7019      	strb	r1, [r3, #0]
  3007d4:	7810      	ldrb	r0, [r2, #0]
  3007d6:	4041      	eors	r1, r0
  3007d8:	7011      	strb	r1, [r2, #0]
  3007da:	7818      	ldrb	r0, [r3, #0]
  3007dc:	3a01      	subs	r2, #1
  3007de:	4041      	eors	r1, r0
  3007e0:	7019      	strb	r1, [r3, #0]
  3007e2:	3301      	adds	r3, #1
  3007e4:	4293      	cmp	r3, r2
  3007e6:	d3f1      	bcc.n	3007cc <_ZN4Data10ActorRunTo4readEP11IStreamBase+0xd4>
  3007e8:	6960      	ldr	r0, [r4, #20]
  3007ea:	2800      	cmp	r0, #0
  3007ec:	d001      	beq.n	3007f2 <_ZN4Data10ActorRunTo4readEP11IStreamBase+0xfa>
  3007ee:	f780 fe13 	bl	281418 <_ZdaPv>
  3007f2:	6920      	ldr	r0, [r4, #16]
  3007f4:	4643      	mov	r3, r8
  3007f6:	18f1      	adds	r1, r6, r3
  3007f8:	4a0d      	ldr	r2, [pc, #52]	(300830 <_ZN4Data10ActorRunTo4readEP11IStreamBase+0x138>)
  3007fa:	2302      	movs	r3, #2
  3007fc:	3001      	adds	r0, #1
  3007fe:	f780 fe8f 	bl	281520 <_Z11CustomAllocjPKcii>
  300802:	6922      	ldr	r2, [r4, #16]
  300804:	1c01      	adds	r1, r0, #0
  300806:	6160      	str	r0, [r4, #20]
  300808:	2300      	movs	r3, #0
  30080a:	1c28      	adds	r0, r5, #0
  30080c:	f781 f83c 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  300810:	6962      	ldr	r2, [r4, #20]
  300812:	6923      	ldr	r3, [r4, #16]
  300814:	2100      	movs	r1, #0
  300816:	b003      	add	sp, #12
  300818:	54d1      	strb	r1, [r2, r3]
  30081a:	bc0c      	pop	{r2, r3}
  30081c:	4690      	mov	r8, r2
  30081e:	469a      	mov	sl, r3
  300820:	bdf0      	pop	{r4, r5, r6, r7, pc}
  300822:	46c0      	nop			(mov r8, r8)
  300824:	00373468 	.word	0x00373468
  300828:	fff48c6c 	.word	0xfff48c6c
  30082c:	0000033f 	.word	0x0000033f
  300830:	00000349 	.word	0x00000349
