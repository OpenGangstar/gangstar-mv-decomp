/* _ZN4Data19ActorCutoffManeuver8finalizeEv
 * Data::ActorCutoffManeuver::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49013
 * Address: 0x002eb75d  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorCutoffManeuver
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49013
 * Status: analysis listing
 */

002eb75c <_ZN4Data19ActorCutoffManeuver8finalizeEv>:
  2eb75c:	b510      	push	{r4, lr}
  2eb75e:	1c04      	adds	r4, r0, #0
  2eb760:	68c0      	ldr	r0, [r0, #12]
  2eb762:	2800      	cmp	r0, #0
  2eb764:	d004      	beq.n	2eb770 <_ZN4Data19ActorCutoffManeuver8finalizeEv+0x14>
  2eb766:	f795 fe57 	bl	281418 <_ZdaPv>
  2eb76a:	2300      	movs	r3, #0
  2eb76c:	60e3      	str	r3, [r4, #12]
  2eb76e:	60a3      	str	r3, [r4, #8]
  2eb770:	bd10      	pop	{r4, pc}
