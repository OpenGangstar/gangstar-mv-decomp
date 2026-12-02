/* _ZN4Data12RaceAddRival8finalizeEv
 * Data::RaceAddRival::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59935
 * Address: 0x002ec1bd  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::RaceAddRival
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59935
 * Status: analysis listing
 */

002ec1bc <_ZN4Data12RaceAddRival8finalizeEv>:
  2ec1bc:	b510      	push	{r4, lr}
  2ec1be:	1c04      	adds	r4, r0, #0
  2ec1c0:	68c0      	ldr	r0, [r0, #12]
  2ec1c2:	2800      	cmp	r0, #0
  2ec1c4:	d004      	beq.n	2ec1d0 <_ZN4Data12RaceAddRival8finalizeEv+0x14>
  2ec1c6:	f795 f927 	bl	281418 <_ZdaPv>
  2ec1ca:	2300      	movs	r3, #0
  2ec1cc:	60e3      	str	r3, [r4, #12]
  2ec1ce:	60a3      	str	r3, [r4, #8]
  2ec1d0:	6960      	ldr	r0, [r4, #20]
  2ec1d2:	2800      	cmp	r0, #0
  2ec1d4:	d004      	beq.n	2ec1e0 <_ZN4Data12RaceAddRival8finalizeEv+0x24>
  2ec1d6:	f795 f91f 	bl	281418 <_ZdaPv>
  2ec1da:	2300      	movs	r3, #0
  2ec1dc:	6163      	str	r3, [r4, #20]
  2ec1de:	6123      	str	r3, [r4, #16]
  2ec1e0:	bd10      	pop	{r4, pc}
