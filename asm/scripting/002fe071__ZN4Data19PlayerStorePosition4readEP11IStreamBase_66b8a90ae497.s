/* _ZN4Data19PlayerStorePosition4readEP11IStreamBase
 * Data::PlayerStorePosition::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67308
 * Address: 0x002fe071  Size: 0x3e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::PlayerStorePosition
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67308
 * Status: analysis listing
 */

002fe070 <_ZN4Data19PlayerStorePosition4readEP11IStreamBase>:
  2fe070:	b530      	push	{r4, r5, lr}
  2fe072:	1d05      	adds	r5, r0, #4
  2fe074:	b083      	sub	sp, #12
  2fe076:	1c04      	adds	r4, r0, #0
  2fe078:	1c08      	adds	r0, r1, #0
  2fe07a:	1c29      	adds	r1, r5, #0
  2fe07c:	f7ca fff0 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe080:	2301      	movs	r3, #1
  2fe082:	9301      	str	r3, [sp, #4]
  2fe084:	ab01      	add	r3, sp, #4
  2fe086:	781b      	ldrb	r3, [r3, #0]
  2fe088:	2b00      	cmp	r3, #0
  2fe08a:	d10e      	bne.n	2fe0aa <_ZN4Data19PlayerStorePosition4readEP11IStreamBase+0x3a>
  2fe08c:	3407      	adds	r4, #7
  2fe08e:	7822      	ldrb	r2, [r4, #0]
  2fe090:	782b      	ldrb	r3, [r5, #0]
  2fe092:	4053      	eors	r3, r2
  2fe094:	702b      	strb	r3, [r5, #0]
  2fe096:	7822      	ldrb	r2, [r4, #0]
  2fe098:	4053      	eors	r3, r2
  2fe09a:	7023      	strb	r3, [r4, #0]
  2fe09c:	782a      	ldrb	r2, [r5, #0]
  2fe09e:	3c01      	subs	r4, #1
  2fe0a0:	4053      	eors	r3, r2
  2fe0a2:	702b      	strb	r3, [r5, #0]
  2fe0a4:	3501      	adds	r5, #1
  2fe0a6:	42a5      	cmp	r5, r4
  2fe0a8:	d3f1      	bcc.n	2fe08e <_ZN4Data19PlayerStorePosition4readEP11IStreamBase+0x1e>
  2fe0aa:	b003      	add	sp, #12
  2fe0ac:	bd30      	pop	{r4, r5, pc}
