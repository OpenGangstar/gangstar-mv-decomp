/* _ZN4Data13ActorMeleeHit8finalizeEv
 * Data::ActorMeleeHit::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59599
 * Address: 0x002eb9f5  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorMeleeHit
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59599
 * Status: analysis listing
 */

002eb9f4 <_ZN4Data13ActorMeleeHit8finalizeEv>:
  2eb9f4:	b510      	push	{r4, lr}
  2eb9f6:	1c04      	adds	r4, r0, #0
  2eb9f8:	68c0      	ldr	r0, [r0, #12]
  2eb9fa:	2800      	cmp	r0, #0
  2eb9fc:	d004      	beq.n	2eba08 <_ZN4Data13ActorMeleeHit8finalizeEv+0x14>
  2eb9fe:	f795 fd0b 	bl	281418 <_ZdaPv>
  2eba02:	2300      	movs	r3, #0
  2eba04:	60e3      	str	r3, [r4, #12]
  2eba06:	60a3      	str	r3, [r4, #8]
  2eba08:	bd10      	pop	{r4, pc}
