/* _ZN4Data13ItemRemoveAll4readEP11IStreamBase
 * Data::ItemRemoveAll::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59392
 * Address: 0x002fdff1  Size: 0x3e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ItemRemoveAll
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59392
 * Status: analysis listing
 */

002fdff0 <_ZN4Data13ItemRemoveAll4readEP11IStreamBase>:
  2fdff0:	b530      	push	{r4, r5, lr}
  2fdff2:	1d05      	adds	r5, r0, #4
  2fdff4:	b083      	sub	sp, #12
  2fdff6:	1c04      	adds	r4, r0, #0
  2fdff8:	1c08      	adds	r0, r1, #0
  2fdffa:	1c29      	adds	r1, r5, #0
  2fdffc:	f7cb f830 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe000:	2301      	movs	r3, #1
  2fe002:	9301      	str	r3, [sp, #4]
  2fe004:	ab01      	add	r3, sp, #4
  2fe006:	781b      	ldrb	r3, [r3, #0]
  2fe008:	2b00      	cmp	r3, #0
  2fe00a:	d10e      	bne.n	2fe02a <_ZN4Data13ItemRemoveAll4readEP11IStreamBase+0x3a>
  2fe00c:	3407      	adds	r4, #7
  2fe00e:	7822      	ldrb	r2, [r4, #0]
  2fe010:	782b      	ldrb	r3, [r5, #0]
  2fe012:	4053      	eors	r3, r2
  2fe014:	702b      	strb	r3, [r5, #0]
  2fe016:	7822      	ldrb	r2, [r4, #0]
  2fe018:	4053      	eors	r3, r2
  2fe01a:	7023      	strb	r3, [r4, #0]
  2fe01c:	782a      	ldrb	r2, [r5, #0]
  2fe01e:	3c01      	subs	r4, #1
  2fe020:	4053      	eors	r3, r2
  2fe022:	702b      	strb	r3, [r5, #0]
  2fe024:	3501      	adds	r5, #1
  2fe026:	42a5      	cmp	r5, r4
  2fe028:	d3f1      	bcc.n	2fe00e <_ZN4Data13ItemRemoveAll4readEP11IStreamBase+0x1e>
  2fe02a:	b003      	add	sp, #12
  2fe02c:	bd30      	pop	{r4, r5, pc}
