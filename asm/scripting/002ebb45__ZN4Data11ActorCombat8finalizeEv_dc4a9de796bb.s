/* _ZN4Data11ActorCombat8finalizeEv
 * Data::ActorCombat::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51066
 * Address: 0x002ebb45  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorCombat
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51066
 * Status: analysis listing
 */

002ebb44 <_ZN4Data11ActorCombat8finalizeEv>:
  2ebb44:	b510      	push	{r4, lr}
  2ebb46:	1c04      	adds	r4, r0, #0
  2ebb48:	68c0      	ldr	r0, [r0, #12]
  2ebb4a:	2800      	cmp	r0, #0
  2ebb4c:	d004      	beq.n	2ebb58 <_ZN4Data11ActorCombat8finalizeEv+0x14>
  2ebb4e:	f795 fc63 	bl	281418 <_ZdaPv>
  2ebb52:	2300      	movs	r3, #0
  2ebb54:	60e3      	str	r3, [r4, #12]
  2ebb56:	60a3      	str	r3, [r4, #8]
  2ebb58:	bd10      	pop	{r4, pc}
