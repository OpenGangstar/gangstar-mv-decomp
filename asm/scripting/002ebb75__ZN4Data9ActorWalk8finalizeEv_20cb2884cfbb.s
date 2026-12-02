/* _ZN4Data9ActorWalk8finalizeEv
 * Data::ActorWalk::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62266
 * Address: 0x002ebb75  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorWalk
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62266
 * Status: analysis listing
 */

002ebb74 <_ZN4Data9ActorWalk8finalizeEv>:
  2ebb74:	b510      	push	{r4, lr}
  2ebb76:	1c04      	adds	r4, r0, #0
  2ebb78:	6900      	ldr	r0, [r0, #16]
  2ebb7a:	2800      	cmp	r0, #0
  2ebb7c:	d004      	beq.n	2ebb88 <_ZN4Data9ActorWalk8finalizeEv+0x14>
  2ebb7e:	f795 fc4b 	bl	281418 <_ZdaPv>
  2ebb82:	2300      	movs	r3, #0
  2ebb84:	6123      	str	r3, [r4, #16]
  2ebb86:	60e3      	str	r3, [r4, #12]
  2ebb88:	bd10      	pop	{r4, pc}
