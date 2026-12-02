/* _ZN4Data16ActorStartHurdle8finalizeEv
 * Data::ActorStartHurdle::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51525
 * Address: 0x002eb5bd  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorStartHurdle
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51525
 * Status: analysis listing
 */

002eb5bc <_ZN4Data16ActorStartHurdle8finalizeEv>:
  2eb5bc:	b510      	push	{r4, lr}
  2eb5be:	1c04      	adds	r4, r0, #0
  2eb5c0:	68c0      	ldr	r0, [r0, #12]
  2eb5c2:	2800      	cmp	r0, #0
  2eb5c4:	d004      	beq.n	2eb5d0 <_ZN4Data16ActorStartHurdle8finalizeEv+0x14>
  2eb5c6:	f795 ff27 	bl	281418 <_ZdaPv>
  2eb5ca:	2300      	movs	r3, #0
  2eb5cc:	60e3      	str	r3, [r4, #12]
  2eb5ce:	60a3      	str	r3, [r4, #8]
  2eb5d0:	bd10      	pop	{r4, pc}
