/* _ZN4Data8GameSave4readEP11IStreamBase
 * Data::GameSave::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64675
 * Address: 0x002fdfb1  Size: 0x3e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::GameSave
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64675
 * Status: analysis listing
 */

002fdfb0 <_ZN4Data8GameSave4readEP11IStreamBase>:
  2fdfb0:	b530      	push	{r4, r5, lr}
  2fdfb2:	1d05      	adds	r5, r0, #4
  2fdfb4:	b083      	sub	sp, #12
  2fdfb6:	1c04      	adds	r4, r0, #0
  2fdfb8:	1c08      	adds	r0, r1, #0
  2fdfba:	1c29      	adds	r1, r5, #0
  2fdfbc:	f7cb f850 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fdfc0:	2301      	movs	r3, #1
  2fdfc2:	9301      	str	r3, [sp, #4]
  2fdfc4:	ab01      	add	r3, sp, #4
  2fdfc6:	781b      	ldrb	r3, [r3, #0]
  2fdfc8:	2b00      	cmp	r3, #0
  2fdfca:	d10e      	bne.n	2fdfea <_ZN4Data8GameSave4readEP11IStreamBase+0x3a>
  2fdfcc:	3407      	adds	r4, #7
  2fdfce:	7822      	ldrb	r2, [r4, #0]
  2fdfd0:	782b      	ldrb	r3, [r5, #0]
  2fdfd2:	4053      	eors	r3, r2
  2fdfd4:	702b      	strb	r3, [r5, #0]
  2fdfd6:	7822      	ldrb	r2, [r4, #0]
  2fdfd8:	4053      	eors	r3, r2
  2fdfda:	7023      	strb	r3, [r4, #0]
  2fdfdc:	782a      	ldrb	r2, [r5, #0]
  2fdfde:	3c01      	subs	r4, #1
  2fdfe0:	4053      	eors	r3, r2
  2fdfe2:	702b      	strb	r3, [r5, #0]
  2fdfe4:	3501      	adds	r5, #1
  2fdfe6:	42a5      	cmp	r5, r4
  2fdfe8:	d3f1      	bcc.n	2fdfce <_ZN4Data8GameSave4readEP11IStreamBase+0x1e>
  2fdfea:	b003      	add	sp, #12
  2fdfec:	bd30      	pop	{r4, r5, pc}
