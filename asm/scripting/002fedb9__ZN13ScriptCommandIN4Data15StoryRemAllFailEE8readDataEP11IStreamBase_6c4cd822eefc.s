/* _ZN13ScriptCommandIN4Data15StoryRemAllFailEE8readDataEP11IStreamBase
 * ScriptCommand<Data::StoryRemAllFail>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58020
 * Address: 0x002fedb9  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58020
 * Status: analysis listing
 */

002fedb8 <_ZN13ScriptCommandIN4Data15StoryRemAllFailEE8readDataEP11IStreamBase>:
  2fedb8:	b530      	push	{r4, r5, lr}
  2fedba:	1c05      	adds	r5, r0, #0
  2fedbc:	350c      	adds	r5, #12
  2fedbe:	b083      	sub	sp, #12
  2fedc0:	1c04      	adds	r4, r0, #0
  2fedc2:	1c08      	adds	r0, r1, #0
  2fedc4:	1c29      	adds	r1, r5, #0
  2fedc6:	f7ca f94b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fedca:	2301      	movs	r3, #1
  2fedcc:	9301      	str	r3, [sp, #4]
  2fedce:	ab01      	add	r3, sp, #4
  2fedd0:	781b      	ldrb	r3, [r3, #0]
  2fedd2:	2b00      	cmp	r3, #0
  2fedd4:	d10e      	bne.n	2fedf4 <_ZN13ScriptCommandIN4Data15StoryRemAllFailEE8readDataEP11IStreamBase+0x3c>
  2fedd6:	340f      	adds	r4, #15
  2fedd8:	7822      	ldrb	r2, [r4, #0]
  2fedda:	782b      	ldrb	r3, [r5, #0]
  2feddc:	4053      	eors	r3, r2
  2fedde:	702b      	strb	r3, [r5, #0]
  2fede0:	7822      	ldrb	r2, [r4, #0]
  2fede2:	4053      	eors	r3, r2
  2fede4:	7023      	strb	r3, [r4, #0]
  2fede6:	782a      	ldrb	r2, [r5, #0]
  2fede8:	3c01      	subs	r4, #1
  2fedea:	4053      	eors	r3, r2
  2fedec:	702b      	strb	r3, [r5, #0]
  2fedee:	3501      	adds	r5, #1
  2fedf0:	42a5      	cmp	r5, r4
  2fedf2:	d3f1      	bcc.n	2fedd8 <_ZN13ScriptCommandIN4Data15StoryRemAllFailEE8readDataEP11IStreamBase+0x20>
  2fedf4:	b003      	add	sp, #12
  2fedf6:	bd30      	pop	{r4, r5, pc}
