/* _ZN4Data20CamToggleSniperScope4readEP11IStreamBase
 * Data::CamToggleSniperScope::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58954
 * Address: 0x002fe969  Size: 0x4a
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::CamToggleSniperScope
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58954
 * Status: analysis listing
 */

002fe968 <_ZN4Data20CamToggleSniperScope4readEP11IStreamBase>:
  2fe968:	b570      	push	{r4, r5, r6, lr}
  2fe96a:	1d06      	adds	r6, r0, #4
  2fe96c:	b082      	sub	sp, #8
  2fe96e:	1c04      	adds	r4, r0, #0
  2fe970:	1c0d      	adds	r5, r1, #0
  2fe972:	1c08      	adds	r0, r1, #0
  2fe974:	1c31      	adds	r1, r6, #0
  2fe976:	f7ca fb73 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe97a:	2301      	movs	r3, #1
  2fe97c:	9301      	str	r3, [sp, #4]
  2fe97e:	ab01      	add	r3, sp, #4
  2fe980:	781b      	ldrb	r3, [r3, #0]
  2fe982:	2b00      	cmp	r3, #0
  2fe984:	d10e      	bne.n	2fe9a4 <_ZN4Data20CamToggleSniperScope4readEP11IStreamBase+0x3c>
  2fe986:	1de3      	adds	r3, r4, #7
  2fe988:	7819      	ldrb	r1, [r3, #0]
  2fe98a:	7832      	ldrb	r2, [r6, #0]
  2fe98c:	404a      	eors	r2, r1
  2fe98e:	7032      	strb	r2, [r6, #0]
  2fe990:	7819      	ldrb	r1, [r3, #0]
  2fe992:	404a      	eors	r2, r1
  2fe994:	701a      	strb	r2, [r3, #0]
  2fe996:	7831      	ldrb	r1, [r6, #0]
  2fe998:	3b01      	subs	r3, #1
  2fe99a:	404a      	eors	r2, r1
  2fe99c:	7032      	strb	r2, [r6, #0]
  2fe99e:	3601      	adds	r6, #1
  2fe9a0:	429e      	cmp	r6, r3
  2fe9a2:	d3f1      	bcc.n	2fe988 <_ZN4Data20CamToggleSniperScope4readEP11IStreamBase+0x20>
  2fe9a4:	1c21      	adds	r1, r4, #0
  2fe9a6:	1c28      	adds	r0, r5, #0
  2fe9a8:	3108      	adds	r1, #8
  2fe9aa:	f7ec fc69 	bl	2eb280 <_ZN12StreamReader6readAsIbEEvP11IStreamBasePT_>
  2fe9ae:	b002      	add	sp, #8
  2fe9b0:	bd70      	pop	{r4, r5, r6, pc}
