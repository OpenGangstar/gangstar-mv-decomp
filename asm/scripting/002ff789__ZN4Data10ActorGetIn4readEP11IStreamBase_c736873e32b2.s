/* _ZN4Data10ActorGetIn4readEP11IStreamBase
 * Data::ActorGetIn::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62654
 * Address: 0x002ff789  Size: 0x150
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorGetIn
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62654
 * Status: analysis listing
 */

002ff788 <_ZN4Data10ActorGetIn4readEP11IStreamBase>:
  2ff788:	b5f0      	push	{r4, r5, r6, r7, lr}
  2ff78a:	4657      	mov	r7, sl
  2ff78c:	4646      	mov	r6, r8
  2ff78e:	b4c0      	push	{r6, r7}
  2ff790:	1d03      	adds	r3, r0, #4
  2ff792:	b083      	sub	sp, #12
  2ff794:	1c04      	adds	r4, r0, #0
  2ff796:	1c0d      	adds	r5, r1, #0
  2ff798:	1c08      	adds	r0, r1, #0
  2ff79a:	1c19      	adds	r1, r3, #0
  2ff79c:	4698      	mov	r8, r3
  2ff79e:	f7c9 fc5f 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2ff7a2:	2301      	movs	r3, #1
  2ff7a4:	9301      	str	r3, [sp, #4]
  2ff7a6:	af01      	add	r7, sp, #4
  2ff7a8:	4e47      	ldr	r6, [pc, #284]	(2ff8c8 <_ZN4Data10ActorGetIn4readEP11IStreamBase+0x140>)
  2ff7aa:	783b      	ldrb	r3, [r7, #0]
  2ff7ac:	447e      	add	r6, pc
  2ff7ae:	2b00      	cmp	r3, #0
  2ff7b0:	d10f      	bne.n	2ff7d2 <_ZN4Data10ActorGetIn4readEP11IStreamBase+0x4a>
  2ff7b2:	4643      	mov	r3, r8
  2ff7b4:	1de2      	adds	r2, r4, #7
  2ff7b6:	7810      	ldrb	r0, [r2, #0]
  2ff7b8:	7819      	ldrb	r1, [r3, #0]
  2ff7ba:	4041      	eors	r1, r0
  2ff7bc:	7019      	strb	r1, [r3, #0]
  2ff7be:	7810      	ldrb	r0, [r2, #0]
  2ff7c0:	4041      	eors	r1, r0
  2ff7c2:	7011      	strb	r1, [r2, #0]
  2ff7c4:	7818      	ldrb	r0, [r3, #0]
  2ff7c6:	3a01      	subs	r2, #1
  2ff7c8:	4041      	eors	r1, r0
  2ff7ca:	7019      	strb	r1, [r3, #0]
  2ff7cc:	3301      	adds	r3, #1
  2ff7ce:	4293      	cmp	r3, r2
  2ff7d0:	d3f1      	bcc.n	2ff7b6 <_ZN4Data10ActorGetIn4readEP11IStreamBase+0x2e>
  2ff7d2:	1c21      	adds	r1, r4, #0
  2ff7d4:	3108      	adds	r1, #8
  2ff7d6:	1c28      	adds	r0, r5, #0
  2ff7d8:	f7eb fd52 	bl	2eb280 <_ZN12StreamReader6readAsIbEEvP11IStreamBasePT_>
  2ff7dc:	1c21      	adds	r1, r4, #0
  2ff7de:	3109      	adds	r1, #9
  2ff7e0:	1c28      	adds	r0, r5, #0
  2ff7e2:	f7eb fd4d 	bl	2eb280 <_ZN12StreamReader6readAsIbEEvP11IStreamBasePT_>
  2ff7e6:	230c      	movs	r3, #12
  2ff7e8:	191b      	adds	r3, r3, r4
  2ff7ea:	1c19      	adds	r1, r3, #0
  2ff7ec:	1c28      	adds	r0, r5, #0
  2ff7ee:	4698      	mov	r8, r3
  2ff7f0:	f7c9 fc3e 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  2ff7f4:	2301      	movs	r3, #1
  2ff7f6:	9301      	str	r3, [sp, #4]
  2ff7f8:	783b      	ldrb	r3, [r7, #0]
  2ff7fa:	2b00      	cmp	r3, #0
  2ff7fc:	d110      	bne.n	2ff820 <_ZN4Data10ActorGetIn4readEP11IStreamBase+0x98>
  2ff7fe:	1c22      	adds	r2, r4, #0
  2ff800:	4643      	mov	r3, r8
  2ff802:	320f      	adds	r2, #15
  2ff804:	7810      	ldrb	r0, [r2, #0]
  2ff806:	7819      	ldrb	r1, [r3, #0]
  2ff808:	4041      	eors	r1, r0
  2ff80a:	7019      	strb	r1, [r3, #0]
  2ff80c:	7810      	ldrb	r0, [r2, #0]
  2ff80e:	4041      	eors	r1, r0
  2ff810:	7011      	strb	r1, [r2, #0]
  2ff812:	7818      	ldrb	r0, [r3, #0]
  2ff814:	3a01      	subs	r2, #1
  2ff816:	4041      	eors	r1, r0
  2ff818:	7019      	strb	r1, [r3, #0]
  2ff81a:	3301      	adds	r3, #1
  2ff81c:	4293      	cmp	r3, r2
  2ff81e:	d3f1      	bcc.n	2ff804 <_ZN4Data10ActorGetIn4readEP11IStreamBase+0x7c>
  2ff820:	6920      	ldr	r0, [r4, #16]
  2ff822:	2800      	cmp	r0, #0
  2ff824:	d001      	beq.n	2ff82a <_ZN4Data10ActorGetIn4readEP11IStreamBase+0xa2>
  2ff826:	f781 fdf7 	bl	281418 <_ZdaPv>
  2ff82a:	4b28      	ldr	r3, [pc, #160]	(2ff8cc <_ZN4Data10ActorGetIn4readEP11IStreamBase+0x144>)
  2ff82c:	68e0      	ldr	r0, [r4, #12]
  2ff82e:	4a28      	ldr	r2, [pc, #160]	(2ff8d0 <_ZN4Data10ActorGetIn4readEP11IStreamBase+0x148>)
  2ff830:	18f1      	adds	r1, r6, r3
  2ff832:	3001      	adds	r0, #1
  2ff834:	4698      	mov	r8, r3
  2ff836:	2302      	movs	r3, #2
  2ff838:	f781 fe72 	bl	281520 <_Z11CustomAllocjPKcii>
  2ff83c:	68e2      	ldr	r2, [r4, #12]
  2ff83e:	1c01      	adds	r1, r0, #0
  2ff840:	6120      	str	r0, [r4, #16]
  2ff842:	2300      	movs	r3, #0
  2ff844:	1c28      	adds	r0, r5, #0
  2ff846:	f782 f81f 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  2ff84a:	68e3      	ldr	r3, [r4, #12]
  2ff84c:	6922      	ldr	r2, [r4, #16]
  2ff84e:	2100      	movs	r1, #0
  2ff850:	1c28      	adds	r0, r5, #0
  2ff852:	54d1      	strb	r1, [r2, r3]
  2ff854:	2314      	movs	r3, #20
  2ff856:	191b      	adds	r3, r3, r4
  2ff858:	1c19      	adds	r1, r3, #0
  2ff85a:	469a      	mov	sl, r3
  2ff85c:	f7c9 fc08 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  2ff860:	2301      	movs	r3, #1
  2ff862:	9301      	str	r3, [sp, #4]
  2ff864:	783b      	ldrb	r3, [r7, #0]
  2ff866:	2b00      	cmp	r3, #0
  2ff868:	d110      	bne.n	2ff88c <_ZN4Data10ActorGetIn4readEP11IStreamBase+0x104>
  2ff86a:	1c22      	adds	r2, r4, #0
  2ff86c:	4653      	mov	r3, sl
  2ff86e:	3217      	adds	r2, #23
  2ff870:	7810      	ldrb	r0, [r2, #0]
  2ff872:	7819      	ldrb	r1, [r3, #0]
  2ff874:	4041      	eors	r1, r0
  2ff876:	7019      	strb	r1, [r3, #0]
  2ff878:	7810      	ldrb	r0, [r2, #0]
  2ff87a:	4041      	eors	r1, r0
  2ff87c:	7011      	strb	r1, [r2, #0]
  2ff87e:	7818      	ldrb	r0, [r3, #0]
  2ff880:	3a01      	subs	r2, #1
  2ff882:	4041      	eors	r1, r0
  2ff884:	7019      	strb	r1, [r3, #0]
  2ff886:	3301      	adds	r3, #1
  2ff888:	4293      	cmp	r3, r2
  2ff88a:	d3f1      	bcc.n	2ff870 <_ZN4Data10ActorGetIn4readEP11IStreamBase+0xe8>
  2ff88c:	69a0      	ldr	r0, [r4, #24]
  2ff88e:	2800      	cmp	r0, #0
  2ff890:	d001      	beq.n	2ff896 <_ZN4Data10ActorGetIn4readEP11IStreamBase+0x10e>
  2ff892:	f781 fdc1 	bl	281418 <_ZdaPv>
  2ff896:	6960      	ldr	r0, [r4, #20]
  2ff898:	4643      	mov	r3, r8
  2ff89a:	18f1      	adds	r1, r6, r3
  2ff89c:	4a0d      	ldr	r2, [pc, #52]	(2ff8d4 <_ZN4Data10ActorGetIn4readEP11IStreamBase+0x14c>)
  2ff89e:	2302      	movs	r3, #2
  2ff8a0:	3001      	adds	r0, #1
  2ff8a2:	f781 fe3d 	bl	281520 <_Z11CustomAllocjPKcii>
  2ff8a6:	6962      	ldr	r2, [r4, #20]
  2ff8a8:	1c01      	adds	r1, r0, #0
  2ff8aa:	61a0      	str	r0, [r4, #24]
  2ff8ac:	2300      	movs	r3, #0
  2ff8ae:	1c28      	adds	r0, r5, #0
  2ff8b0:	f781 ffea 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  2ff8b4:	69a2      	ldr	r2, [r4, #24]
  2ff8b6:	6963      	ldr	r3, [r4, #20]
  2ff8b8:	2100      	movs	r1, #0
  2ff8ba:	b003      	add	sp, #12
  2ff8bc:	54d1      	strb	r1, [r2, r3]
  2ff8be:	bc0c      	pop	{r2, r3}
  2ff8c0:	4690      	mov	r8, r2
  2ff8c2:	469a      	mov	sl, r3
  2ff8c4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2ff8c6:	46c0      	nop			(mov r8, r8)
  2ff8c8:	003743d8 	.word	0x003743d8
  2ff8cc:	fff48c6c 	.word	0xfff48c6c
  2ff8d0:	000001f3 	.word	0x000001f3
  2ff8d4:	000001fd 	.word	0x000001fd
