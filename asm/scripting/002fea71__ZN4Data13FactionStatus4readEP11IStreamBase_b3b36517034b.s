/* _ZN4Data13FactionStatus4readEP11IStreamBase
 * Data::FactionStatus::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65744
 * Address: 0x002fea71  Size: 0x7e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::FactionStatus
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65744
 * Status: analysis listing
 */

002fea70 <_ZN4Data13FactionStatus4readEP11IStreamBase>:
  2fea70:	b5f0      	push	{r4, r5, r6, r7, lr}
  2fea72:	1d07      	adds	r7, r0, #4
  2fea74:	b083      	sub	sp, #12
  2fea76:	1c04      	adds	r4, r0, #0
  2fea78:	1c0d      	adds	r5, r1, #0
  2fea7a:	1c08      	adds	r0, r1, #0
  2fea7c:	1c39      	adds	r1, r7, #0
  2fea7e:	f7ca faef 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fea82:	2301      	movs	r3, #1
  2fea84:	9301      	str	r3, [sp, #4]
  2fea86:	ae01      	add	r6, sp, #4
  2fea88:	7833      	ldrb	r3, [r6, #0]
  2fea8a:	2b00      	cmp	r3, #0
  2fea8c:	d10e      	bne.n	2feaac <_ZN4Data13FactionStatus4readEP11IStreamBase+0x3c>
  2fea8e:	1de3      	adds	r3, r4, #7
  2fea90:	7819      	ldrb	r1, [r3, #0]
  2fea92:	783a      	ldrb	r2, [r7, #0]
  2fea94:	404a      	eors	r2, r1
  2fea96:	703a      	strb	r2, [r7, #0]
  2fea98:	7819      	ldrb	r1, [r3, #0]
  2fea9a:	404a      	eors	r2, r1
  2fea9c:	701a      	strb	r2, [r3, #0]
  2fea9e:	7839      	ldrb	r1, [r7, #0]
  2feaa0:	3b01      	subs	r3, #1
  2feaa2:	404a      	eors	r2, r1
  2feaa4:	703a      	strb	r2, [r7, #0]
  2feaa6:	3701      	adds	r7, #1
  2feaa8:	429f      	cmp	r7, r3
  2feaaa:	d3f1      	bcc.n	2fea90 <_ZN4Data13FactionStatus4readEP11IStreamBase+0x20>
  2feaac:	1c21      	adds	r1, r4, #0
  2feaae:	1c27      	adds	r7, r4, #0
  2feab0:	3108      	adds	r1, #8
  2feab2:	1c28      	adds	r0, r5, #0
  2feab4:	370c      	adds	r7, #12
  2feab6:	f7ec fbe3 	bl	2eb280 <_ZN12StreamReader6readAsIbEEvP11IStreamBasePT_>
  2feaba:	1c28      	adds	r0, r5, #0
  2feabc:	1c39      	adds	r1, r7, #0
  2feabe:	f7ca facf 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2feac2:	2301      	movs	r3, #1
  2feac4:	9301      	str	r3, [sp, #4]
  2feac6:	7833      	ldrb	r3, [r6, #0]
  2feac8:	2b00      	cmp	r3, #0
  2feaca:	d10e      	bne.n	2feaea <_ZN4Data13FactionStatus4readEP11IStreamBase+0x7a>
  2feacc:	340f      	adds	r4, #15
  2feace:	7822      	ldrb	r2, [r4, #0]
  2fead0:	783b      	ldrb	r3, [r7, #0]
  2fead2:	4053      	eors	r3, r2
  2fead4:	703b      	strb	r3, [r7, #0]
  2fead6:	7822      	ldrb	r2, [r4, #0]
  2fead8:	4053      	eors	r3, r2
  2feada:	7023      	strb	r3, [r4, #0]
  2feadc:	783a      	ldrb	r2, [r7, #0]
  2feade:	3c01      	subs	r4, #1
  2feae0:	4053      	eors	r3, r2
  2feae2:	703b      	strb	r3, [r7, #0]
  2feae4:	3701      	adds	r7, #1
  2feae6:	42a7      	cmp	r7, r4
  2feae8:	d3f1      	bcc.n	2feace <_ZN4Data13FactionStatus4readEP11IStreamBase+0x5e>
  2feaea:	b003      	add	sp, #12
  2feaec:	bdf0      	pop	{r4, r5, r6, r7, pc}
