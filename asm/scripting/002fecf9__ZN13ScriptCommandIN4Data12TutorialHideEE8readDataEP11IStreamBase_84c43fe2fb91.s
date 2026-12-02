/* _ZN13ScriptCommandIN4Data12TutorialHideEE8readDataEP11IStreamBase
 * ScriptCommand<Data::TutorialHide>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70531
 * Address: 0x002fecf9  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70531
 * Status: analysis listing
 */

002fecf8 <_ZN13ScriptCommandIN4Data12TutorialHideEE8readDataEP11IStreamBase>:
  2fecf8:	b530      	push	{r4, r5, lr}
  2fecfa:	1c05      	adds	r5, r0, #0
  2fecfc:	350c      	adds	r5, #12
  2fecfe:	b083      	sub	sp, #12
  2fed00:	1c04      	adds	r4, r0, #0
  2fed02:	1c08      	adds	r0, r1, #0
  2fed04:	1c29      	adds	r1, r5, #0
  2fed06:	f7ca f9ab 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fed0a:	2301      	movs	r3, #1
  2fed0c:	9301      	str	r3, [sp, #4]
  2fed0e:	ab01      	add	r3, sp, #4
  2fed10:	781b      	ldrb	r3, [r3, #0]
  2fed12:	2b00      	cmp	r3, #0
  2fed14:	d10e      	bne.n	2fed34 <_ZN13ScriptCommandIN4Data12TutorialHideEE8readDataEP11IStreamBase+0x3c>
  2fed16:	340f      	adds	r4, #15
  2fed18:	7822      	ldrb	r2, [r4, #0]
  2fed1a:	782b      	ldrb	r3, [r5, #0]
  2fed1c:	4053      	eors	r3, r2
  2fed1e:	702b      	strb	r3, [r5, #0]
  2fed20:	7822      	ldrb	r2, [r4, #0]
  2fed22:	4053      	eors	r3, r2
  2fed24:	7023      	strb	r3, [r4, #0]
  2fed26:	782a      	ldrb	r2, [r5, #0]
  2fed28:	3c01      	subs	r4, #1
  2fed2a:	4053      	eors	r3, r2
  2fed2c:	702b      	strb	r3, [r5, #0]
  2fed2e:	3501      	adds	r5, #1
  2fed30:	42a5      	cmp	r5, r4
  2fed32:	d3f1      	bcc.n	2fed18 <_ZN13ScriptCommandIN4Data12TutorialHideEE8readDataEP11IStreamBase+0x20>
  2fed34:	b003      	add	sp, #12
  2fed36:	bd30      	pop	{r4, r5, pc}
