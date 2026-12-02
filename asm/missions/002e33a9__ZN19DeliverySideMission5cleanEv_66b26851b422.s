/* _ZN19DeliverySideMission5cleanEv
 * DeliverySideMission::clean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63097
 * Address: 0x002e33a9  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:DeliverySideMission
 * Source file candidate: DeliverySideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63097
 * Status: analysis listing
 */

002e33a8 <_ZN19DeliverySideMission5cleanEv>:
  2e33a8:	b510      	push	{r4, lr}
  2e33aa:	1c04      	adds	r4, r0, #0
  2e33ac:	3020      	adds	r0, #32
  2e33ae:	f000 fc7f 	bl	2e3cb0 <_ZN11SideMission18disableCheckpointsERSt6vectorIP10CheckpointSaIS2_EE>
  2e33b2:	1c20      	adds	r0, r4, #0
  2e33b4:	302c      	adds	r0, #44
  2e33b6:	f000 fd4d 	bl	2e3e54 <_ZN11SideMission16removeCheckpointERP10Checkpoint>
  2e33ba:	bd10      	pop	{r4, pc}
