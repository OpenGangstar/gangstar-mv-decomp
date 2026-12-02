/* _ZN4Data18VehicleChasePlayer4readEP11IStreamBase
 * Data::VehicleChasePlayer::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49524
 * Address: 0x00303825  Size: 0x13c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::VehicleChasePlayer
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49524
 * Status: analysis listing
 */

00303824 <_ZN4Data18VehicleChasePlayer4readEP11IStreamBase>:
  303824:	b5f0      	push	{r4, r5, r6, r7, lr}
  303826:	4657      	mov	r7, sl
  303828:	4646      	mov	r6, r8
  30382a:	b4c0      	push	{r6, r7}
  30382c:	1d03      	adds	r3, r0, #4
  30382e:	b083      	sub	sp, #12
  303830:	1c04      	adds	r4, r0, #0
  303832:	1c0d      	adds	r5, r1, #0
  303834:	1c08      	adds	r0, r1, #0
  303836:	1c19      	adds	r1, r3, #0
  303838:	4698      	mov	r8, r3
  30383a:	f7c5 fc11 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30383e:	2301      	movs	r3, #1
  303840:	9301      	str	r3, [sp, #4]
  303842:	af01      	add	r7, sp, #4
  303844:	4e42      	ldr	r6, [pc, #264]	(303950 <_ZN4Data18VehicleChasePlayer4readEP11IStreamBase+0x12c>)
  303846:	783b      	ldrb	r3, [r7, #0]
  303848:	447e      	add	r6, pc
  30384a:	2b00      	cmp	r3, #0
  30384c:	d10f      	bne.n	30386e <_ZN4Data18VehicleChasePlayer4readEP11IStreamBase+0x4a>
  30384e:	4643      	mov	r3, r8
  303850:	1de2      	adds	r2, r4, #7
  303852:	7810      	ldrb	r0, [r2, #0]
  303854:	7819      	ldrb	r1, [r3, #0]
  303856:	4041      	eors	r1, r0
  303858:	7019      	strb	r1, [r3, #0]
  30385a:	7810      	ldrb	r0, [r2, #0]
  30385c:	4041      	eors	r1, r0
  30385e:	7011      	strb	r1, [r2, #0]
  303860:	7818      	ldrb	r0, [r3, #0]
  303862:	3a01      	subs	r2, #1
  303864:	4041      	eors	r1, r0
  303866:	7019      	strb	r1, [r3, #0]
  303868:	3301      	adds	r3, #1
  30386a:	4293      	cmp	r3, r2
  30386c:	d3f1      	bcc.n	303852 <_ZN4Data18VehicleChasePlayer4readEP11IStreamBase+0x2e>
  30386e:	2308      	movs	r3, #8
  303870:	191b      	adds	r3, r3, r4
  303872:	1c19      	adds	r1, r3, #0
  303874:	1c28      	adds	r0, r5, #0
  303876:	4698      	mov	r8, r3
  303878:	f7c5 fbfa 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  30387c:	2301      	movs	r3, #1
  30387e:	9301      	str	r3, [sp, #4]
  303880:	783b      	ldrb	r3, [r7, #0]
  303882:	2b00      	cmp	r3, #0
  303884:	d110      	bne.n	3038a8 <_ZN4Data18VehicleChasePlayer4readEP11IStreamBase+0x84>
  303886:	1c22      	adds	r2, r4, #0
  303888:	4643      	mov	r3, r8
  30388a:	320b      	adds	r2, #11
  30388c:	7810      	ldrb	r0, [r2, #0]
  30388e:	7819      	ldrb	r1, [r3, #0]
  303890:	4041      	eors	r1, r0
  303892:	7019      	strb	r1, [r3, #0]
  303894:	7810      	ldrb	r0, [r2, #0]
  303896:	4041      	eors	r1, r0
  303898:	7011      	strb	r1, [r2, #0]
  30389a:	7818      	ldrb	r0, [r3, #0]
  30389c:	3a01      	subs	r2, #1
  30389e:	4041      	eors	r1, r0
  3038a0:	7019      	strb	r1, [r3, #0]
  3038a2:	3301      	adds	r3, #1
  3038a4:	4293      	cmp	r3, r2
  3038a6:	d3f1      	bcc.n	30388c <_ZN4Data18VehicleChasePlayer4readEP11IStreamBase+0x68>
  3038a8:	68e0      	ldr	r0, [r4, #12]
  3038aa:	2800      	cmp	r0, #0
  3038ac:	d001      	beq.n	3038b2 <_ZN4Data18VehicleChasePlayer4readEP11IStreamBase+0x8e>
  3038ae:	f77d fdb3 	bl	281418 <_ZdaPv>
  3038b2:	4b28      	ldr	r3, [pc, #160]	(303954 <_ZN4Data18VehicleChasePlayer4readEP11IStreamBase+0x130>)
  3038b4:	68a0      	ldr	r0, [r4, #8]
  3038b6:	4a28      	ldr	r2, [pc, #160]	(303958 <_ZN4Data18VehicleChasePlayer4readEP11IStreamBase+0x134>)
  3038b8:	18f1      	adds	r1, r6, r3
  3038ba:	3001      	adds	r0, #1
  3038bc:	4698      	mov	r8, r3
  3038be:	2302      	movs	r3, #2
  3038c0:	f77d fe2e 	bl	281520 <_Z11CustomAllocjPKcii>
  3038c4:	68a2      	ldr	r2, [r4, #8]
  3038c6:	1c01      	adds	r1, r0, #0
  3038c8:	60e0      	str	r0, [r4, #12]
  3038ca:	2300      	movs	r3, #0
  3038cc:	1c28      	adds	r0, r5, #0
  3038ce:	f77d ffdb 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  3038d2:	68a3      	ldr	r3, [r4, #8]
  3038d4:	68e2      	ldr	r2, [r4, #12]
  3038d6:	2100      	movs	r1, #0
  3038d8:	1c28      	adds	r0, r5, #0
  3038da:	54d1      	strb	r1, [r2, r3]
  3038dc:	2310      	movs	r3, #16
  3038de:	191b      	adds	r3, r3, r4
  3038e0:	1c19      	adds	r1, r3, #0
  3038e2:	469a      	mov	sl, r3
  3038e4:	f7c5 fbc4 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  3038e8:	2301      	movs	r3, #1
  3038ea:	9301      	str	r3, [sp, #4]
  3038ec:	783b      	ldrb	r3, [r7, #0]
  3038ee:	2b00      	cmp	r3, #0
  3038f0:	d110      	bne.n	303914 <_ZN4Data18VehicleChasePlayer4readEP11IStreamBase+0xf0>
  3038f2:	1c22      	adds	r2, r4, #0
  3038f4:	4653      	mov	r3, sl
  3038f6:	3213      	adds	r2, #19
  3038f8:	7810      	ldrb	r0, [r2, #0]
  3038fa:	7819      	ldrb	r1, [r3, #0]
  3038fc:	4041      	eors	r1, r0
  3038fe:	7019      	strb	r1, [r3, #0]
  303900:	7810      	ldrb	r0, [r2, #0]
  303902:	4041      	eors	r1, r0
  303904:	7011      	strb	r1, [r2, #0]
  303906:	7818      	ldrb	r0, [r3, #0]
  303908:	3a01      	subs	r2, #1
  30390a:	4041      	eors	r1, r0
  30390c:	7019      	strb	r1, [r3, #0]
  30390e:	3301      	adds	r3, #1
  303910:	4293      	cmp	r3, r2
  303912:	d3f1      	bcc.n	3038f8 <_ZN4Data18VehicleChasePlayer4readEP11IStreamBase+0xd4>
  303914:	6960      	ldr	r0, [r4, #20]
  303916:	2800      	cmp	r0, #0
  303918:	d001      	beq.n	30391e <_ZN4Data18VehicleChasePlayer4readEP11IStreamBase+0xfa>
  30391a:	f77d fd7d 	bl	281418 <_ZdaPv>
  30391e:	6920      	ldr	r0, [r4, #16]
  303920:	4643      	mov	r3, r8
  303922:	18f1      	adds	r1, r6, r3
  303924:	4a0d      	ldr	r2, [pc, #52]	(30395c <_ZN4Data18VehicleChasePlayer4readEP11IStreamBase+0x138>)
  303926:	2302      	movs	r3, #2
  303928:	3001      	adds	r0, #1
  30392a:	f77d fdf9 	bl	281520 <_Z11CustomAllocjPKcii>
  30392e:	6922      	ldr	r2, [r4, #16]
  303930:	1c01      	adds	r1, r0, #0
  303932:	6160      	str	r0, [r4, #20]
  303934:	2300      	movs	r3, #0
  303936:	1c28      	adds	r0, r5, #0
  303938:	f77d ffa6 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  30393c:	6962      	ldr	r2, [r4, #20]
  30393e:	6923      	ldr	r3, [r4, #16]
  303940:	2100      	movs	r1, #0
  303942:	b003      	add	sp, #12
  303944:	54d1      	strb	r1, [r2, r3]
  303946:	bc0c      	pop	{r2, r3}
  303948:	4690      	mov	r8, r2
  30394a:	469a      	mov	sl, r3
  30394c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30394e:	46c0      	nop			(mov r8, r8)
  303950:	0037033c 	.word	0x0037033c
  303954:	fff48c6c 	.word	0xfff48c6c
  303958:	00000b8d 	.word	0x00000b8d
  30395c:	00000b97 	.word	0x00000b97
