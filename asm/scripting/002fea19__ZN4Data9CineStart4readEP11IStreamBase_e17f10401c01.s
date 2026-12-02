/* _ZN4Data9CineStart4readEP11IStreamBase
 * Data::CineStart::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53607
 * Address: 0x002fea19  Size: 0x4a
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::CineStart
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53607
 * Status: analysis listing
 */

002fea18 <_ZN4Data9CineStart4readEP11IStreamBase>:
  2fea18:	b570      	push	{r4, r5, r6, lr}
  2fea1a:	1d06      	adds	r6, r0, #4
  2fea1c:	b082      	sub	sp, #8
  2fea1e:	1c04      	adds	r4, r0, #0
  2fea20:	1c0d      	adds	r5, r1, #0
  2fea22:	1c08      	adds	r0, r1, #0
  2fea24:	1c31      	adds	r1, r6, #0
  2fea26:	f7ca fb1b 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fea2a:	2301      	movs	r3, #1
  2fea2c:	9301      	str	r3, [sp, #4]
  2fea2e:	ab01      	add	r3, sp, #4
  2fea30:	781b      	ldrb	r3, [r3, #0]
  2fea32:	2b00      	cmp	r3, #0
  2fea34:	d10e      	bne.n	2fea54 <_ZN4Data9CineStart4readEP11IStreamBase+0x3c>
  2fea36:	1de3      	adds	r3, r4, #7
  2fea38:	7819      	ldrb	r1, [r3, #0]
  2fea3a:	7832      	ldrb	r2, [r6, #0]
  2fea3c:	404a      	eors	r2, r1
  2fea3e:	7032      	strb	r2, [r6, #0]
  2fea40:	7819      	ldrb	r1, [r3, #0]
  2fea42:	404a      	eors	r2, r1
  2fea44:	701a      	strb	r2, [r3, #0]
  2fea46:	7831      	ldrb	r1, [r6, #0]
  2fea48:	3b01      	subs	r3, #1
  2fea4a:	404a      	eors	r2, r1
  2fea4c:	7032      	strb	r2, [r6, #0]
  2fea4e:	3601      	adds	r6, #1
  2fea50:	429e      	cmp	r6, r3
  2fea52:	d3f1      	bcc.n	2fea38 <_ZN4Data9CineStart4readEP11IStreamBase+0x20>
  2fea54:	1c21      	adds	r1, r4, #0
  2fea56:	1c28      	adds	r0, r5, #0
  2fea58:	3108      	adds	r1, #8
  2fea5a:	f7ec fc11 	bl	2eb280 <_ZN12StreamReader6readAsIbEEvP11IStreamBasePT_>
  2fea5e:	b002      	add	sp, #8
  2fea60:	bd70      	pop	{r4, r5, r6, pc}
