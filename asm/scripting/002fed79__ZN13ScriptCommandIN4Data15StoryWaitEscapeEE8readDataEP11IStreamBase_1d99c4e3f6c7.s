/* _ZN13ScriptCommandIN4Data15StoryWaitEscapeEE8readDataEP11IStreamBase
 * ScriptCommand<Data::StoryWaitEscape>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66774
 * Address: 0x002fed79  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66774
 * Status: analysis listing
 */

002fed78 <_ZN13ScriptCommandIN4Data15StoryWaitEscapeEE8readDataEP11IStreamBase>:
  2fed78:	b530      	push	{r4, r5, lr}
  2fed7a:	1c05      	adds	r5, r0, #0
  2fed7c:	350c      	adds	r5, #12
  2fed7e:	b083      	sub	sp, #12
  2fed80:	1c04      	adds	r4, r0, #0
  2fed82:	1c08      	adds	r0, r1, #0
  2fed84:	1c29      	adds	r1, r5, #0
  2fed86:	f7ca f96b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fed8a:	2301      	movs	r3, #1
  2fed8c:	9301      	str	r3, [sp, #4]
  2fed8e:	ab01      	add	r3, sp, #4
  2fed90:	781b      	ldrb	r3, [r3, #0]
  2fed92:	2b00      	cmp	r3, #0
  2fed94:	d10e      	bne.n	2fedb4 <_ZN13ScriptCommandIN4Data15StoryWaitEscapeEE8readDataEP11IStreamBase+0x3c>
  2fed96:	340f      	adds	r4, #15
  2fed98:	7822      	ldrb	r2, [r4, #0]
  2fed9a:	782b      	ldrb	r3, [r5, #0]
  2fed9c:	4053      	eors	r3, r2
  2fed9e:	702b      	strb	r3, [r5, #0]
  2feda0:	7822      	ldrb	r2, [r4, #0]
  2feda2:	4053      	eors	r3, r2
  2feda4:	7023      	strb	r3, [r4, #0]
  2feda6:	782a      	ldrb	r2, [r5, #0]
  2feda8:	3c01      	subs	r4, #1
  2fedaa:	4053      	eors	r3, r2
  2fedac:	702b      	strb	r3, [r5, #0]
  2fedae:	3501      	adds	r5, #1
  2fedb0:	42a5      	cmp	r5, r4
  2fedb2:	d3f1      	bcc.n	2fed98 <_ZN13ScriptCommandIN4Data15StoryWaitEscapeEE8readDataEP11IStreamBase+0x20>
  2fedb4:	b003      	add	sp, #12
  2fedb6:	bd30      	pop	{r4, r5, pc}
