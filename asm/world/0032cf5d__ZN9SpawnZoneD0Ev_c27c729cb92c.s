/* _ZN9SpawnZoneD0Ev
 * SpawnZone::~SpawnZone()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53760
 * Address: 0x0032cf5d  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53760
 * Status: analysis listing
 */

0032cf5c <_ZN9SpawnZoneD0Ev>:
  32cf5c:	b510      	push	{r4, lr}
  32cf5e:	1c04      	adds	r4, r0, #0
  32cf60:	f7ff ff7a 	bl	32ce58 <_ZN9SpawnZoneD1Ev>
  32cf64:	1c20      	adds	r0, r4, #0
  32cf66:	f754 fa5d 	bl	281424 <_ZdlPv>
  32cf6a:	1c20      	adds	r0, r4, #0
  32cf6c:	bd10      	pop	{r4, pc}
