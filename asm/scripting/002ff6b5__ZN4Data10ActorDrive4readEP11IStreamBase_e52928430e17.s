/* _ZN4Data10ActorDrive4readEP11IStreamBase
 * Data::ActorDrive::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62508
 * Address: 0x002ff6b5  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorDrive
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62508
 * Status: analysis listing
 */

002ff6b4 <_ZN4Data10ActorDrive4readEP11IStreamBase>:
  2ff6b4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2ff6b6:	4647      	mov	r7, r8
  2ff6b8:	b480      	push	{r7}
  2ff6ba:	1d03      	adds	r3, r0, #4
  2ff6bc:	b082      	sub	sp, #8
  2ff6be:	1c04      	adds	r4, r0, #0
  2ff6c0:	1c0e      	adds	r6, r1, #0
  2ff6c2:	1c08      	adds	r0, r1, #0
  2ff6c4:	1c19      	adds	r1, r3, #0
  2ff6c6:	4698      	mov	r8, r3
  2ff6c8:	f7c9 fcca 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2ff6cc:	2301      	movs	r3, #1
  2ff6ce:	9301      	str	r3, [sp, #4]
  2ff6d0:	af01      	add	r7, sp, #4
  2ff6d2:	4d27      	ldr	r5, [pc, #156]	(2ff770 <_ZN4Data10ActorDrive4readEP11IStreamBase+0xbc>)
  2ff6d4:	783b      	ldrb	r3, [r7, #0]
  2ff6d6:	447d      	add	r5, pc
  2ff6d8:	2b00      	cmp	r3, #0
  2ff6da:	d10f      	bne.n	2ff6fc <_ZN4Data10ActorDrive4readEP11IStreamBase+0x48>
  2ff6dc:	4643      	mov	r3, r8
  2ff6de:	1de2      	adds	r2, r4, #7
  2ff6e0:	7810      	ldrb	r0, [r2, #0]
  2ff6e2:	7819      	ldrb	r1, [r3, #0]
  2ff6e4:	4041      	eors	r1, r0
  2ff6e6:	7019      	strb	r1, [r3, #0]
  2ff6e8:	7810      	ldrb	r0, [r2, #0]
  2ff6ea:	4041      	eors	r1, r0
  2ff6ec:	7011      	strb	r1, [r2, #0]
  2ff6ee:	7818      	ldrb	r0, [r3, #0]
  2ff6f0:	3a01      	subs	r2, #1
  2ff6f2:	4041      	eors	r1, r0
  2ff6f4:	7019      	strb	r1, [r3, #0]
  2ff6f6:	3301      	adds	r3, #1
  2ff6f8:	4293      	cmp	r3, r2
  2ff6fa:	d3f1      	bcc.n	2ff6e0 <_ZN4Data10ActorDrive4readEP11IStreamBase+0x2c>
  2ff6fc:	2308      	movs	r3, #8
  2ff6fe:	191b      	adds	r3, r3, r4
  2ff700:	1c19      	adds	r1, r3, #0
  2ff702:	1c30      	adds	r0, r6, #0
  2ff704:	4698      	mov	r8, r3
  2ff706:	f7c9 fcb3 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  2ff70a:	2301      	movs	r3, #1
  2ff70c:	9301      	str	r3, [sp, #4]
  2ff70e:	783b      	ldrb	r3, [r7, #0]
  2ff710:	2b00      	cmp	r3, #0
  2ff712:	d110      	bne.n	2ff736 <_ZN4Data10ActorDrive4readEP11IStreamBase+0x82>
  2ff714:	1c22      	adds	r2, r4, #0
  2ff716:	4643      	mov	r3, r8
  2ff718:	320b      	adds	r2, #11
  2ff71a:	7810      	ldrb	r0, [r2, #0]
  2ff71c:	7819      	ldrb	r1, [r3, #0]
  2ff71e:	4041      	eors	r1, r0
  2ff720:	7019      	strb	r1, [r3, #0]
  2ff722:	7810      	ldrb	r0, [r2, #0]
  2ff724:	4041      	eors	r1, r0
  2ff726:	7011      	strb	r1, [r2, #0]
  2ff728:	7818      	ldrb	r0, [r3, #0]
  2ff72a:	3a01      	subs	r2, #1
  2ff72c:	4041      	eors	r1, r0
  2ff72e:	7019      	strb	r1, [r3, #0]
  2ff730:	3301      	adds	r3, #1
  2ff732:	4293      	cmp	r3, r2
  2ff734:	d3f1      	bcc.n	2ff71a <_ZN4Data10ActorDrive4readEP11IStreamBase+0x66>
  2ff736:	68e0      	ldr	r0, [r4, #12]
  2ff738:	2800      	cmp	r0, #0
  2ff73a:	d001      	beq.n	2ff740 <_ZN4Data10ActorDrive4readEP11IStreamBase+0x8c>
  2ff73c:	f781 fe6c 	bl	281418 <_ZdaPv>
  2ff740:	68a0      	ldr	r0, [r4, #8]
  2ff742:	490c      	ldr	r1, [pc, #48]	(2ff774 <_ZN4Data10ActorDrive4readEP11IStreamBase+0xc0>)
  2ff744:	4a0c      	ldr	r2, [pc, #48]	(2ff778 <_ZN4Data10ActorDrive4readEP11IStreamBase+0xc4>)
  2ff746:	2302      	movs	r3, #2
  2ff748:	1869      	adds	r1, r5, r1
  2ff74a:	3001      	adds	r0, #1
  2ff74c:	f781 fee8 	bl	281520 <_Z11CustomAllocjPKcii>
  2ff750:	68a2      	ldr	r2, [r4, #8]
  2ff752:	1c01      	adds	r1, r0, #0
  2ff754:	60e0      	str	r0, [r4, #12]
  2ff756:	2300      	movs	r3, #0
  2ff758:	1c30      	adds	r0, r6, #0
  2ff75a:	f782 f895 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  2ff75e:	68e2      	ldr	r2, [r4, #12]
  2ff760:	68a3      	ldr	r3, [r4, #8]
  2ff762:	2100      	movs	r1, #0
  2ff764:	b002      	add	sp, #8
  2ff766:	54d1      	strb	r1, [r2, r3]
  2ff768:	bc04      	pop	{r2}
  2ff76a:	4690      	mov	r8, r2
  2ff76c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2ff76e:	46c0      	nop			(mov r8, r8)
  2ff770:	003744ae 	.word	0x003744ae
  2ff774:	fff48c6c 	.word	0xfff48c6c
  2ff778:	00000117 	.word	0x00000117
