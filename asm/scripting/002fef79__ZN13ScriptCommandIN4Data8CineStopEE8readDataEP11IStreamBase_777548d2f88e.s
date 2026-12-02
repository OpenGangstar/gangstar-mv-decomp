/* _ZN13ScriptCommandIN4Data8CineStopEE8readDataEP11IStreamBase
 * ScriptCommand<Data::CineStop>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63199
 * Address: 0x002fef79  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63199
 * Status: analysis listing
 */

002fef78 <_ZN13ScriptCommandIN4Data8CineStopEE8readDataEP11IStreamBase>:
  2fef78:	b530      	push	{r4, r5, lr}
  2fef7a:	1c05      	adds	r5, r0, #0
  2fef7c:	350c      	adds	r5, #12
  2fef7e:	b083      	sub	sp, #12
  2fef80:	1c04      	adds	r4, r0, #0
  2fef82:	1c08      	adds	r0, r1, #0
  2fef84:	1c29      	adds	r1, r5, #0
  2fef86:	f7ca f86b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fef8a:	2301      	movs	r3, #1
  2fef8c:	9301      	str	r3, [sp, #4]
  2fef8e:	ab01      	add	r3, sp, #4
  2fef90:	781b      	ldrb	r3, [r3, #0]
  2fef92:	2b00      	cmp	r3, #0
  2fef94:	d10e      	bne.n	2fefb4 <_ZN13ScriptCommandIN4Data8CineStopEE8readDataEP11IStreamBase+0x3c>
  2fef96:	340f      	adds	r4, #15
  2fef98:	7822      	ldrb	r2, [r4, #0]
  2fef9a:	782b      	ldrb	r3, [r5, #0]
  2fef9c:	4053      	eors	r3, r2
  2fef9e:	702b      	strb	r3, [r5, #0]
  2fefa0:	7822      	ldrb	r2, [r4, #0]
  2fefa2:	4053      	eors	r3, r2
  2fefa4:	7023      	strb	r3, [r4, #0]
  2fefa6:	782a      	ldrb	r2, [r5, #0]
  2fefa8:	3c01      	subs	r4, #1
  2fefaa:	4053      	eors	r3, r2
  2fefac:	702b      	strb	r3, [r5, #0]
  2fefae:	3501      	adds	r5, #1
  2fefb0:	42a5      	cmp	r5, r4
  2fefb2:	d3f1      	bcc.n	2fef98 <_ZN13ScriptCommandIN4Data8CineStopEE8readDataEP11IStreamBase+0x20>
  2fefb4:	b003      	add	sp, #12
  2fefb6:	bd30      	pop	{r4, r5, pc}
