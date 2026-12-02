/* _ZN13ScriptCommandIN4Data16ScriptRewindStopEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ScriptRewindStop>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53615
 * Address: 0x002fedf9  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53615
 * Status: analysis listing
 */

002fedf8 <_ZN13ScriptCommandIN4Data16ScriptRewindStopEE8readDataEP11IStreamBase>:
  2fedf8:	b530      	push	{r4, r5, lr}
  2fedfa:	1c05      	adds	r5, r0, #0
  2fedfc:	350c      	adds	r5, #12
  2fedfe:	b083      	sub	sp, #12
  2fee00:	1c04      	adds	r4, r0, #0
  2fee02:	1c08      	adds	r0, r1, #0
  2fee04:	1c29      	adds	r1, r5, #0
  2fee06:	f7ca f92b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fee0a:	2301      	movs	r3, #1
  2fee0c:	9301      	str	r3, [sp, #4]
  2fee0e:	ab01      	add	r3, sp, #4
  2fee10:	781b      	ldrb	r3, [r3, #0]
  2fee12:	2b00      	cmp	r3, #0
  2fee14:	d10e      	bne.n	2fee34 <_ZN13ScriptCommandIN4Data16ScriptRewindStopEE8readDataEP11IStreamBase+0x3c>
  2fee16:	340f      	adds	r4, #15
  2fee18:	7822      	ldrb	r2, [r4, #0]
  2fee1a:	782b      	ldrb	r3, [r5, #0]
  2fee1c:	4053      	eors	r3, r2
  2fee1e:	702b      	strb	r3, [r5, #0]
  2fee20:	7822      	ldrb	r2, [r4, #0]
  2fee22:	4053      	eors	r3, r2
  2fee24:	7023      	strb	r3, [r4, #0]
  2fee26:	782a      	ldrb	r2, [r5, #0]
  2fee28:	3c01      	subs	r4, #1
  2fee2a:	4053      	eors	r3, r2
  2fee2c:	702b      	strb	r3, [r5, #0]
  2fee2e:	3501      	adds	r5, #1
  2fee30:	42a5      	cmp	r5, r4
  2fee32:	d3f1      	bcc.n	2fee18 <_ZN13ScriptCommandIN4Data16ScriptRewindStopEE8readDataEP11IStreamBase+0x20>
  2fee34:	b003      	add	sp, #12
  2fee36:	bd30      	pop	{r4, r5, pc}
