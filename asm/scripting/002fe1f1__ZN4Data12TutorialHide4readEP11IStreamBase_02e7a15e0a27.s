/* _ZN4Data12TutorialHide4readEP11IStreamBase
 * Data::TutorialHide::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50997
 * Address: 0x002fe1f1  Size: 0x3e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::TutorialHide
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50997
 * Status: analysis listing
 */

002fe1f0 <_ZN4Data12TutorialHide4readEP11IStreamBase>:
  2fe1f0:	b530      	push	{r4, r5, lr}
  2fe1f2:	1d05      	adds	r5, r0, #4
  2fe1f4:	b083      	sub	sp, #12
  2fe1f6:	1c04      	adds	r4, r0, #0
  2fe1f8:	1c08      	adds	r0, r1, #0
  2fe1fa:	1c29      	adds	r1, r5, #0
  2fe1fc:	f7ca ff30 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe200:	2301      	movs	r3, #1
  2fe202:	9301      	str	r3, [sp, #4]
  2fe204:	ab01      	add	r3, sp, #4
  2fe206:	781b      	ldrb	r3, [r3, #0]
  2fe208:	2b00      	cmp	r3, #0
  2fe20a:	d10e      	bne.n	2fe22a <_ZN4Data12TutorialHide4readEP11IStreamBase+0x3a>
  2fe20c:	3407      	adds	r4, #7
  2fe20e:	7822      	ldrb	r2, [r4, #0]
  2fe210:	782b      	ldrb	r3, [r5, #0]
  2fe212:	4053      	eors	r3, r2
  2fe214:	702b      	strb	r3, [r5, #0]
  2fe216:	7822      	ldrb	r2, [r4, #0]
  2fe218:	4053      	eors	r3, r2
  2fe21a:	7023      	strb	r3, [r4, #0]
  2fe21c:	782a      	ldrb	r2, [r5, #0]
  2fe21e:	3c01      	subs	r4, #1
  2fe220:	4053      	eors	r3, r2
  2fe222:	702b      	strb	r3, [r5, #0]
  2fe224:	3501      	adds	r5, #1
  2fe226:	42a5      	cmp	r5, r4
  2fe228:	d3f1      	bcc.n	2fe20e <_ZN4Data12TutorialHide4readEP11IStreamBase+0x1e>
  2fe22a:	b003      	add	sp, #12
  2fe22c:	bd30      	pop	{r4, r5, pc}
