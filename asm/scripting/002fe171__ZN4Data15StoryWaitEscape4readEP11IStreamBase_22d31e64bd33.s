/* _ZN4Data15StoryWaitEscape4readEP11IStreamBase
 * Data::StoryWaitEscape::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53659
 * Address: 0x002fe171  Size: 0x3e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::StoryWaitEscape
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53659
 * Status: analysis listing
 */

002fe170 <_ZN4Data15StoryWaitEscape4readEP11IStreamBase>:
  2fe170:	b530      	push	{r4, r5, lr}
  2fe172:	1d05      	adds	r5, r0, #4
  2fe174:	b083      	sub	sp, #12
  2fe176:	1c04      	adds	r4, r0, #0
  2fe178:	1c08      	adds	r0, r1, #0
  2fe17a:	1c29      	adds	r1, r5, #0
  2fe17c:	f7ca ff70 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe180:	2301      	movs	r3, #1
  2fe182:	9301      	str	r3, [sp, #4]
  2fe184:	ab01      	add	r3, sp, #4
  2fe186:	781b      	ldrb	r3, [r3, #0]
  2fe188:	2b00      	cmp	r3, #0
  2fe18a:	d10e      	bne.n	2fe1aa <_ZN4Data15StoryWaitEscape4readEP11IStreamBase+0x3a>
  2fe18c:	3407      	adds	r4, #7
  2fe18e:	7822      	ldrb	r2, [r4, #0]
  2fe190:	782b      	ldrb	r3, [r5, #0]
  2fe192:	4053      	eors	r3, r2
  2fe194:	702b      	strb	r3, [r5, #0]
  2fe196:	7822      	ldrb	r2, [r4, #0]
  2fe198:	4053      	eors	r3, r2
  2fe19a:	7023      	strb	r3, [r4, #0]
  2fe19c:	782a      	ldrb	r2, [r5, #0]
  2fe19e:	3c01      	subs	r4, #1
  2fe1a0:	4053      	eors	r3, r2
  2fe1a2:	702b      	strb	r3, [r5, #0]
  2fe1a4:	3501      	adds	r5, #1
  2fe1a6:	42a5      	cmp	r5, r4
  2fe1a8:	d3f1      	bcc.n	2fe18e <_ZN4Data15StoryWaitEscape4readEP11IStreamBase+0x1e>
  2fe1aa:	b003      	add	sp, #12
  2fe1ac:	bd30      	pop	{r4, r5, pc}
