/* _ZN4Data22SystemWaitForStreaming4readEP11IStreamBase
 * Data::SystemWaitForStreaming::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57499
 * Address: 0x002feca1  Size: 0x4a
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::SystemWaitForStreaming
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57499
 * Status: analysis listing
 */

002feca0 <_ZN4Data22SystemWaitForStreaming4readEP11IStreamBase>:
  2feca0:	b570      	push	{r4, r5, r6, lr}
  2feca2:	1d06      	adds	r6, r0, #4
  2feca4:	b082      	sub	sp, #8
  2feca6:	1c04      	adds	r4, r0, #0
  2feca8:	1c0d      	adds	r5, r1, #0
  2fecaa:	1c08      	adds	r0, r1, #0
  2fecac:	1c31      	adds	r1, r6, #0
  2fecae:	f7ca f9d7 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fecb2:	2301      	movs	r3, #1
  2fecb4:	9301      	str	r3, [sp, #4]
  2fecb6:	ab01      	add	r3, sp, #4
  2fecb8:	781b      	ldrb	r3, [r3, #0]
  2fecba:	2b00      	cmp	r3, #0
  2fecbc:	d10e      	bne.n	2fecdc <_ZN4Data22SystemWaitForStreaming4readEP11IStreamBase+0x3c>
  2fecbe:	1de3      	adds	r3, r4, #7
  2fecc0:	7819      	ldrb	r1, [r3, #0]
  2fecc2:	7832      	ldrb	r2, [r6, #0]
  2fecc4:	404a      	eors	r2, r1
  2fecc6:	7032      	strb	r2, [r6, #0]
  2fecc8:	7819      	ldrb	r1, [r3, #0]
  2fecca:	404a      	eors	r2, r1
  2feccc:	701a      	strb	r2, [r3, #0]
  2fecce:	7831      	ldrb	r1, [r6, #0]
  2fecd0:	3b01      	subs	r3, #1
  2fecd2:	404a      	eors	r2, r1
  2fecd4:	7032      	strb	r2, [r6, #0]
  2fecd6:	3601      	adds	r6, #1
  2fecd8:	429e      	cmp	r6, r3
  2fecda:	d3f1      	bcc.n	2fecc0 <_ZN4Data22SystemWaitForStreaming4readEP11IStreamBase+0x20>
  2fecdc:	1c21      	adds	r1, r4, #0
  2fecde:	1c28      	adds	r0, r5, #0
  2fece0:	3108      	adds	r1, #8
  2fece2:	f7ec facd 	bl	2eb280 <_ZN12StreamReader6readAsIbEEvP11IStreamBasePT_>
  2fece6:	b002      	add	sp, #8
  2fece8:	bd70      	pop	{r4, r5, r6, pc}
