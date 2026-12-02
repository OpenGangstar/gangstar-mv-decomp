/* _ZN4Data15SystemStopMusic4readEP11IStreamBase
 * Data::SystemStopMusic::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66275
 * Address: 0x003057b1  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::SystemStopMusic
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66275
 * Status: analysis listing
 */

003057b0 <_ZN4Data15SystemStopMusic4readEP11IStreamBase>:
  3057b0:	b5f0      	push	{r4, r5, r6, r7, lr}
  3057b2:	1d07      	adds	r7, r0, #4
  3057b4:	b083      	sub	sp, #12
  3057b6:	1c04      	adds	r4, r0, #0
  3057b8:	1c0e      	adds	r6, r1, #0
  3057ba:	1c08      	adds	r0, r1, #0
  3057bc:	1c39      	adds	r1, r7, #0
  3057be:	f7c3 fc4f 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3057c2:	2301      	movs	r3, #1
  3057c4:	9301      	str	r3, [sp, #4]
  3057c6:	ad01      	add	r5, sp, #4
  3057c8:	782b      	ldrb	r3, [r5, #0]
  3057ca:	2b00      	cmp	r3, #0
  3057cc:	d10e      	bne.n	3057ec <_ZN4Data15SystemStopMusic4readEP11IStreamBase+0x3c>
  3057ce:	1de3      	adds	r3, r4, #7
  3057d0:	7819      	ldrb	r1, [r3, #0]
  3057d2:	783a      	ldrb	r2, [r7, #0]
  3057d4:	404a      	eors	r2, r1
  3057d6:	703a      	strb	r2, [r7, #0]
  3057d8:	7819      	ldrb	r1, [r3, #0]
  3057da:	404a      	eors	r2, r1
  3057dc:	701a      	strb	r2, [r3, #0]
  3057de:	7839      	ldrb	r1, [r7, #0]
  3057e0:	3b01      	subs	r3, #1
  3057e2:	404a      	eors	r2, r1
  3057e4:	703a      	strb	r2, [r7, #0]
  3057e6:	3701      	adds	r7, #1
  3057e8:	429f      	cmp	r7, r3
  3057ea:	d3f1      	bcc.n	3057d0 <_ZN4Data15SystemStopMusic4readEP11IStreamBase+0x20>
  3057ec:	1c27      	adds	r7, r4, #0
  3057ee:	3708      	adds	r7, #8
  3057f0:	1c30      	adds	r0, r6, #0
  3057f2:	1c39      	adds	r1, r7, #0
  3057f4:	f7c3 fc34 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3057f8:	2301      	movs	r3, #1
  3057fa:	9301      	str	r3, [sp, #4]
  3057fc:	782b      	ldrb	r3, [r5, #0]
  3057fe:	2b00      	cmp	r3, #0
  305800:	d10e      	bne.n	305820 <_ZN4Data15SystemStopMusic4readEP11IStreamBase+0x70>
  305802:	340b      	adds	r4, #11
  305804:	7822      	ldrb	r2, [r4, #0]
  305806:	783b      	ldrb	r3, [r7, #0]
  305808:	4053      	eors	r3, r2
  30580a:	703b      	strb	r3, [r7, #0]
  30580c:	7822      	ldrb	r2, [r4, #0]
  30580e:	4053      	eors	r3, r2
  305810:	7023      	strb	r3, [r4, #0]
  305812:	783a      	ldrb	r2, [r7, #0]
  305814:	3c01      	subs	r4, #1
  305816:	4053      	eors	r3, r2
  305818:	703b      	strb	r3, [r7, #0]
  30581a:	3701      	adds	r7, #1
  30581c:	42a7      	cmp	r7, r4
  30581e:	d3f1      	bcc.n	305804 <_ZN4Data15SystemStopMusic4readEP11IStreamBase+0x54>
  305820:	b003      	add	sp, #12
  305822:	bdf0      	pop	{r4, r5, r6, r7, pc}
