/* _ZN20AmbulanceSideMission5cleanEv
 * AmbulanceSideMission::clean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59276
 * Address: 0x002e2e59  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:AmbulanceSideMission
 * Source file candidate: AmbulanceSideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59276
 * Status: analysis listing
 */

002e2e58 <_ZN20AmbulanceSideMission5cleanEv>:
  2e2e58:	b510      	push	{r4, lr}
  2e2e5a:	1c04      	adds	r4, r0, #0
  2e2e5c:	3020      	adds	r0, #32
  2e2e5e:	f000 fff9 	bl	2e3e54 <_ZN11SideMission16removeCheckpointERP10Checkpoint>
  2e2e62:	1c20      	adds	r0, r4, #0
  2e2e64:	3024      	adds	r0, #36
  2e2e66:	f000 ff23 	bl	2e3cb0 <_ZN11SideMission18disableCheckpointsERSt6vectorIP10CheckpointSaIS2_EE>
  2e2e6a:	2300      	movs	r3, #0
  2e2e6c:	6323      	str	r3, [r4, #48]
  2e2e6e:	bd10      	pop	{r4, pc}
