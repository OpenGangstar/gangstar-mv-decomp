/* _ZN4Data15ActorFollowPath4readEP11IStreamBase
 * Data::ActorFollowPath::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49473
 * Address: 0x00300555  Size: 0xc8
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorFollowPath
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49473
 * Status: analysis listing
 */

00300554 <_ZN4Data15ActorFollowPath4readEP11IStreamBase>:
  300554:	b5f0      	push	{r4, r5, r6, r7, lr}
  300556:	4647      	mov	r7, r8
  300558:	b480      	push	{r7}
  30055a:	1d03      	adds	r3, r0, #4
  30055c:	b082      	sub	sp, #8
  30055e:	1c04      	adds	r4, r0, #0
  300560:	1c0e      	adds	r6, r1, #0
  300562:	1c08      	adds	r0, r1, #0
  300564:	1c19      	adds	r1, r3, #0
  300566:	4698      	mov	r8, r3
  300568:	f7c8 fd7a 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30056c:	2301      	movs	r3, #1
  30056e:	9301      	str	r3, [sp, #4]
  300570:	af01      	add	r7, sp, #4
  300572:	4d27      	ldr	r5, [pc, #156]	(300610 <_ZN4Data15ActorFollowPath4readEP11IStreamBase+0xbc>)
  300574:	783b      	ldrb	r3, [r7, #0]
  300576:	447d      	add	r5, pc
  300578:	2b00      	cmp	r3, #0
  30057a:	d10f      	bne.n	30059c <_ZN4Data15ActorFollowPath4readEP11IStreamBase+0x48>
  30057c:	4643      	mov	r3, r8
  30057e:	1de2      	adds	r2, r4, #7
  300580:	7810      	ldrb	r0, [r2, #0]
  300582:	7819      	ldrb	r1, [r3, #0]
  300584:	4041      	eors	r1, r0
  300586:	7019      	strb	r1, [r3, #0]
  300588:	7810      	ldrb	r0, [r2, #0]
  30058a:	4041      	eors	r1, r0
  30058c:	7011      	strb	r1, [r2, #0]
  30058e:	7818      	ldrb	r0, [r3, #0]
  300590:	3a01      	subs	r2, #1
  300592:	4041      	eors	r1, r0
  300594:	7019      	strb	r1, [r3, #0]
  300596:	3301      	adds	r3, #1
  300598:	4293      	cmp	r3, r2
  30059a:	d3f1      	bcc.n	300580 <_ZN4Data15ActorFollowPath4readEP11IStreamBase+0x2c>
  30059c:	2308      	movs	r3, #8
  30059e:	191b      	adds	r3, r3, r4
  3005a0:	1c19      	adds	r1, r3, #0
  3005a2:	1c30      	adds	r0, r6, #0
  3005a4:	4698      	mov	r8, r3
  3005a6:	f7c8 fd63 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  3005aa:	2301      	movs	r3, #1
  3005ac:	9301      	str	r3, [sp, #4]
  3005ae:	783b      	ldrb	r3, [r7, #0]
  3005b0:	2b00      	cmp	r3, #0
  3005b2:	d110      	bne.n	3005d6 <_ZN4Data15ActorFollowPath4readEP11IStreamBase+0x82>
  3005b4:	1c22      	adds	r2, r4, #0
  3005b6:	4643      	mov	r3, r8
  3005b8:	320b      	adds	r2, #11
  3005ba:	7810      	ldrb	r0, [r2, #0]
  3005bc:	7819      	ldrb	r1, [r3, #0]
  3005be:	4041      	eors	r1, r0
  3005c0:	7019      	strb	r1, [r3, #0]
  3005c2:	7810      	ldrb	r0, [r2, #0]
  3005c4:	4041      	eors	r1, r0
  3005c6:	7011      	strb	r1, [r2, #0]
  3005c8:	7818      	ldrb	r0, [r3, #0]
  3005ca:	3a01      	subs	r2, #1
  3005cc:	4041      	eors	r1, r0
  3005ce:	7019      	strb	r1, [r3, #0]
  3005d0:	3301      	adds	r3, #1
  3005d2:	4293      	cmp	r3, r2
  3005d4:	d3f1      	bcc.n	3005ba <_ZN4Data15ActorFollowPath4readEP11IStreamBase+0x66>
  3005d6:	68e0      	ldr	r0, [r4, #12]
  3005d8:	2800      	cmp	r0, #0
  3005da:	d001      	beq.n	3005e0 <_ZN4Data15ActorFollowPath4readEP11IStreamBase+0x8c>
  3005dc:	f780 ff1c 	bl	281418 <_ZdaPv>
  3005e0:	68a0      	ldr	r0, [r4, #8]
  3005e2:	490c      	ldr	r1, [pc, #48]	(300614 <_ZN4Data15ActorFollowPath4readEP11IStreamBase+0xc0>)
  3005e4:	4a0c      	ldr	r2, [pc, #48]	(300618 <_ZN4Data15ActorFollowPath4readEP11IStreamBase+0xc4>)
  3005e6:	2302      	movs	r3, #2
  3005e8:	1869      	adds	r1, r5, r1
  3005ea:	3001      	adds	r0, #1
  3005ec:	f780 ff98 	bl	281520 <_Z11CustomAllocjPKcii>
  3005f0:	68a2      	ldr	r2, [r4, #8]
  3005f2:	1c01      	adds	r1, r0, #0
  3005f4:	60e0      	str	r0, [r4, #12]
  3005f6:	2300      	movs	r3, #0
  3005f8:	1c30      	adds	r0, r6, #0
  3005fa:	f781 f945 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  3005fe:	68e2      	ldr	r2, [r4, #12]
  300600:	68a3      	ldr	r3, [r4, #8]
  300602:	2100      	movs	r1, #0
  300604:	b002      	add	sp, #8
  300606:	54d1      	strb	r1, [r2, r3]
  300608:	bc04      	pop	{r2}
  30060a:	4690      	mov	r8, r2
  30060c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30060e:	46c0      	nop			(mov r8, r8)
  300610:	0037360e 	.word	0x0037360e
  300614:	fff48c6c 	.word	0xfff48c6c
  300618:	000001c9 	.word	0x000001c9
