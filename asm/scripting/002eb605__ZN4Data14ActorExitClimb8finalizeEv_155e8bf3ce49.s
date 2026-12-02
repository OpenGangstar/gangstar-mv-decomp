/* _ZN4Data14ActorExitClimb8finalizeEv
 * Data::ActorExitClimb::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65407
 * Address: 0x002eb605  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorExitClimb
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65407
 * Status: analysis listing
 */

002eb604 <_ZN4Data14ActorExitClimb8finalizeEv>:
  2eb604:	b510      	push	{r4, lr}
  2eb606:	1c04      	adds	r4, r0, #0
  2eb608:	68c0      	ldr	r0, [r0, #12]
  2eb60a:	2800      	cmp	r0, #0
  2eb60c:	d004      	beq.n	2eb618 <_ZN4Data14ActorExitClimb8finalizeEv+0x14>
  2eb60e:	f795 ff03 	bl	281418 <_ZdaPv>
  2eb612:	2300      	movs	r3, #0
  2eb614:	60e3      	str	r3, [r4, #12]
  2eb616:	60a3      	str	r3, [r4, #8]
  2eb618:	bd10      	pop	{r4, pc}
