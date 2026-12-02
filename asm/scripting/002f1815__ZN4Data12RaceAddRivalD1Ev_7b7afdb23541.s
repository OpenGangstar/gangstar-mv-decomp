/* _ZN4Data12RaceAddRivalD1Ev
 * Data::RaceAddRival::~RaceAddRival()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51694
 * Address: 0x002f1815  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::RaceAddRival
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51694
 * Status: analysis listing
 */

002f1814 <_ZN4Data12RaceAddRivalD1Ev>:
  2f1814:	b510      	push	{r4, lr}
  2f1816:	4b09      	ldr	r3, [pc, #36]	(2f183c <_ZN4Data12RaceAddRivalD1Ev+0x28>)
  2f1818:	4a09      	ldr	r2, [pc, #36]	(2f1840 <_ZN4Data12RaceAddRivalD1Ev+0x2c>)
  2f181a:	1c04      	adds	r4, r0, #0
  2f181c:	447b      	add	r3, pc
  2f181e:	589a      	ldr	r2, [r3, r2]
  2f1820:	3208      	adds	r2, #8
  2f1822:	6002      	str	r2, [r0, #0]
  2f1824:	68c0      	ldr	r0, [r0, #12]
  2f1826:	2800      	cmp	r0, #0
  2f1828:	d001      	beq.n	2f182e <_ZN4Data12RaceAddRivalD1Ev+0x1a>
  2f182a:	f78f fdf5 	bl	281418 <_ZdaPv>
  2f182e:	6960      	ldr	r0, [r4, #20]
  2f1830:	2800      	cmp	r0, #0
  2f1832:	d001      	beq.n	2f1838 <_ZN4Data12RaceAddRivalD1Ev+0x24>
  2f1834:	f78f fdf0 	bl	281418 <_ZdaPv>
  2f1838:	1c20      	adds	r0, r4, #0
  2f183a:	bd10      	pop	{r4, pc}
  2f183c:	00382368 	.word	0x00382368
  2f1840:	00000930 	.word	0x00000930
