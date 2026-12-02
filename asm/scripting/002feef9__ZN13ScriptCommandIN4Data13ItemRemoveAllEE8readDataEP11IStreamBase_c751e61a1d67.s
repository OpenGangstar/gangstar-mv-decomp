/* _ZN13ScriptCommandIN4Data13ItemRemoveAllEE8readDataEP11IStreamBase
 * ScriptCommand<Data::ItemRemoveAll>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67002
 * Address: 0x002feef9  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67002
 * Status: analysis listing
 */

002feef8 <_ZN13ScriptCommandIN4Data13ItemRemoveAllEE8readDataEP11IStreamBase>:
  2feef8:	b530      	push	{r4, r5, lr}
  2feefa:	1c05      	adds	r5, r0, #0
  2feefc:	350c      	adds	r5, #12
  2feefe:	b083      	sub	sp, #12
  2fef00:	1c04      	adds	r4, r0, #0
  2fef02:	1c08      	adds	r0, r1, #0
  2fef04:	1c29      	adds	r1, r5, #0
  2fef06:	f7ca f8ab 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fef0a:	2301      	movs	r3, #1
  2fef0c:	9301      	str	r3, [sp, #4]
  2fef0e:	ab01      	add	r3, sp, #4
  2fef10:	781b      	ldrb	r3, [r3, #0]
  2fef12:	2b00      	cmp	r3, #0
  2fef14:	d10e      	bne.n	2fef34 <_ZN13ScriptCommandIN4Data13ItemRemoveAllEE8readDataEP11IStreamBase+0x3c>
  2fef16:	340f      	adds	r4, #15
  2fef18:	7822      	ldrb	r2, [r4, #0]
  2fef1a:	782b      	ldrb	r3, [r5, #0]
  2fef1c:	4053      	eors	r3, r2
  2fef1e:	702b      	strb	r3, [r5, #0]
  2fef20:	7822      	ldrb	r2, [r4, #0]
  2fef22:	4053      	eors	r3, r2
  2fef24:	7023      	strb	r3, [r4, #0]
  2fef26:	782a      	ldrb	r2, [r5, #0]
  2fef28:	3c01      	subs	r4, #1
  2fef2a:	4053      	eors	r3, r2
  2fef2c:	702b      	strb	r3, [r5, #0]
  2fef2e:	3501      	adds	r5, #1
  2fef30:	42a5      	cmp	r5, r4
  2fef32:	d3f1      	bcc.n	2fef18 <_ZN13ScriptCommandIN4Data13ItemRemoveAllEE8readDataEP11IStreamBase+0x20>
  2fef34:	b003      	add	sp, #12
  2fef36:	bd30      	pop	{r4, r5, pc}
