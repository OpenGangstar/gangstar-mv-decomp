/* _ZN13ScriptCommandIN4Data19PlayerStorePositionEE8readDataEP11IStreamBase
 * ScriptCommand<Data::PlayerStorePosition>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56178
 * Address: 0x002fee79  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56178
 * Status: analysis listing
 */

002fee78 <_ZN13ScriptCommandIN4Data19PlayerStorePositionEE8readDataEP11IStreamBase>:
  2fee78:	b530      	push	{r4, r5, lr}
  2fee7a:	1c05      	adds	r5, r0, #0
  2fee7c:	350c      	adds	r5, #12
  2fee7e:	b083      	sub	sp, #12
  2fee80:	1c04      	adds	r4, r0, #0
  2fee82:	1c08      	adds	r0, r1, #0
  2fee84:	1c29      	adds	r1, r5, #0
  2fee86:	f7ca f8eb 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fee8a:	2301      	movs	r3, #1
  2fee8c:	9301      	str	r3, [sp, #4]
  2fee8e:	ab01      	add	r3, sp, #4
  2fee90:	781b      	ldrb	r3, [r3, #0]
  2fee92:	2b00      	cmp	r3, #0
  2fee94:	d10e      	bne.n	2feeb4 <_ZN13ScriptCommandIN4Data19PlayerStorePositionEE8readDataEP11IStreamBase+0x3c>
  2fee96:	340f      	adds	r4, #15
  2fee98:	7822      	ldrb	r2, [r4, #0]
  2fee9a:	782b      	ldrb	r3, [r5, #0]
  2fee9c:	4053      	eors	r3, r2
  2fee9e:	702b      	strb	r3, [r5, #0]
  2feea0:	7822      	ldrb	r2, [r4, #0]
  2feea2:	4053      	eors	r3, r2
  2feea4:	7023      	strb	r3, [r4, #0]
  2feea6:	782a      	ldrb	r2, [r5, #0]
  2feea8:	3c01      	subs	r4, #1
  2feeaa:	4053      	eors	r3, r2
  2feeac:	702b      	strb	r3, [r5, #0]
  2feeae:	3501      	adds	r5, #1
  2feeb0:	42a5      	cmp	r5, r4
  2feeb2:	d3f1      	bcc.n	2fee98 <_ZN13ScriptCommandIN4Data19PlayerStorePositionEE8readDataEP11IStreamBase+0x20>
  2feeb4:	b003      	add	sp, #12
  2feeb6:	bd30      	pop	{r4, r5, pc}
