/* _ZN4Data9RaceStartD1Ev
 * Data::RaceStart::~RaceStart()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68313
 * Address: 0x002f1745  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::RaceStart
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68313
 * Status: analysis listing
 */

002f1744 <_ZN4Data9RaceStartD1Ev>:
  2f1744:	b510      	push	{r4, lr}
  2f1746:	4b07      	ldr	r3, [pc, #28]	(2f1764 <_ZN4Data9RaceStartD1Ev+0x20>)
  2f1748:	4a07      	ldr	r2, [pc, #28]	(2f1768 <_ZN4Data9RaceStartD1Ev+0x24>)
  2f174a:	1c04      	adds	r4, r0, #0
  2f174c:	447b      	add	r3, pc
  2f174e:	589a      	ldr	r2, [r3, r2]
  2f1750:	3208      	adds	r2, #8
  2f1752:	6002      	str	r2, [r0, #0]
  2f1754:	68c0      	ldr	r0, [r0, #12]
  2f1756:	2800      	cmp	r0, #0
  2f1758:	d001      	beq.n	2f175e <_ZN4Data9RaceStartD1Ev+0x1a>
  2f175a:	f78f fe5d 	bl	281418 <_ZdaPv>
  2f175e:	1c20      	adds	r0, r4, #0
  2f1760:	bd10      	pop	{r4, pc}
  2f1762:	46c0      	nop			(mov r8, r8)
  2f1764:	00382438 	.word	0x00382438
  2f1768:	000013c8 	.word	0x000013c8
