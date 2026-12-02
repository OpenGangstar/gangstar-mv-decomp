/* _ZN13ScriptCommandIN4Data8GameSaveEE8readDataEP11IStreamBase
 * ScriptCommand<Data::GameSave>::readData(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65990
 * Address: 0x002fef39  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65990
 * Status: analysis listing
 */

002fef38 <_ZN13ScriptCommandIN4Data8GameSaveEE8readDataEP11IStreamBase>:
  2fef38:	b530      	push	{r4, r5, lr}
  2fef3a:	1c05      	adds	r5, r0, #0
  2fef3c:	350c      	adds	r5, #12
  2fef3e:	b083      	sub	sp, #12
  2fef40:	1c04      	adds	r4, r0, #0
  2fef42:	1c08      	adds	r0, r1, #0
  2fef44:	1c29      	adds	r1, r5, #0
  2fef46:	f7ca f88b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fef4a:	2301      	movs	r3, #1
  2fef4c:	9301      	str	r3, [sp, #4]
  2fef4e:	ab01      	add	r3, sp, #4
  2fef50:	781b      	ldrb	r3, [r3, #0]
  2fef52:	2b00      	cmp	r3, #0
  2fef54:	d10e      	bne.n	2fef74 <_ZN13ScriptCommandIN4Data8GameSaveEE8readDataEP11IStreamBase+0x3c>
  2fef56:	340f      	adds	r4, #15
  2fef58:	7822      	ldrb	r2, [r4, #0]
  2fef5a:	782b      	ldrb	r3, [r5, #0]
  2fef5c:	4053      	eors	r3, r2
  2fef5e:	702b      	strb	r3, [r5, #0]
  2fef60:	7822      	ldrb	r2, [r4, #0]
  2fef62:	4053      	eors	r3, r2
  2fef64:	7023      	strb	r3, [r4, #0]
  2fef66:	782a      	ldrb	r2, [r5, #0]
  2fef68:	3c01      	subs	r4, #1
  2fef6a:	4053      	eors	r3, r2
  2fef6c:	702b      	strb	r3, [r5, #0]
  2fef6e:	3501      	adds	r5, #1
  2fef70:	42a5      	cmp	r5, r4
  2fef72:	d3f1      	bcc.n	2fef58 <_ZN13ScriptCommandIN4Data8GameSaveEE8readDataEP11IStreamBase+0x20>
  2fef74:	b003      	add	sp, #12
  2fef76:	bd30      	pop	{r4, r5, pc}
