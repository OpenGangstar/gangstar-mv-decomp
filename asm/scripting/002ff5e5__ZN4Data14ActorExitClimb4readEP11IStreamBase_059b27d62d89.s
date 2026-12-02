/* _ZN4Data14ActorExitClimb4readEP11IStreamBase
 * Data::ActorExitClimb::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48349
 * Address: 0x002ff5e5  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorExitClimb
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48349
 * Status: analysis listing
 */

002ff5e4 <_ZN4Data14ActorExitClimb4readEP11IStreamBase>:
  2ff5e4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2ff5e6:	4647      	mov	r7, r8
  2ff5e8:	b480      	push	{r7}
  2ff5ea:	1d03      	adds	r3, r0, #4
  2ff5ec:	b082      	sub	sp, #8
  2ff5ee:	1c04      	adds	r4, r0, #0
  2ff5f0:	1c0e      	adds	r6, r1, #0
  2ff5f2:	1c08      	adds	r0, r1, #0
  2ff5f4:	1c19      	adds	r1, r3, #0
  2ff5f6:	4698      	mov	r8, r3
  2ff5f8:	f7c9 fd32 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2ff5fc:	2301      	movs	r3, #1
  2ff5fe:	9301      	str	r3, [sp, #4]
  2ff600:	af01      	add	r7, sp, #4
  2ff602:	4d27      	ldr	r5, [pc, #156]	(2ff6a0 <_ZN4Data14ActorExitClimb4readEP11IStreamBase+0xbc>)
  2ff604:	783b      	ldrb	r3, [r7, #0]
  2ff606:	447d      	add	r5, pc
  2ff608:	2b00      	cmp	r3, #0
  2ff60a:	d10f      	bne.n	2ff62c <_ZN4Data14ActorExitClimb4readEP11IStreamBase+0x48>
  2ff60c:	4643      	mov	r3, r8
  2ff60e:	1de2      	adds	r2, r4, #7
  2ff610:	7810      	ldrb	r0, [r2, #0]
  2ff612:	7819      	ldrb	r1, [r3, #0]
  2ff614:	4041      	eors	r1, r0
  2ff616:	7019      	strb	r1, [r3, #0]
  2ff618:	7810      	ldrb	r0, [r2, #0]
  2ff61a:	4041      	eors	r1, r0
  2ff61c:	7011      	strb	r1, [r2, #0]
  2ff61e:	7818      	ldrb	r0, [r3, #0]
  2ff620:	3a01      	subs	r2, #1
  2ff622:	4041      	eors	r1, r0
  2ff624:	7019      	strb	r1, [r3, #0]
  2ff626:	3301      	adds	r3, #1
  2ff628:	4293      	cmp	r3, r2
  2ff62a:	d3f1      	bcc.n	2ff610 <_ZN4Data14ActorExitClimb4readEP11IStreamBase+0x2c>
  2ff62c:	2308      	movs	r3, #8
  2ff62e:	191b      	adds	r3, r3, r4
  2ff630:	1c19      	adds	r1, r3, #0
  2ff632:	1c30      	adds	r0, r6, #0
  2ff634:	4698      	mov	r8, r3
  2ff636:	f7c9 fd1b 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  2ff63a:	2301      	movs	r3, #1
  2ff63c:	9301      	str	r3, [sp, #4]
  2ff63e:	783b      	ldrb	r3, [r7, #0]
  2ff640:	2b00      	cmp	r3, #0
  2ff642:	d110      	bne.n	2ff666 <_ZN4Data14ActorExitClimb4readEP11IStreamBase+0x82>
  2ff644:	1c22      	adds	r2, r4, #0
  2ff646:	4643      	mov	r3, r8
  2ff648:	320b      	adds	r2, #11
  2ff64a:	7810      	ldrb	r0, [r2, #0]
  2ff64c:	7819      	ldrb	r1, [r3, #0]
  2ff64e:	4041      	eors	r1, r0
  2ff650:	7019      	strb	r1, [r3, #0]
  2ff652:	7810      	ldrb	r0, [r2, #0]
  2ff654:	4041      	eors	r1, r0
  2ff656:	7011      	strb	r1, [r2, #0]
  2ff658:	7818      	ldrb	r0, [r3, #0]
  2ff65a:	3a01      	subs	r2, #1
  2ff65c:	4041      	eors	r1, r0
  2ff65e:	7019      	strb	r1, [r3, #0]
  2ff660:	3301      	adds	r3, #1
  2ff662:	4293      	cmp	r3, r2
  2ff664:	d3f1      	bcc.n	2ff64a <_ZN4Data14ActorExitClimb4readEP11IStreamBase+0x66>
  2ff666:	68e0      	ldr	r0, [r4, #12]
  2ff668:	2800      	cmp	r0, #0
  2ff66a:	d001      	beq.n	2ff670 <_ZN4Data14ActorExitClimb4readEP11IStreamBase+0x8c>
  2ff66c:	f781 fed4 	bl	281418 <_ZdaPv>
  2ff670:	68a0      	ldr	r0, [r4, #8]
  2ff672:	490c      	ldr	r1, [pc, #48]	(2ff6a4 <_ZN4Data14ActorExitClimb4readEP11IStreamBase+0xc0>)
  2ff674:	22c4      	movs	r2, #196
  2ff676:	0052      	lsls	r2, r2, #1
  2ff678:	1869      	adds	r1, r5, r1
  2ff67a:	2302      	movs	r3, #2
  2ff67c:	3001      	adds	r0, #1
  2ff67e:	f781 ff4f 	bl	281520 <_Z11CustomAllocjPKcii>
  2ff682:	68a2      	ldr	r2, [r4, #8]
  2ff684:	1c01      	adds	r1, r0, #0
  2ff686:	60e0      	str	r0, [r4, #12]
  2ff688:	2300      	movs	r3, #0
  2ff68a:	1c30      	adds	r0, r6, #0
  2ff68c:	f782 f8fc 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  2ff690:	68e2      	ldr	r2, [r4, #12]
  2ff692:	68a3      	ldr	r3, [r4, #8]
  2ff694:	2100      	movs	r1, #0
  2ff696:	b002      	add	sp, #8
  2ff698:	54d1      	strb	r1, [r2, r3]
  2ff69a:	bc04      	pop	{r2}
  2ff69c:	4690      	mov	r8, r2
  2ff69e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2ff6a0:	0037457e 	.word	0x0037457e
  2ff6a4:	fff48c6c 	.word	0xfff48c6c
