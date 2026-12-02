/* _ZN4Data12ScriptAssignD0Ev
 * Data::ScriptAssign::~ScriptAssign()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69347
 * Address: 0x002f1971  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ScriptAssign
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69347
 * Status: analysis listing
 */

002f1970 <_ZN4Data12ScriptAssignD0Ev>:
  2f1970:	b510      	push	{r4, lr}
  2f1972:	1c04      	adds	r4, r0, #0
  2f1974:	f7ff fb36 	bl	2f0fe4 <_ZN4Data12ScriptAssignD1Ev>
  2f1978:	1c20      	adds	r0, r4, #0
  2f197a:	f78f fd53 	bl	281424 <_ZdlPv>
  2f197e:	1c20      	adds	r0, r4, #0
  2f1980:	bd10      	pop	{r4, pc}
