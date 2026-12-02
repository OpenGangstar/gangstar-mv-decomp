/* _ZN4Data15StoryRemAllFail4readEP11IStreamBase
 * Data::StoryRemAllFail::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65123
 * Address: 0x002fe131  Size: 0x3e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::StoryRemAllFail
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65123
 * Status: analysis listing
 */

002fe130 <_ZN4Data15StoryRemAllFail4readEP11IStreamBase>:
  2fe130:	b530      	push	{r4, r5, lr}
  2fe132:	1d05      	adds	r5, r0, #4
  2fe134:	b083      	sub	sp, #12
  2fe136:	1c04      	adds	r4, r0, #0
  2fe138:	1c08      	adds	r0, r1, #0
  2fe13a:	1c29      	adds	r1, r5, #0
  2fe13c:	f7ca ff90 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe140:	2301      	movs	r3, #1
  2fe142:	9301      	str	r3, [sp, #4]
  2fe144:	ab01      	add	r3, sp, #4
  2fe146:	781b      	ldrb	r3, [r3, #0]
  2fe148:	2b00      	cmp	r3, #0
  2fe14a:	d10e      	bne.n	2fe16a <_ZN4Data15StoryRemAllFail4readEP11IStreamBase+0x3a>
  2fe14c:	3407      	adds	r4, #7
  2fe14e:	7822      	ldrb	r2, [r4, #0]
  2fe150:	782b      	ldrb	r3, [r5, #0]
  2fe152:	4053      	eors	r3, r2
  2fe154:	702b      	strb	r3, [r5, #0]
  2fe156:	7822      	ldrb	r2, [r4, #0]
  2fe158:	4053      	eors	r3, r2
  2fe15a:	7023      	strb	r3, [r4, #0]
  2fe15c:	782a      	ldrb	r2, [r5, #0]
  2fe15e:	3c01      	subs	r4, #1
  2fe160:	4053      	eors	r3, r2
  2fe162:	702b      	strb	r3, [r5, #0]
  2fe164:	3501      	adds	r5, #1
  2fe166:	42a5      	cmp	r5, r4
  2fe168:	d3f1      	bcc.n	2fe14e <_ZN4Data15StoryRemAllFail4readEP11IStreamBase+0x1e>
  2fe16a:	b003      	add	sp, #12
  2fe16c:	bd30      	pop	{r4, r5, pc}
