/* _ZN4Data10ActorGetInD0Ev
 * Data::ActorGetIn::~ActorGetIn()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51865
 * Address: 0x002f1859  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorGetIn
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51865
 * Status: analysis listing
 */

002f1858 <_ZN4Data10ActorGetInD0Ev>:
  2f1858:	b510      	push	{r4, lr}
  2f185a:	1c04      	adds	r4, r0, #0
  2f185c:	f7fb f806 	bl	2ec86c <_ZN4Data10ActorGetInD1Ev>
  2f1860:	1c20      	adds	r0, r4, #0
  2f1862:	f78f fddf 	bl	281424 <_ZdlPv>
  2f1866:	1c20      	adds	r0, r4, #0
  2f1868:	bd10      	pop	{r4, pc}
