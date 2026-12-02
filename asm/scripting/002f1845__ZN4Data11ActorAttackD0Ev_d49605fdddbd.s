/* _ZN4Data11ActorAttackD0Ev
 * Data::ActorAttack::~ActorAttack()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52242
 * Address: 0x002f1845  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorAttack
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52242
 * Status: analysis listing
 */

002f1844 <_ZN4Data11ActorAttackD0Ev>:
  2f1844:	b510      	push	{r4, lr}
  2f1846:	1c04      	adds	r4, r0, #0
  2f1848:	f7fa fd20 	bl	2ec28c <_ZN4Data11ActorAttackD1Ev>
  2f184c:	1c20      	adds	r0, r4, #0
  2f184e:	f78f fde9 	bl	281424 <_ZdlPv>
  2f1852:	1c20      	adds	r0, r4, #0
  2f1854:	bd10      	pop	{r4, pc}
