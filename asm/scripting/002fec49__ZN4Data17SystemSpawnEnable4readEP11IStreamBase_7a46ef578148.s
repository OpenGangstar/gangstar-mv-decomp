/* _ZN4Data17SystemSpawnEnable4readEP11IStreamBase
 * Data::SystemSpawnEnable::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71478
 * Address: 0x002fec49  Size: 0x4a
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::SystemSpawnEnable
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71478
 * Status: analysis listing
 */

002fec48 <_ZN4Data17SystemSpawnEnable4readEP11IStreamBase>:
  2fec48:	b570      	push	{r4, r5, r6, lr}
  2fec4a:	1d06      	adds	r6, r0, #4
  2fec4c:	b082      	sub	sp, #8
  2fec4e:	1c04      	adds	r4, r0, #0
  2fec50:	1c0d      	adds	r5, r1, #0
  2fec52:	1c08      	adds	r0, r1, #0
  2fec54:	1c31      	adds	r1, r6, #0
  2fec56:	f7ca fa03 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fec5a:	2301      	movs	r3, #1
  2fec5c:	9301      	str	r3, [sp, #4]
  2fec5e:	ab01      	add	r3, sp, #4
  2fec60:	781b      	ldrb	r3, [r3, #0]
  2fec62:	2b00      	cmp	r3, #0
  2fec64:	d10e      	bne.n	2fec84 <_ZN4Data17SystemSpawnEnable4readEP11IStreamBase+0x3c>
  2fec66:	1de3      	adds	r3, r4, #7
  2fec68:	7819      	ldrb	r1, [r3, #0]
  2fec6a:	7832      	ldrb	r2, [r6, #0]
  2fec6c:	404a      	eors	r2, r1
  2fec6e:	7032      	strb	r2, [r6, #0]
  2fec70:	7819      	ldrb	r1, [r3, #0]
  2fec72:	404a      	eors	r2, r1
  2fec74:	701a      	strb	r2, [r3, #0]
  2fec76:	7831      	ldrb	r1, [r6, #0]
  2fec78:	3b01      	subs	r3, #1
  2fec7a:	404a      	eors	r2, r1
  2fec7c:	7032      	strb	r2, [r6, #0]
  2fec7e:	3601      	adds	r6, #1
  2fec80:	429e      	cmp	r6, r3
  2fec82:	d3f1      	bcc.n	2fec68 <_ZN4Data17SystemSpawnEnable4readEP11IStreamBase+0x20>
  2fec84:	1c21      	adds	r1, r4, #0
  2fec86:	1c28      	adds	r0, r5, #0
  2fec88:	3108      	adds	r1, #8
  2fec8a:	f7ec faf9 	bl	2eb280 <_ZN12StreamReader6readAsIbEEvP11IStreamBasePT_>
  2fec8e:	b002      	add	sp, #8
  2fec90:	bd70      	pop	{r4, r5, r6, pc}
