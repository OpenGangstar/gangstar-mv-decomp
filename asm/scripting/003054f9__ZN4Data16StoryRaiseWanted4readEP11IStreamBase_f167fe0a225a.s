/* _ZN4Data16StoryRaiseWanted4readEP11IStreamBase
 * Data::StoryRaiseWanted::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60539
 * Address: 0x003054f9  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::StoryRaiseWanted
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60539
 * Status: analysis listing
 */

003054f8 <_ZN4Data16StoryRaiseWanted4readEP11IStreamBase>:
  3054f8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3054fa:	1d07      	adds	r7, r0, #4
  3054fc:	b083      	sub	sp, #12
  3054fe:	1c04      	adds	r4, r0, #0
  305500:	1c0e      	adds	r6, r1, #0
  305502:	1c08      	adds	r0, r1, #0
  305504:	1c39      	adds	r1, r7, #0
  305506:	f7c3 fdab 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  30550a:	2301      	movs	r3, #1
  30550c:	9301      	str	r3, [sp, #4]
  30550e:	ad01      	add	r5, sp, #4
  305510:	782b      	ldrb	r3, [r5, #0]
  305512:	2b00      	cmp	r3, #0
  305514:	d10e      	bne.n	305534 <_ZN4Data16StoryRaiseWanted4readEP11IStreamBase+0x3c>
  305516:	1de3      	adds	r3, r4, #7
  305518:	7819      	ldrb	r1, [r3, #0]
  30551a:	783a      	ldrb	r2, [r7, #0]
  30551c:	404a      	eors	r2, r1
  30551e:	703a      	strb	r2, [r7, #0]
  305520:	7819      	ldrb	r1, [r3, #0]
  305522:	404a      	eors	r2, r1
  305524:	701a      	strb	r2, [r3, #0]
  305526:	7839      	ldrb	r1, [r7, #0]
  305528:	3b01      	subs	r3, #1
  30552a:	404a      	eors	r2, r1
  30552c:	703a      	strb	r2, [r7, #0]
  30552e:	3701      	adds	r7, #1
  305530:	429f      	cmp	r7, r3
  305532:	d3f1      	bcc.n	305518 <_ZN4Data16StoryRaiseWanted4readEP11IStreamBase+0x20>
  305534:	1c27      	adds	r7, r4, #0
  305536:	3708      	adds	r7, #8
  305538:	1c30      	adds	r0, r6, #0
  30553a:	1c39      	adds	r1, r7, #0
  30553c:	f7c3 fd90 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  305540:	2301      	movs	r3, #1
  305542:	9301      	str	r3, [sp, #4]
  305544:	782b      	ldrb	r3, [r5, #0]
  305546:	2b00      	cmp	r3, #0
  305548:	d10e      	bne.n	305568 <_ZN4Data16StoryRaiseWanted4readEP11IStreamBase+0x70>
  30554a:	340b      	adds	r4, #11
  30554c:	7822      	ldrb	r2, [r4, #0]
  30554e:	783b      	ldrb	r3, [r7, #0]
  305550:	4053      	eors	r3, r2
  305552:	703b      	strb	r3, [r7, #0]
  305554:	7822      	ldrb	r2, [r4, #0]
  305556:	4053      	eors	r3, r2
  305558:	7023      	strb	r3, [r4, #0]
  30555a:	783a      	ldrb	r2, [r7, #0]
  30555c:	3c01      	subs	r4, #1
  30555e:	4053      	eors	r3, r2
  305560:	703b      	strb	r3, [r7, #0]
  305562:	3701      	adds	r7, #1
  305564:	42a7      	cmp	r7, r4
  305566:	d3f1      	bcc.n	30554c <_ZN4Data16StoryRaiseWanted4readEP11IStreamBase+0x54>
  305568:	b003      	add	sp, #12
  30556a:	bdf0      	pop	{r4, r5, r6, r7, pc}
