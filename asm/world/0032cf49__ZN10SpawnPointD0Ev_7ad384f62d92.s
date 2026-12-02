/* _ZN10SpawnPointD0Ev
 * SpawnPoint::~SpawnPoint()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68375
 * Address: 0x0032cf49  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68375
 * Status: analysis listing
 */

0032cf48 <_ZN10SpawnPointD0Ev>:
  32cf48:	b510      	push	{r4, lr}
  32cf4a:	1c04      	adds	r4, r0, #0
  32cf4c:	f7ff f84a 	bl	32bfe4 <_ZN10SpawnPointD1Ev>
  32cf50:	1c20      	adds	r0, r4, #0
  32cf52:	f754 fa67 	bl	281424 <_ZdlPv>
  32cf56:	1c20      	adds	r0, r4, #0
  32cf58:	bd10      	pop	{r4, pc}
