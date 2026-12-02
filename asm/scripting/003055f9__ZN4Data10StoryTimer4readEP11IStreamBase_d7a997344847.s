/* _ZN4Data10StoryTimer4readEP11IStreamBase
 * Data::StoryTimer::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68513
 * Address: 0x003055f9  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::StoryTimer
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68513
 * Status: analysis listing
 */

003055f8 <_ZN4Data10StoryTimer4readEP11IStreamBase>:
  3055f8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3055fa:	1d07      	adds	r7, r0, #4
  3055fc:	b083      	sub	sp, #12
  3055fe:	1c04      	adds	r4, r0, #0
  305600:	1c0e      	adds	r6, r1, #0
  305602:	1c08      	adds	r0, r1, #0
  305604:	1c39      	adds	r1, r7, #0
  305606:	f7c3 fd2b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30560a:	2301      	movs	r3, #1
  30560c:	9301      	str	r3, [sp, #4]
  30560e:	ad01      	add	r5, sp, #4
  305610:	782b      	ldrb	r3, [r5, #0]
  305612:	2b00      	cmp	r3, #0
  305614:	d10e      	bne.n	305634 <_ZN4Data10StoryTimer4readEP11IStreamBase+0x3c>
  305616:	1de3      	adds	r3, r4, #7
  305618:	7819      	ldrb	r1, [r3, #0]
  30561a:	783a      	ldrb	r2, [r7, #0]
  30561c:	404a      	eors	r2, r1
  30561e:	703a      	strb	r2, [r7, #0]
  305620:	7819      	ldrb	r1, [r3, #0]
  305622:	404a      	eors	r2, r1
  305624:	701a      	strb	r2, [r3, #0]
  305626:	7839      	ldrb	r1, [r7, #0]
  305628:	3b01      	subs	r3, #1
  30562a:	404a      	eors	r2, r1
  30562c:	703a      	strb	r2, [r7, #0]
  30562e:	3701      	adds	r7, #1
  305630:	429f      	cmp	r7, r3
  305632:	d3f1      	bcc.n	305618 <_ZN4Data10StoryTimer4readEP11IStreamBase+0x20>
  305634:	1c27      	adds	r7, r4, #0
  305636:	3708      	adds	r7, #8
  305638:	1c30      	adds	r0, r6, #0
  30563a:	1c39      	adds	r1, r7, #0
  30563c:	f7c3 fd10 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  305640:	2301      	movs	r3, #1
  305642:	9301      	str	r3, [sp, #4]
  305644:	782b      	ldrb	r3, [r5, #0]
  305646:	2b00      	cmp	r3, #0
  305648:	d10e      	bne.n	305668 <_ZN4Data10StoryTimer4readEP11IStreamBase+0x70>
  30564a:	340b      	adds	r4, #11
  30564c:	7822      	ldrb	r2, [r4, #0]
  30564e:	783b      	ldrb	r3, [r7, #0]
  305650:	4053      	eors	r3, r2
  305652:	703b      	strb	r3, [r7, #0]
  305654:	7822      	ldrb	r2, [r4, #0]
  305656:	4053      	eors	r3, r2
  305658:	7023      	strb	r3, [r4, #0]
  30565a:	783a      	ldrb	r2, [r7, #0]
  30565c:	3c01      	subs	r4, #1
  30565e:	4053      	eors	r3, r2
  305660:	703b      	strb	r3, [r7, #0]
  305662:	3701      	adds	r7, #1
  305664:	42a7      	cmp	r7, r4
  305666:	d3f1      	bcc.n	30564c <_ZN4Data10StoryTimer4readEP11IStreamBase+0x54>
  305668:	b003      	add	sp, #12
  30566a:	bdf0      	pop	{r4, r5, r6, r7, pc}
