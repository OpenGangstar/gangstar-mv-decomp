/* _ZN13ScriptCommandIN4Data21PlayerRestorePositionEE8readDataEP11IStreamBase
 * ScriptCommand<Data::PlayerRestorePosition>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67407
 * Address: 0x002fee39  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67407
 * Status: analysis listing
 */

002fee38 <_ZN13ScriptCommandIN4Data21PlayerRestorePositionEE8readDataEP11IStreamBase>:
  2fee38:	b530      	push	{r4, r5, lr}
  2fee3a:	1c05      	adds	r5, r0, #0
  2fee3c:	350c      	adds	r5, #12
  2fee3e:	b083      	sub	sp, #12
  2fee40:	1c04      	adds	r4, r0, #0
  2fee42:	1c08      	adds	r0, r1, #0
  2fee44:	1c29      	adds	r1, r5, #0
  2fee46:	f7ca f90b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fee4a:	2301      	movs	r3, #1
  2fee4c:	9301      	str	r3, [sp, #4]
  2fee4e:	ab01      	add	r3, sp, #4
  2fee50:	781b      	ldrb	r3, [r3, #0]
  2fee52:	2b00      	cmp	r3, #0
  2fee54:	d10e      	bne.n	2fee74 <_ZN13ScriptCommandIN4Data21PlayerRestorePositionEE8readDataEP11IStreamBase+0x3c>
  2fee56:	340f      	adds	r4, #15
  2fee58:	7822      	ldrb	r2, [r4, #0]
  2fee5a:	782b      	ldrb	r3, [r5, #0]
  2fee5c:	4053      	eors	r3, r2
  2fee5e:	702b      	strb	r3, [r5, #0]
  2fee60:	7822      	ldrb	r2, [r4, #0]
  2fee62:	4053      	eors	r3, r2
  2fee64:	7023      	strb	r3, [r4, #0]
  2fee66:	782a      	ldrb	r2, [r5, #0]
  2fee68:	3c01      	subs	r4, #1
  2fee6a:	4053      	eors	r3, r2
  2fee6c:	702b      	strb	r3, [r5, #0]
  2fee6e:	3501      	adds	r5, #1
  2fee70:	42a5      	cmp	r5, r4
  2fee72:	d3f1      	bcc.n	2fee58 <_ZN13ScriptCommandIN4Data21PlayerRestorePositionEE8readDataEP11IStreamBase+0x20>
  2fee74:	b003      	add	sp, #12
  2fee76:	bd30      	pop	{r4, r5, pc}
