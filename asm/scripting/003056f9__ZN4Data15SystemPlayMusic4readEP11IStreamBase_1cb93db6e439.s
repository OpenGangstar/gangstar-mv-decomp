/* _ZN4Data15SystemPlayMusic4readEP11IStreamBase
 * Data::SystemPlayMusic::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66605
 * Address: 0x003056f9  Size: 0xaa
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::SystemPlayMusic
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66605
 * Status: analysis listing
 */

003056f8 <_ZN4Data15SystemPlayMusic4readEP11IStreamBase>:
  3056f8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3056fa:	1d07      	adds	r7, r0, #4
  3056fc:	b083      	sub	sp, #12
  3056fe:	1c04      	adds	r4, r0, #0
  305700:	1c0e      	adds	r6, r1, #0
  305702:	1c08      	adds	r0, r1, #0
  305704:	1c39      	adds	r1, r7, #0
  305706:	f7c3 fcab 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30570a:	2301      	movs	r3, #1
  30570c:	9301      	str	r3, [sp, #4]
  30570e:	ad01      	add	r5, sp, #4
  305710:	782b      	ldrb	r3, [r5, #0]
  305712:	2b00      	cmp	r3, #0
  305714:	d10e      	bne.n	305734 <_ZN4Data15SystemPlayMusic4readEP11IStreamBase+0x3c>
  305716:	1de3      	adds	r3, r4, #7
  305718:	7819      	ldrb	r1, [r3, #0]
  30571a:	783a      	ldrb	r2, [r7, #0]
  30571c:	404a      	eors	r2, r1
  30571e:	703a      	strb	r2, [r7, #0]
  305720:	7819      	ldrb	r1, [r3, #0]
  305722:	404a      	eors	r2, r1
  305724:	701a      	strb	r2, [r3, #0]
  305726:	7839      	ldrb	r1, [r7, #0]
  305728:	3b01      	subs	r3, #1
  30572a:	404a      	eors	r2, r1
  30572c:	703a      	strb	r2, [r7, #0]
  30572e:	3701      	adds	r7, #1
  305730:	429f      	cmp	r7, r3
  305732:	d3f1      	bcc.n	305718 <_ZN4Data15SystemPlayMusic4readEP11IStreamBase+0x20>
  305734:	1c27      	adds	r7, r4, #0
  305736:	3708      	adds	r7, #8
  305738:	1c30      	adds	r0, r6, #0
  30573a:	1c39      	adds	r1, r7, #0
  30573c:	f7c3 fc90 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  305740:	2301      	movs	r3, #1
  305742:	9301      	str	r3, [sp, #4]
  305744:	782b      	ldrb	r3, [r5, #0]
  305746:	2b00      	cmp	r3, #0
  305748:	d10f      	bne.n	30576a <_ZN4Data15SystemPlayMusic4readEP11IStreamBase+0x72>
  30574a:	1c23      	adds	r3, r4, #0
  30574c:	330b      	adds	r3, #11
  30574e:	7819      	ldrb	r1, [r3, #0]
  305750:	783a      	ldrb	r2, [r7, #0]
  305752:	404a      	eors	r2, r1
  305754:	703a      	strb	r2, [r7, #0]
  305756:	7819      	ldrb	r1, [r3, #0]
  305758:	404a      	eors	r2, r1
  30575a:	701a      	strb	r2, [r3, #0]
  30575c:	7839      	ldrb	r1, [r7, #0]
  30575e:	3b01      	subs	r3, #1
  305760:	404a      	eors	r2, r1
  305762:	703a      	strb	r2, [r7, #0]
  305764:	3701      	adds	r7, #1
  305766:	429f      	cmp	r7, r3
  305768:	d3f1      	bcc.n	30574e <_ZN4Data15SystemPlayMusic4readEP11IStreamBase+0x56>
  30576a:	1c27      	adds	r7, r4, #0
  30576c:	370c      	adds	r7, #12
  30576e:	1c30      	adds	r0, r6, #0
  305770:	1c39      	adds	r1, r7, #0
  305772:	f7c3 fc75 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  305776:	2301      	movs	r3, #1
  305778:	9301      	str	r3, [sp, #4]
  30577a:	782b      	ldrb	r3, [r5, #0]
  30577c:	2b00      	cmp	r3, #0
  30577e:	d10e      	bne.n	30579e <_ZN4Data15SystemPlayMusic4readEP11IStreamBase+0xa6>
  305780:	340f      	adds	r4, #15
  305782:	7822      	ldrb	r2, [r4, #0]
  305784:	783b      	ldrb	r3, [r7, #0]
  305786:	4053      	eors	r3, r2
  305788:	703b      	strb	r3, [r7, #0]
  30578a:	7822      	ldrb	r2, [r4, #0]
  30578c:	4053      	eors	r3, r2
  30578e:	7023      	strb	r3, [r4, #0]
  305790:	783a      	ldrb	r2, [r7, #0]
  305792:	3c01      	subs	r4, #1
  305794:	4053      	eors	r3, r2
  305796:	703b      	strb	r3, [r7, #0]
  305798:	3701      	adds	r7, #1
  30579a:	42a7      	cmp	r7, r4
  30579c:	d3f1      	bcc.n	305782 <_ZN4Data15SystemPlayMusic4readEP11IStreamBase+0x8a>
  30579e:	b003      	add	sp, #12
  3057a0:	bdf0      	pop	{r4, r5, r6, r7, pc}
