/* _ZN4Data17ActorUpdateHurdle8finalizeEv
 * Data::ActorUpdateHurdle::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68325
 * Address: 0x002eb5d5  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorUpdateHurdle
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68325
 * Status: analysis listing
 */

002eb5d4 <_ZN4Data17ActorUpdateHurdle8finalizeEv>:
  2eb5d4:	b510      	push	{r4, lr}
  2eb5d6:	1c04      	adds	r4, r0, #0
  2eb5d8:	68c0      	ldr	r0, [r0, #12]
  2eb5da:	2800      	cmp	r0, #0
  2eb5dc:	d004      	beq.n	2eb5e8 <_ZN4Data17ActorUpdateHurdle8finalizeEv+0x14>
  2eb5de:	f795 ff1b 	bl	281418 <_ZdaPv>
  2eb5e2:	2300      	movs	r3, #0
  2eb5e4:	60e3      	str	r3, [r4, #12]
  2eb5e6:	60a3      	str	r3, [r4, #8]
  2eb5e8:	bd10      	pop	{r4, pc}
