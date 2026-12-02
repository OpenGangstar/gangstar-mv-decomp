/* _ZN4Data9RaceStartD0Ev
 * Data::RaceStart::~RaceStart()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60808
 * Address: 0x002f6205  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::RaceStart
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60808
 * Status: analysis listing
 */

002f6204 <_ZN4Data9RaceStartD0Ev>:
  2f6204:	b510      	push	{r4, lr}
  2f6206:	4b08      	ldr	r3, [pc, #32]	(2f6228 <_ZN4Data9RaceStartD0Ev+0x24>)
  2f6208:	4a08      	ldr	r2, [pc, #32]	(2f622c <_ZN4Data9RaceStartD0Ev+0x28>)
  2f620a:	1c04      	adds	r4, r0, #0
  2f620c:	447b      	add	r3, pc
  2f620e:	589a      	ldr	r2, [r3, r2]
  2f6210:	3208      	adds	r2, #8
  2f6212:	6002      	str	r2, [r0, #0]
  2f6214:	68c0      	ldr	r0, [r0, #12]
  2f6216:	2800      	cmp	r0, #0
  2f6218:	d001      	beq.n	2f621e <_ZN4Data9RaceStartD0Ev+0x1a>
  2f621a:	f78b f8fd 	bl	281418 <_ZdaPv>
  2f621e:	1c20      	adds	r0, r4, #0
  2f6220:	f78b f900 	bl	281424 <_ZdlPv>
  2f6224:	1c20      	adds	r0, r4, #0
  2f6226:	bd10      	pop	{r4, pc}
  2f6228:	0037d978 	.word	0x0037d978
  2f622c:	000013c8 	.word	0x000013c8
