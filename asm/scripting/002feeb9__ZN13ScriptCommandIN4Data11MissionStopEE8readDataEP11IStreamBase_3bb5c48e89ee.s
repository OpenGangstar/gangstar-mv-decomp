/* _ZN13ScriptCommandIN4Data11MissionStopEE8readDataEP11IStreamBase
 * ScriptCommand<Data::MissionStop>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72149
 * Address: 0x002feeb9  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72149
 * Status: analysis listing
 */

002feeb8 <_ZN13ScriptCommandIN4Data11MissionStopEE8readDataEP11IStreamBase>:
  2feeb8:	b530      	push	{r4, r5, lr}
  2feeba:	1c05      	adds	r5, r0, #0
  2feebc:	350c      	adds	r5, #12
  2feebe:	b083      	sub	sp, #12
  2feec0:	1c04      	adds	r4, r0, #0
  2feec2:	1c08      	adds	r0, r1, #0
  2feec4:	1c29      	adds	r1, r5, #0
  2feec6:	f7ca f8cb 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2feeca:	2301      	movs	r3, #1
  2feecc:	9301      	str	r3, [sp, #4]
  2feece:	ab01      	add	r3, sp, #4
  2feed0:	781b      	ldrb	r3, [r3, #0]
  2feed2:	2b00      	cmp	r3, #0
  2feed4:	d10e      	bne.n	2feef4 <_ZN13ScriptCommandIN4Data11MissionStopEE8readDataEP11IStreamBase+0x3c>
  2feed6:	340f      	adds	r4, #15
  2feed8:	7822      	ldrb	r2, [r4, #0]
  2feeda:	782b      	ldrb	r3, [r5, #0]
  2feedc:	4053      	eors	r3, r2
  2feede:	702b      	strb	r3, [r5, #0]
  2feee0:	7822      	ldrb	r2, [r4, #0]
  2feee2:	4053      	eors	r3, r2
  2feee4:	7023      	strb	r3, [r4, #0]
  2feee6:	782a      	ldrb	r2, [r5, #0]
  2feee8:	3c01      	subs	r4, #1
  2feeea:	4053      	eors	r3, r2
  2feeec:	702b      	strb	r3, [r5, #0]
  2feeee:	3501      	adds	r5, #1
  2feef0:	42a5      	cmp	r5, r4
  2feef2:	d3f1      	bcc.n	2feed8 <_ZN13ScriptCommandIN4Data11MissionStopEE8readDataEP11IStreamBase+0x20>
  2feef4:	b003      	add	sp, #12
  2feef6:	bd30      	pop	{r4, r5, pc}
