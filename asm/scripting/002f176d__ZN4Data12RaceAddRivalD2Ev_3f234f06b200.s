/* _ZN4Data12RaceAddRivalD2Ev
 * Data::RaceAddRival::~RaceAddRival()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46953
 * Address: 0x002f176d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::RaceAddRival
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46953
 * Status: analysis listing
 */

002f176c <_ZN4Data12RaceAddRivalD2Ev>:
  2f176c:	b510      	push	{r4, lr}
  2f176e:	4b09      	ldr	r3, [pc, #36]	(2f1794 <_ZN4Data12RaceAddRivalD2Ev+0x28>)
  2f1770:	4a09      	ldr	r2, [pc, #36]	(2f1798 <_ZN4Data12RaceAddRivalD2Ev+0x2c>)
  2f1772:	1c04      	adds	r4, r0, #0
  2f1774:	447b      	add	r3, pc
  2f1776:	589a      	ldr	r2, [r3, r2]
  2f1778:	3208      	adds	r2, #8
  2f177a:	6002      	str	r2, [r0, #0]
  2f177c:	68c0      	ldr	r0, [r0, #12]
  2f177e:	2800      	cmp	r0, #0
  2f1780:	d001      	beq.n	2f1786 <_ZN4Data12RaceAddRivalD2Ev+0x1a>
  2f1782:	f78f fe49 	bl	281418 <_ZdaPv>
  2f1786:	6960      	ldr	r0, [r4, #20]
  2f1788:	2800      	cmp	r0, #0
  2f178a:	d001      	beq.n	2f1790 <_ZN4Data12RaceAddRivalD2Ev+0x24>
  2f178c:	f78f fe44 	bl	281418 <_ZdaPv>
  2f1790:	1c20      	adds	r0, r4, #0
  2f1792:	bd10      	pop	{r4, pc}
  2f1794:	00382410 	.word	0x00382410
  2f1798:	00000930 	.word	0x00000930
