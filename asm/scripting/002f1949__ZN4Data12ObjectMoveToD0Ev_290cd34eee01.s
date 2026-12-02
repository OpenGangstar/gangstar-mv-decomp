/* _ZN4Data12ObjectMoveToD0Ev
 * Data::ObjectMoveTo::~ObjectMoveTo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49407
 * Address: 0x002f1949  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectMoveTo
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49407
 * Status: analysis listing
 */

002f1948 <_ZN4Data12ObjectMoveToD0Ev>:
  2f1948:	b510      	push	{r4, lr}
  2f194a:	1c04      	adds	r4, r0, #0
  2f194c:	f7fe fcb2 	bl	2f02b4 <_ZN4Data12ObjectMoveToD1Ev>
  2f1950:	1c20      	adds	r0, r4, #0
  2f1952:	f78f fd67 	bl	281424 <_ZdlPv>
  2f1956:	1c20      	adds	r0, r4, #0
  2f1958:	bd10      	pop	{r4, pc}
