/* _ZN4Data21PlayerRestorePosition4readEP11IStreamBase
 * Data::PlayerRestorePosition::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67937
 * Address: 0x002fe0b1  Size: 0x3e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::PlayerRestorePosition
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67937
 * Status: analysis listing
 */

002fe0b0 <_ZN4Data21PlayerRestorePosition4readEP11IStreamBase>:
  2fe0b0:	b530      	push	{r4, r5, lr}
  2fe0b2:	1d05      	adds	r5, r0, #4
  2fe0b4:	b083      	sub	sp, #12
  2fe0b6:	1c04      	adds	r4, r0, #0
  2fe0b8:	1c08      	adds	r0, r1, #0
  2fe0ba:	1c29      	adds	r1, r5, #0
  2fe0bc:	f7ca ffd0 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe0c0:	2301      	movs	r3, #1
  2fe0c2:	9301      	str	r3, [sp, #4]
  2fe0c4:	ab01      	add	r3, sp, #4
  2fe0c6:	781b      	ldrb	r3, [r3, #0]
  2fe0c8:	2b00      	cmp	r3, #0
  2fe0ca:	d10e      	bne.n	2fe0ea <_ZN4Data21PlayerRestorePosition4readEP11IStreamBase+0x3a>
  2fe0cc:	3407      	adds	r4, #7
  2fe0ce:	7822      	ldrb	r2, [r4, #0]
  2fe0d0:	782b      	ldrb	r3, [r5, #0]
  2fe0d2:	4053      	eors	r3, r2
  2fe0d4:	702b      	strb	r3, [r5, #0]
  2fe0d6:	7822      	ldrb	r2, [r4, #0]
  2fe0d8:	4053      	eors	r3, r2
  2fe0da:	7023      	strb	r3, [r4, #0]
  2fe0dc:	782a      	ldrb	r2, [r5, #0]
  2fe0de:	3c01      	subs	r4, #1
  2fe0e0:	4053      	eors	r3, r2
  2fe0e2:	702b      	strb	r3, [r5, #0]
  2fe0e4:	3501      	adds	r5, #1
  2fe0e6:	42a5      	cmp	r5, r4
  2fe0e8:	d3f1      	bcc.n	2fe0ce <_ZN4Data21PlayerRestorePosition4readEP11IStreamBase+0x1e>
  2fe0ea:	b003      	add	sp, #12
  2fe0ec:	bd30      	pop	{r4, r5, pc}
