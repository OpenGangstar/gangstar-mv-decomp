/* _ZN4Data17ActorFollowTarget8finalizeEv
 * Data::ActorFollowTarget::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56644
 * Address: 0x002eb7e5  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorFollowTarget
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56644
 * Status: analysis listing
 */

002eb7e4 <_ZN4Data17ActorFollowTarget8finalizeEv>:
  2eb7e4:	b510      	push	{r4, lr}
  2eb7e6:	1c04      	adds	r4, r0, #0
  2eb7e8:	68c0      	ldr	r0, [r0, #12]
  2eb7ea:	2800      	cmp	r0, #0
  2eb7ec:	d004      	beq.n	2eb7f8 <_ZN4Data17ActorFollowTarget8finalizeEv+0x14>
  2eb7ee:	f795 fe13 	bl	281418 <_ZdaPv>
  2eb7f2:	2300      	movs	r3, #0
  2eb7f4:	60e3      	str	r3, [r4, #12]
  2eb7f6:	60a3      	str	r3, [r4, #8]
  2eb7f8:	bd10      	pop	{r4, pc}
