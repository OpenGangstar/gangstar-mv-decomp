/* _ZN4Data13RaceWaitEnded4readEP11IStreamBase
 * Data::RaceWaitEnded::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69952
 * Address: 0x002fe1b1  Size: 0x3e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::RaceWaitEnded
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69952
 * Status: analysis listing
 */

002fe1b0 <_ZN4Data13RaceWaitEnded4readEP11IStreamBase>:
  2fe1b0:	b530      	push	{r4, r5, lr}
  2fe1b2:	1d05      	adds	r5, r0, #4
  2fe1b4:	b083      	sub	sp, #12
  2fe1b6:	1c04      	adds	r4, r0, #0
  2fe1b8:	1c08      	adds	r0, r1, #0
  2fe1ba:	1c29      	adds	r1, r5, #0
  2fe1bc:	f7ca ff50 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe1c0:	2301      	movs	r3, #1
  2fe1c2:	9301      	str	r3, [sp, #4]
  2fe1c4:	ab01      	add	r3, sp, #4
  2fe1c6:	781b      	ldrb	r3, [r3, #0]
  2fe1c8:	2b00      	cmp	r3, #0
  2fe1ca:	d10e      	bne.n	2fe1ea <_ZN4Data13RaceWaitEnded4readEP11IStreamBase+0x3a>
  2fe1cc:	3407      	adds	r4, #7
  2fe1ce:	7822      	ldrb	r2, [r4, #0]
  2fe1d0:	782b      	ldrb	r3, [r5, #0]
  2fe1d2:	4053      	eors	r3, r2
  2fe1d4:	702b      	strb	r3, [r5, #0]
  2fe1d6:	7822      	ldrb	r2, [r4, #0]
  2fe1d8:	4053      	eors	r3, r2
  2fe1da:	7023      	strb	r3, [r4, #0]
  2fe1dc:	782a      	ldrb	r2, [r5, #0]
  2fe1de:	3c01      	subs	r4, #1
  2fe1e0:	4053      	eors	r3, r2
  2fe1e2:	702b      	strb	r3, [r5, #0]
  2fe1e4:	3501      	adds	r5, #1
  2fe1e6:	42a5      	cmp	r5, r4
  2fe1e8:	d3f1      	bcc.n	2fe1ce <_ZN4Data13RaceWaitEnded4readEP11IStreamBase+0x1e>
  2fe1ea:	b003      	add	sp, #12
  2fe1ec:	bd30      	pop	{r4, r5, pc}
