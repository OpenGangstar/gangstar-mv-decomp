/* _ZN13ScriptCommandIN4Data13RaceWaitEndedEE8readDataEP11IStreamBase
 * ScriptCommand<Data::RaceWaitEnded>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71579
 * Address: 0x002fed39  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71579
 * Status: analysis listing
 */

002fed38 <_ZN13ScriptCommandIN4Data13RaceWaitEndedEE8readDataEP11IStreamBase>:
  2fed38:	b530      	push	{r4, r5, lr}
  2fed3a:	1c05      	adds	r5, r0, #0
  2fed3c:	350c      	adds	r5, #12
  2fed3e:	b083      	sub	sp, #12
  2fed40:	1c04      	adds	r4, r0, #0
  2fed42:	1c08      	adds	r0, r1, #0
  2fed44:	1c29      	adds	r1, r5, #0
  2fed46:	f7ca f98b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fed4a:	2301      	movs	r3, #1
  2fed4c:	9301      	str	r3, [sp, #4]
  2fed4e:	ab01      	add	r3, sp, #4
  2fed50:	781b      	ldrb	r3, [r3, #0]
  2fed52:	2b00      	cmp	r3, #0
  2fed54:	d10e      	bne.n	2fed74 <_ZN13ScriptCommandIN4Data13RaceWaitEndedEE8readDataEP11IStreamBase+0x3c>
  2fed56:	340f      	adds	r4, #15
  2fed58:	7822      	ldrb	r2, [r4, #0]
  2fed5a:	782b      	ldrb	r3, [r5, #0]
  2fed5c:	4053      	eors	r3, r2
  2fed5e:	702b      	strb	r3, [r5, #0]
  2fed60:	7822      	ldrb	r2, [r4, #0]
  2fed62:	4053      	eors	r3, r2
  2fed64:	7023      	strb	r3, [r4, #0]
  2fed66:	782a      	ldrb	r2, [r5, #0]
  2fed68:	3c01      	subs	r4, #1
  2fed6a:	4053      	eors	r3, r2
  2fed6c:	702b      	strb	r3, [r5, #0]
  2fed6e:	3501      	adds	r5, #1
  2fed70:	42a5      	cmp	r5, r4
  2fed72:	d3f1      	bcc.n	2fed58 <_ZN13ScriptCommandIN4Data13RaceWaitEndedEE8readDataEP11IStreamBase+0x20>
  2fed74:	b003      	add	sp, #12
  2fed76:	bd30      	pop	{r4, r5, pc}
