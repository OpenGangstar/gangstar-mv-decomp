/* _ZN4Data17ActorFollowTarget4readEP11IStreamBase
 * Data::ActorFollowTarget::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52582
 * Address: 0x00300629  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorFollowTarget
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52582
 * Status: analysis listing
 */

00300628 <_ZN4Data17ActorFollowTarget4readEP11IStreamBase>:
  300628:	b5f0      	push	{r4, r5, r6, r7, lr}
  30062a:	4647      	mov	r7, r8
  30062c:	b480      	push	{r7}
  30062e:	1d03      	adds	r3, r0, #4
  300630:	b082      	sub	sp, #8
  300632:	1c04      	adds	r4, r0, #0
  300634:	1c0e      	adds	r6, r1, #0
  300636:	1c08      	adds	r0, r1, #0
  300638:	1c19      	adds	r1, r3, #0
  30063a:	4698      	mov	r8, r3
  30063c:	f7c8 fd10 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  300640:	2301      	movs	r3, #1
  300642:	9301      	str	r3, [sp, #4]
  300644:	af01      	add	r7, sp, #4
  300646:	4d27      	ldr	r5, [pc, #156]	(3006e4 <_ZN4Data17ActorFollowTarget4readEP11IStreamBase+0xbc>)
  300648:	783b      	ldrb	r3, [r7, #0]
  30064a:	447d      	add	r5, pc
  30064c:	2b00      	cmp	r3, #0
  30064e:	d10f      	bne.n	300670 <_ZN4Data17ActorFollowTarget4readEP11IStreamBase+0x48>
  300650:	4643      	mov	r3, r8
  300652:	1de2      	adds	r2, r4, #7
  300654:	7810      	ldrb	r0, [r2, #0]
  300656:	7819      	ldrb	r1, [r3, #0]
  300658:	4041      	eors	r1, r0
  30065a:	7019      	strb	r1, [r3, #0]
  30065c:	7810      	ldrb	r0, [r2, #0]
  30065e:	4041      	eors	r1, r0
  300660:	7011      	strb	r1, [r2, #0]
  300662:	7818      	ldrb	r0, [r3, #0]
  300664:	3a01      	subs	r2, #1
  300666:	4041      	eors	r1, r0
  300668:	7019      	strb	r1, [r3, #0]
  30066a:	3301      	adds	r3, #1
  30066c:	4293      	cmp	r3, r2
  30066e:	d3f1      	bcc.n	300654 <_ZN4Data17ActorFollowTarget4readEP11IStreamBase+0x2c>
  300670:	2308      	movs	r3, #8
  300672:	191b      	adds	r3, r3, r4
  300674:	1c19      	adds	r1, r3, #0
  300676:	1c30      	adds	r0, r6, #0
  300678:	4698      	mov	r8, r3
  30067a:	f7c8 fcf9 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  30067e:	2301      	movs	r3, #1
  300680:	9301      	str	r3, [sp, #4]
  300682:	783b      	ldrb	r3, [r7, #0]
  300684:	2b00      	cmp	r3, #0
  300686:	d110      	bne.n	3006aa <_ZN4Data17ActorFollowTarget4readEP11IStreamBase+0x82>
  300688:	1c22      	adds	r2, r4, #0
  30068a:	4643      	mov	r3, r8
  30068c:	320b      	adds	r2, #11
  30068e:	7810      	ldrb	r0, [r2, #0]
  300690:	7819      	ldrb	r1, [r3, #0]
  300692:	4041      	eors	r1, r0
  300694:	7019      	strb	r1, [r3, #0]
  300696:	7810      	ldrb	r0, [r2, #0]
  300698:	4041      	eors	r1, r0
  30069a:	7011      	strb	r1, [r2, #0]
  30069c:	7818      	ldrb	r0, [r3, #0]
  30069e:	3a01      	subs	r2, #1
  3006a0:	4041      	eors	r1, r0
  3006a2:	7019      	strb	r1, [r3, #0]
  3006a4:	3301      	adds	r3, #1
  3006a6:	4293      	cmp	r3, r2
  3006a8:	d3f1      	bcc.n	30068e <_ZN4Data17ActorFollowTarget4readEP11IStreamBase+0x66>
  3006aa:	68e0      	ldr	r0, [r4, #12]
  3006ac:	2800      	cmp	r0, #0
  3006ae:	d001      	beq.n	3006b4 <_ZN4Data17ActorFollowTarget4readEP11IStreamBase+0x8c>
  3006b0:	f780 feb2 	bl	281418 <_ZdaPv>
  3006b4:	68a0      	ldr	r0, [r4, #8]
  3006b6:	490c      	ldr	r1, [pc, #48]	(3006e8 <_ZN4Data17ActorFollowTarget4readEP11IStreamBase+0xc0>)
  3006b8:	22ed      	movs	r2, #237
  3006ba:	0052      	lsls	r2, r2, #1
  3006bc:	1869      	adds	r1, r5, r1
  3006be:	2302      	movs	r3, #2
  3006c0:	3001      	adds	r0, #1
  3006c2:	f780 ff2d 	bl	281520 <_Z11CustomAllocjPKcii>
  3006c6:	68a2      	ldr	r2, [r4, #8]
  3006c8:	1c01      	adds	r1, r0, #0
  3006ca:	60e0      	str	r0, [r4, #12]
  3006cc:	2300      	movs	r3, #0
  3006ce:	1c30      	adds	r0, r6, #0
  3006d0:	f781 f8da 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  3006d4:	68e2      	ldr	r2, [r4, #12]
  3006d6:	68a3      	ldr	r3, [r4, #8]
  3006d8:	2100      	movs	r1, #0
  3006da:	b002      	add	sp, #8
  3006dc:	54d1      	strb	r1, [r2, r3]
  3006de:	bc04      	pop	{r2}
  3006e0:	4690      	mov	r8, r2
  3006e2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3006e4:	0037353a 	.word	0x0037353a
  3006e8:	fff48c6c 	.word	0xfff48c6c
