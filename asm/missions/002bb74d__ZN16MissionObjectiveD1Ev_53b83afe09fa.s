/* _ZN16MissionObjectiveD1Ev
 * MissionObjective::~MissionObjective()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48480
 * Address: 0x002bb74d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionObjective; source-marker subsystem differs:ui
 * Source file candidate: Message.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48480
 * Status: analysis listing
 */

002bb74c <_ZN16MissionObjectiveD1Ev>:
  2bb74c:	b510      	push	{r4, lr}
  2bb74e:	4b08      	ldr	r3, [pc, #32]	(2bb770 <_ZN16MissionObjectiveD1Ev+0x24>)
  2bb750:	4a08      	ldr	r2, [pc, #32]	(2bb774 <_ZN16MissionObjectiveD1Ev+0x28>)
  2bb752:	1c04      	adds	r4, r0, #0
  2bb754:	447b      	add	r3, pc
  2bb756:	589a      	ldr	r2, [r3, r2]
  2bb758:	1c13      	adds	r3, r2, #0
  2bb75a:	3308      	adds	r3, #8
  2bb75c:	3274      	adds	r2, #116
  2bb75e:	6003      	str	r3, [r0, #0]
  2bb760:	3350      	adds	r3, #80
  2bb762:	6043      	str	r3, [r0, #4]
  2bb764:	6082      	str	r2, [r0, #8]
  2bb766:	f7ff ffc5 	bl	2bb6f4 <_ZN7MessageD2Ev>
  2bb76a:	1c20      	adds	r0, r4, #0
  2bb76c:	bd10      	pop	{r4, pc}
  2bb76e:	46c0      	nop			(mov r8, r8)
  2bb770:	003b8430 	.word	0x003b8430
  2bb774:	00000e8c 	.word	0x00000e8c
