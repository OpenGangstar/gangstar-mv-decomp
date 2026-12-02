/* _ZN4Data25ActorApproachIntersection8finalizeEv
 * Data::ActorApproachIntersection::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54047
 * Address: 0x002eb6fd  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorApproachIntersection
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54047
 * Status: analysis listing
 */

002eb6fc <_ZN4Data25ActorApproachIntersection8finalizeEv>:
  2eb6fc:	b510      	push	{r4, lr}
  2eb6fe:	1c04      	adds	r4, r0, #0
  2eb700:	68c0      	ldr	r0, [r0, #12]
  2eb702:	2800      	cmp	r0, #0
  2eb704:	d004      	beq.n	2eb710 <_ZN4Data25ActorApproachIntersection8finalizeEv+0x14>
  2eb706:	f795 fe87 	bl	281418 <_ZdaPv>
  2eb70a:	2300      	movs	r3, #0
  2eb70c:	60e3      	str	r3, [r4, #12]
  2eb70e:	60a3      	str	r3, [r4, #8]
  2eb710:	bd10      	pop	{r4, pc}
