/* _ZN15TaxiSideMission5cleanEv
 * TaxiSideMission::clean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64630
 * Address: 0x002e4865  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:TaxiSideMission
 * Source file candidate: TaxiSideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64630
 * Status: analysis listing
 */

002e4864 <_ZN15TaxiSideMission5cleanEv>:
  2e4864:	b510      	push	{r4, lr}
  2e4866:	1c04      	adds	r4, r0, #0
  2e4868:	3020      	adds	r0, #32
  2e486a:	f7ff faf3 	bl	2e3e54 <_ZN11SideMission16removeCheckpointERP10Checkpoint>
  2e486e:	2300      	movs	r3, #0
  2e4870:	6263      	str	r3, [r4, #36]
  2e4872:	bd10      	pop	{r4, pc}
