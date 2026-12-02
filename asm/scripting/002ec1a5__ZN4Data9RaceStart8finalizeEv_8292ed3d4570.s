/* _ZN4Data9RaceStart8finalizeEv
 * Data::RaceStart::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68847
 * Address: 0x002ec1a5  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::RaceStart
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68847
 * Status: analysis listing
 */

002ec1a4 <_ZN4Data9RaceStart8finalizeEv>:
  2ec1a4:	b510      	push	{r4, lr}
  2ec1a6:	1c04      	adds	r4, r0, #0
  2ec1a8:	68c0      	ldr	r0, [r0, #12]
  2ec1aa:	2800      	cmp	r0, #0
  2ec1ac:	d004      	beq.n	2ec1b8 <_ZN4Data9RaceStart8finalizeEv+0x14>
  2ec1ae:	f795 f933 	bl	281418 <_ZdaPv>
  2ec1b2:	2300      	movs	r3, #0
  2ec1b4:	60e3      	str	r3, [r4, #12]
  2ec1b6:	60a3      	str	r3, [r4, #8]
  2ec1b8:	bd10      	pop	{r4, pc}
