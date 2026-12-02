/* _ZN4Data9StoryWait4readEP11IStreamBase
 * Data::StoryWait::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72411
 * Address: 0x00305679  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::StoryWait
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72411
 * Status: analysis listing
 */

00305678 <_ZN4Data9StoryWait4readEP11IStreamBase>:
  305678:	b5f0      	push	{r4, r5, r6, r7, lr}
  30567a:	1d07      	adds	r7, r0, #4
  30567c:	b083      	sub	sp, #12
  30567e:	1c04      	adds	r4, r0, #0
  305680:	1c0e      	adds	r6, r1, #0
  305682:	1c08      	adds	r0, r1, #0
  305684:	1c39      	adds	r1, r7, #0
  305686:	f7c3 fceb 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30568a:	2301      	movs	r3, #1
  30568c:	9301      	str	r3, [sp, #4]
  30568e:	ad01      	add	r5, sp, #4
  305690:	782b      	ldrb	r3, [r5, #0]
  305692:	2b00      	cmp	r3, #0
  305694:	d10e      	bne.n	3056b4 <_ZN4Data9StoryWait4readEP11IStreamBase+0x3c>
  305696:	1de3      	adds	r3, r4, #7
  305698:	7819      	ldrb	r1, [r3, #0]
  30569a:	783a      	ldrb	r2, [r7, #0]
  30569c:	404a      	eors	r2, r1
  30569e:	703a      	strb	r2, [r7, #0]
  3056a0:	7819      	ldrb	r1, [r3, #0]
  3056a2:	404a      	eors	r2, r1
  3056a4:	701a      	strb	r2, [r3, #0]
  3056a6:	7839      	ldrb	r1, [r7, #0]
  3056a8:	3b01      	subs	r3, #1
  3056aa:	404a      	eors	r2, r1
  3056ac:	703a      	strb	r2, [r7, #0]
  3056ae:	3701      	adds	r7, #1
  3056b0:	429f      	cmp	r7, r3
  3056b2:	d3f1      	bcc.n	305698 <_ZN4Data9StoryWait4readEP11IStreamBase+0x20>
  3056b4:	1c27      	adds	r7, r4, #0
  3056b6:	3708      	adds	r7, #8
  3056b8:	1c30      	adds	r0, r6, #0
  3056ba:	1c39      	adds	r1, r7, #0
  3056bc:	f7c3 fcd0 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3056c0:	2301      	movs	r3, #1
  3056c2:	9301      	str	r3, [sp, #4]
  3056c4:	782b      	ldrb	r3, [r5, #0]
  3056c6:	2b00      	cmp	r3, #0
  3056c8:	d10e      	bne.n	3056e8 <_ZN4Data9StoryWait4readEP11IStreamBase+0x70>
  3056ca:	340b      	adds	r4, #11
  3056cc:	7822      	ldrb	r2, [r4, #0]
  3056ce:	783b      	ldrb	r3, [r7, #0]
  3056d0:	4053      	eors	r3, r2
  3056d2:	703b      	strb	r3, [r7, #0]
  3056d4:	7822      	ldrb	r2, [r4, #0]
  3056d6:	4053      	eors	r3, r2
  3056d8:	7023      	strb	r3, [r4, #0]
  3056da:	783a      	ldrb	r2, [r7, #0]
  3056dc:	3c01      	subs	r4, #1
  3056de:	4053      	eors	r3, r2
  3056e0:	703b      	strb	r3, [r7, #0]
  3056e2:	3701      	adds	r7, #1
  3056e4:	42a7      	cmp	r7, r4
  3056e6:	d3f1      	bcc.n	3056cc <_ZN4Data9StoryWait4readEP11IStreamBase+0x54>
  3056e8:	b003      	add	sp, #12
  3056ea:	bdf0      	pop	{r4, r5, r6, r7, pc}
