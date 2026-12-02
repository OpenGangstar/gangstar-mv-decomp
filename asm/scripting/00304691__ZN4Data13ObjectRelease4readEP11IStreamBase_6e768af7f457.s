/* _ZN4Data13ObjectRelease4readEP11IStreamBase
 * Data::ObjectRelease::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51722
 * Address: 0x00304691  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectRelease
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51722
 * Status: analysis listing
 */

00304690 <_ZN4Data13ObjectRelease4readEP11IStreamBase>:
  304690:	b5f0      	push	{r4, r5, r6, r7, lr}
  304692:	4647      	mov	r7, r8
  304694:	b480      	push	{r7}
  304696:	1d03      	adds	r3, r0, #4
  304698:	b082      	sub	sp, #8
  30469a:	1c04      	adds	r4, r0, #0
  30469c:	1c0e      	adds	r6, r1, #0
  30469e:	1c08      	adds	r0, r1, #0
  3046a0:	1c19      	adds	r1, r3, #0
  3046a2:	4698      	mov	r8, r3
  3046a4:	f7c4 fcdc 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3046a8:	2301      	movs	r3, #1
  3046aa:	9301      	str	r3, [sp, #4]
  3046ac:	af01      	add	r7, sp, #4
  3046ae:	4d27      	ldr	r5, [pc, #156]	(30474c <_ZN4Data13ObjectRelease4readEP11IStreamBase+0xbc>)
  3046b0:	783b      	ldrb	r3, [r7, #0]
  3046b2:	447d      	add	r5, pc
  3046b4:	2b00      	cmp	r3, #0
  3046b6:	d10f      	bne.n	3046d8 <_ZN4Data13ObjectRelease4readEP11IStreamBase+0x48>
  3046b8:	4643      	mov	r3, r8
  3046ba:	1de2      	adds	r2, r4, #7
  3046bc:	7810      	ldrb	r0, [r2, #0]
  3046be:	7819      	ldrb	r1, [r3, #0]
  3046c0:	4041      	eors	r1, r0
  3046c2:	7019      	strb	r1, [r3, #0]
  3046c4:	7810      	ldrb	r0, [r2, #0]
  3046c6:	4041      	eors	r1, r0
  3046c8:	7011      	strb	r1, [r2, #0]
  3046ca:	7818      	ldrb	r0, [r3, #0]
  3046cc:	3a01      	subs	r2, #1
  3046ce:	4041      	eors	r1, r0
  3046d0:	7019      	strb	r1, [r3, #0]
  3046d2:	3301      	adds	r3, #1
  3046d4:	4293      	cmp	r3, r2
  3046d6:	d3f1      	bcc.n	3046bc <_ZN4Data13ObjectRelease4readEP11IStreamBase+0x2c>
  3046d8:	2308      	movs	r3, #8
  3046da:	191b      	adds	r3, r3, r4
  3046dc:	1c19      	adds	r1, r3, #0
  3046de:	1c30      	adds	r0, r6, #0
  3046e0:	4698      	mov	r8, r3
  3046e2:	f7c4 fcc5 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  3046e6:	2301      	movs	r3, #1
  3046e8:	9301      	str	r3, [sp, #4]
  3046ea:	783b      	ldrb	r3, [r7, #0]
  3046ec:	2b00      	cmp	r3, #0
  3046ee:	d110      	bne.n	304712 <_ZN4Data13ObjectRelease4readEP11IStreamBase+0x82>
  3046f0:	1c22      	adds	r2, r4, #0
  3046f2:	4643      	mov	r3, r8
  3046f4:	320b      	adds	r2, #11
  3046f6:	7810      	ldrb	r0, [r2, #0]
  3046f8:	7819      	ldrb	r1, [r3, #0]
  3046fa:	4041      	eors	r1, r0
  3046fc:	7019      	strb	r1, [r3, #0]
  3046fe:	7810      	ldrb	r0, [r2, #0]
  304700:	4041      	eors	r1, r0
  304702:	7011      	strb	r1, [r2, #0]
  304704:	7818      	ldrb	r0, [r3, #0]
  304706:	3a01      	subs	r2, #1
  304708:	4041      	eors	r1, r0
  30470a:	7019      	strb	r1, [r3, #0]
  30470c:	3301      	adds	r3, #1
  30470e:	4293      	cmp	r3, r2
  304710:	d3f1      	bcc.n	3046f6 <_ZN4Data13ObjectRelease4readEP11IStreamBase+0x66>
  304712:	68e0      	ldr	r0, [r4, #12]
  304714:	2800      	cmp	r0, #0
  304716:	d001      	beq.n	30471c <_ZN4Data13ObjectRelease4readEP11IStreamBase+0x8c>
  304718:	f77c fe7e 	bl	281418 <_ZdaPv>
  30471c:	68a0      	ldr	r0, [r4, #8]
  30471e:	490c      	ldr	r1, [pc, #48]	(304750 <_ZN4Data13ObjectRelease4readEP11IStreamBase+0xc0>)
  304720:	4a0c      	ldr	r2, [pc, #48]	(304754 <_ZN4Data13ObjectRelease4readEP11IStreamBase+0xc4>)
  304722:	2302      	movs	r3, #2
  304724:	1869      	adds	r1, r5, r1
  304726:	3001      	adds	r0, #1
  304728:	f77c fefa 	bl	281520 <_Z11CustomAllocjPKcii>
  30472c:	68a2      	ldr	r2, [r4, #8]
  30472e:	1c01      	adds	r1, r0, #0
  304730:	60e0      	str	r0, [r4, #12]
  304732:	2300      	movs	r3, #0
  304734:	1c30      	adds	r0, r6, #0
  304736:	f77d f8a7 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  30473a:	68e2      	ldr	r2, [r4, #12]
  30473c:	68a3      	ldr	r3, [r4, #8]
  30473e:	2100      	movs	r1, #0
  304740:	b002      	add	sp, #8
  304742:	54d1      	strb	r1, [r2, r3]
  304744:	bc04      	pop	{r2}
  304746:	4690      	mov	r8, r2
  304748:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30474a:	46c0      	nop			(mov r8, r8)
  30474c:	0036f4d2 	.word	0x0036f4d2
  304750:	fff48c6c 	.word	0xfff48c6c
  304754:	000007bc 	.word	0x000007bc
