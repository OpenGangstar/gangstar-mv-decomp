/* _ZN4Data17ActorStopShooting8finalizeEv
 * Data::ActorStopShooting::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66958
 * Address: 0x002eba6d  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorStopShooting
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66958
 * Status: analysis listing
 */

002eba6c <_ZN4Data17ActorStopShooting8finalizeEv>:
  2eba6c:	b510      	push	{r4, lr}
  2eba6e:	1c04      	adds	r4, r0, #0
  2eba70:	68c0      	ldr	r0, [r0, #12]
  2eba72:	2800      	cmp	r0, #0
  2eba74:	d004      	beq.n	2eba80 <_ZN4Data17ActorStopShooting8finalizeEv+0x14>
  2eba76:	f795 fccf 	bl	281418 <_ZdaPv>
  2eba7a:	2300      	movs	r3, #0
  2eba7c:	60e3      	str	r3, [r4, #12]
  2eba7e:	60a3      	str	r3, [r4, #8]
  2eba80:	bd10      	pop	{r4, pc}
