/* _ZN4Data17ActorBumpManeuver8finalizeEv
 * Data::ActorBumpManeuver::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54294
 * Address: 0x002eb775  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorBumpManeuver
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54294
 * Status: analysis listing
 */

002eb774 <_ZN4Data17ActorBumpManeuver8finalizeEv>:
  2eb774:	b510      	push	{r4, lr}
  2eb776:	1c04      	adds	r4, r0, #0
  2eb778:	68c0      	ldr	r0, [r0, #12]
  2eb77a:	2800      	cmp	r0, #0
  2eb77c:	d004      	beq.n	2eb788 <_ZN4Data17ActorBumpManeuver8finalizeEv+0x14>
  2eb77e:	f795 fe4b 	bl	281418 <_ZdaPv>
  2eb782:	2300      	movs	r3, #0
  2eb784:	60e3      	str	r3, [r4, #12]
  2eb786:	60a3      	str	r3, [r4, #8]
  2eb788:	bd10      	pop	{r4, pc}
