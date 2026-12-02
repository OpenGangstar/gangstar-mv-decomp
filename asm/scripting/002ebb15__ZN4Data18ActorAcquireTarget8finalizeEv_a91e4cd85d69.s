/* _ZN4Data18ActorAcquireTarget8finalizeEv
 * Data::ActorAcquireTarget::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67558
 * Address: 0x002ebb15  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorAcquireTarget
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67558
 * Status: analysis listing
 */

002ebb14 <_ZN4Data18ActorAcquireTarget8finalizeEv>:
  2ebb14:	b510      	push	{r4, lr}
  2ebb16:	1c04      	adds	r4, r0, #0
  2ebb18:	68c0      	ldr	r0, [r0, #12]
  2ebb1a:	2800      	cmp	r0, #0
  2ebb1c:	d004      	beq.n	2ebb28 <_ZN4Data18ActorAcquireTarget8finalizeEv+0x14>
  2ebb1e:	f795 fc7b 	bl	281418 <_ZdaPv>
  2ebb22:	2300      	movs	r3, #0
  2ebb24:	60e3      	str	r3, [r4, #12]
  2ebb26:	60a3      	str	r3, [r4, #8]
  2ebb28:	bd10      	pop	{r4, pc}
