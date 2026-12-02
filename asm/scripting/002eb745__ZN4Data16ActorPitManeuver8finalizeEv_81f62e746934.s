/* _ZN4Data16ActorPitManeuver8finalizeEv
 * Data::ActorPitManeuver::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64259
 * Address: 0x002eb745  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorPitManeuver
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64259
 * Status: analysis listing
 */

002eb744 <_ZN4Data16ActorPitManeuver8finalizeEv>:
  2eb744:	b510      	push	{r4, lr}
  2eb746:	1c04      	adds	r4, r0, #0
  2eb748:	68c0      	ldr	r0, [r0, #12]
  2eb74a:	2800      	cmp	r0, #0
  2eb74c:	d004      	beq.n	2eb758 <_ZN4Data16ActorPitManeuver8finalizeEv+0x14>
  2eb74e:	f795 fe63 	bl	281418 <_ZdaPv>
  2eb752:	2300      	movs	r3, #0
  2eb754:	60e3      	str	r3, [r4, #12]
  2eb756:	60a3      	str	r3, [r4, #8]
  2eb758:	bd10      	pop	{r4, pc}
