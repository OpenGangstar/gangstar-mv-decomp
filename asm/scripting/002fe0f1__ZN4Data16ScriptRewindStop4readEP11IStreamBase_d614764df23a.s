/* _ZN4Data16ScriptRewindStop4readEP11IStreamBase
 * Data::ScriptRewindStop::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63459
 * Address: 0x002fe0f1  Size: 0x3e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ScriptRewindStop
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63459
 * Status: analysis listing
 */

002fe0f0 <_ZN4Data16ScriptRewindStop4readEP11IStreamBase>:
  2fe0f0:	b530      	push	{r4, r5, lr}
  2fe0f2:	1d05      	adds	r5, r0, #4
  2fe0f4:	b083      	sub	sp, #12
  2fe0f6:	1c04      	adds	r4, r0, #0
  2fe0f8:	1c08      	adds	r0, r1, #0
  2fe0fa:	1c29      	adds	r1, r5, #0
  2fe0fc:	f7ca ffb0 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe100:	2301      	movs	r3, #1
  2fe102:	9301      	str	r3, [sp, #4]
  2fe104:	ab01      	add	r3, sp, #4
  2fe106:	781b      	ldrb	r3, [r3, #0]
  2fe108:	2b00      	cmp	r3, #0
  2fe10a:	d10e      	bne.n	2fe12a <_ZN4Data16ScriptRewindStop4readEP11IStreamBase+0x3a>
  2fe10c:	3407      	adds	r4, #7
  2fe10e:	7822      	ldrb	r2, [r4, #0]
  2fe110:	782b      	ldrb	r3, [r5, #0]
  2fe112:	4053      	eors	r3, r2
  2fe114:	702b      	strb	r3, [r5, #0]
  2fe116:	7822      	ldrb	r2, [r4, #0]
  2fe118:	4053      	eors	r3, r2
  2fe11a:	7023      	strb	r3, [r4, #0]
  2fe11c:	782a      	ldrb	r2, [r5, #0]
  2fe11e:	3c01      	subs	r4, #1
  2fe120:	4053      	eors	r3, r2
  2fe122:	702b      	strb	r3, [r5, #0]
  2fe124:	3501      	adds	r5, #1
  2fe126:	42a5      	cmp	r5, r4
  2fe128:	d3f1      	bcc.n	2fe10e <_ZN4Data16ScriptRewindStop4readEP11IStreamBase+0x1e>
  2fe12a:	b003      	add	sp, #12
  2fe12c:	bd30      	pop	{r4, r5, pc}
