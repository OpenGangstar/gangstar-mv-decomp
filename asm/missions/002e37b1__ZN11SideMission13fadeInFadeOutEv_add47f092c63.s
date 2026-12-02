/* _ZN11SideMission13fadeInFadeOutEv
 * SideMission::fadeInFadeOut()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62827
 * Address: 0x002e37b1  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: SideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62827
 * Status: analysis listing
 */

002e37b0 <_ZN11SideMission13fadeInFadeOutEv>:
  2e37b0:	b510      	push	{r4, lr}
  2e37b2:	f7a1 fc11 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  2e37b6:	f7ff ffe3 	bl	2e3780 <_ZN12StateMachine9pushStateI6GSFadeEEPT_v>
  2e37ba:	bd10      	pop	{r4, pc}
