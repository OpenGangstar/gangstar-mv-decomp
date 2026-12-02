/* _ZN4Data25ActorSteerTowardDeepWater8finalizeEv
 * Data::ActorSteerTowardDeepWater::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56563
 * Address: 0x002eb6cd  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSteerTowardDeepWater
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56563
 * Status: analysis listing
 */

002eb6cc <_ZN4Data25ActorSteerTowardDeepWater8finalizeEv>:
  2eb6cc:	b510      	push	{r4, lr}
  2eb6ce:	1c04      	adds	r4, r0, #0
  2eb6d0:	68c0      	ldr	r0, [r0, #12]
  2eb6d2:	2800      	cmp	r0, #0
  2eb6d4:	d004      	beq.n	2eb6e0 <_ZN4Data25ActorSteerTowardDeepWater8finalizeEv+0x14>
  2eb6d6:	f795 fe9f 	bl	281418 <_ZdaPv>
  2eb6da:	2300      	movs	r3, #0
  2eb6dc:	60e3      	str	r3, [r4, #12]
  2eb6de:	60a3      	str	r3, [r4, #8]
  2eb6e0:	bd10      	pop	{r4, pc}
