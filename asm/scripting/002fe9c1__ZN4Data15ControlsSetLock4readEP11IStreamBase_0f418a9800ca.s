/* _ZN4Data15ControlsSetLock4readEP11IStreamBase
 * Data::ControlsSetLock::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47976
 * Address: 0x002fe9c1  Size: 0x4a
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ControlsSetLock
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47976
 * Status: analysis listing
 */

002fe9c0 <_ZN4Data15ControlsSetLock4readEP11IStreamBase>:
  2fe9c0:	b570      	push	{r4, r5, r6, lr}
  2fe9c2:	1d06      	adds	r6, r0, #4
  2fe9c4:	b082      	sub	sp, #8
  2fe9c6:	1c04      	adds	r4, r0, #0
  2fe9c8:	1c0d      	adds	r5, r1, #0
  2fe9ca:	1c08      	adds	r0, r1, #0
  2fe9cc:	1c31      	adds	r1, r6, #0
  2fe9ce:	f7ca fb47 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  2fe9d2:	2301      	movs	r3, #1
  2fe9d4:	9301      	str	r3, [sp, #4]
  2fe9d6:	ab01      	add	r3, sp, #4
  2fe9d8:	781b      	ldrb	r3, [r3, #0]
  2fe9da:	2b00      	cmp	r3, #0
  2fe9dc:	d10e      	bne.n	2fe9fc <_ZN4Data15ControlsSetLock4readEP11IStreamBase+0x3c>
  2fe9de:	1de3      	adds	r3, r4, #7
  2fe9e0:	7819      	ldrb	r1, [r3, #0]
  2fe9e2:	7832      	ldrb	r2, [r6, #0]
  2fe9e4:	404a      	eors	r2, r1
  2fe9e6:	7032      	strb	r2, [r6, #0]
  2fe9e8:	7819      	ldrb	r1, [r3, #0]
  2fe9ea:	404a      	eors	r2, r1
  2fe9ec:	701a      	strb	r2, [r3, #0]
  2fe9ee:	7831      	ldrb	r1, [r6, #0]
  2fe9f0:	3b01      	subs	r3, #1
  2fe9f2:	404a      	eors	r2, r1
  2fe9f4:	7032      	strb	r2, [r6, #0]
  2fe9f6:	3601      	adds	r6, #1
  2fe9f8:	429e      	cmp	r6, r3
  2fe9fa:	d3f1      	bcc.n	2fe9e0 <_ZN4Data15ControlsSetLock4readEP11IStreamBase+0x20>
  2fe9fc:	1c21      	adds	r1, r4, #0
  2fe9fe:	1c28      	adds	r0, r5, #0
  2fea00:	3108      	adds	r1, #8
  2fea02:	f7ec fc3d 	bl	2eb280 <_ZN12StreamReader6readAsIbEEvP11IStreamBasePT_>
  2fea06:	b002      	add	sp, #8
  2fea08:	bd70      	pop	{r4, r5, r6, pc}
