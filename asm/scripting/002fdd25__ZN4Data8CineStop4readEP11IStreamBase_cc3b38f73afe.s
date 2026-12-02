/* _ZN4Data8CineStop4readEP11IStreamBase
 * Data::CineStop::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65331
 * Address: 0x002fdd25  Size: 0x3e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::CineStop
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65331
 * Status: analysis listing
 */

002fdd24 <_ZN4Data8CineStop4readEP11IStreamBase>:
  2fdd24:	b530      	push	{r4, r5, lr}
  2fdd26:	1d05      	adds	r5, r0, #4
  2fdd28:	b083      	sub	sp, #12
  2fdd2a:	1c04      	adds	r4, r0, #0
  2fdd2c:	1c08      	adds	r0, r1, #0
  2fdd2e:	1c29      	adds	r1, r5, #0
  2fdd30:	f7cb f996 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fdd34:	2301      	movs	r3, #1
  2fdd36:	9301      	str	r3, [sp, #4]
  2fdd38:	ab01      	add	r3, sp, #4
  2fdd3a:	781b      	ldrb	r3, [r3, #0]
  2fdd3c:	2b00      	cmp	r3, #0
  2fdd3e:	d10e      	bne.n	2fdd5e <_ZN4Data8CineStop4readEP11IStreamBase+0x3a>
  2fdd40:	3407      	adds	r4, #7
  2fdd42:	7822      	ldrb	r2, [r4, #0]
  2fdd44:	782b      	ldrb	r3, [r5, #0]
  2fdd46:	4053      	eors	r3, r2
  2fdd48:	702b      	strb	r3, [r5, #0]
  2fdd4a:	7822      	ldrb	r2, [r4, #0]
  2fdd4c:	4053      	eors	r3, r2
  2fdd4e:	7023      	strb	r3, [r4, #0]
  2fdd50:	782a      	ldrb	r2, [r5, #0]
  2fdd52:	3c01      	subs	r4, #1
  2fdd54:	4053      	eors	r3, r2
  2fdd56:	702b      	strb	r3, [r5, #0]
  2fdd58:	3501      	adds	r5, #1
  2fdd5a:	42a5      	cmp	r5, r4
  2fdd5c:	d3f1      	bcc.n	2fdd42 <_ZN4Data8CineStop4readEP11IStreamBase+0x1e>
  2fdd5e:	b003      	add	sp, #12
  2fdd60:	bd30      	pop	{r4, r5, pc}
