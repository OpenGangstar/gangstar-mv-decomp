/* _ZN4Data15ActorStartClimb8finalizeEv
 * Data::ActorStartClimb::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64112
 * Address: 0x002eb5ed  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorStartClimb
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64112
 * Status: analysis listing
 */

002eb5ec <_ZN4Data15ActorStartClimb8finalizeEv>:
  2eb5ec:	b510      	push	{r4, lr}
  2eb5ee:	1c04      	adds	r4, r0, #0
  2eb5f0:	68c0      	ldr	r0, [r0, #12]
  2eb5f2:	2800      	cmp	r0, #0
  2eb5f4:	d004      	beq.n	2eb600 <_ZN4Data15ActorStartClimb8finalizeEv+0x14>
  2eb5f6:	f795 ff0f 	bl	281418 <_ZdaPv>
  2eb5fa:	2300      	movs	r3, #0
  2eb5fc:	60e3      	str	r3, [r4, #12]
  2eb5fe:	60a3      	str	r3, [r4, #8]
  2eb600:	bd10      	pop	{r4, pc}
