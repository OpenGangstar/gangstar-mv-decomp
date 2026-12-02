/* _ZN16MissionObjectiveD0Ev
 * MissionObjective::~MissionObjective()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71127
 * Address: 0x002bb90d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionObjective; source-marker subsystem differs:ui
 * Source file candidate: Message.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71127
 * Status: analysis listing
 */

002bb90c <_ZN16MissionObjectiveD0Ev>:
  2bb90c:	b510      	push	{r4, lr}
  2bb90e:	4b09      	ldr	r3, [pc, #36]	(2bb934 <_ZN16MissionObjectiveD0Ev+0x28>)
  2bb910:	4a09      	ldr	r2, [pc, #36]	(2bb938 <_ZN16MissionObjectiveD0Ev+0x2c>)
  2bb912:	1c04      	adds	r4, r0, #0
  2bb914:	447b      	add	r3, pc
  2bb916:	589a      	ldr	r2, [r3, r2]
  2bb918:	1c13      	adds	r3, r2, #0
  2bb91a:	3308      	adds	r3, #8
  2bb91c:	3274      	adds	r2, #116
  2bb91e:	6003      	str	r3, [r0, #0]
  2bb920:	3350      	adds	r3, #80
  2bb922:	6043      	str	r3, [r0, #4]
  2bb924:	6082      	str	r2, [r0, #8]
  2bb926:	f7ff fee5 	bl	2bb6f4 <_ZN7MessageD2Ev>
  2bb92a:	1c20      	adds	r0, r4, #0
  2bb92c:	f7c5 fd7a 	bl	281424 <_ZdlPv>
  2bb930:	1c20      	adds	r0, r4, #0
  2bb932:	bd10      	pop	{r4, pc}
  2bb934:	003b8270 	.word	0x003b8270
  2bb938:	00000e8c 	.word	0x00000e8c
