/* _ZN4Data14ActorSpyTarget8finalizeEv
 * Data::ActorSpyTarget::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64333
 * Address: 0x002eb89d  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSpyTarget
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64333
 * Status: analysis listing
 */

002eb89c <_ZN4Data14ActorSpyTarget8finalizeEv>:
  2eb89c:	b510      	push	{r4, lr}
  2eb89e:	1c04      	adds	r4, r0, #0
  2eb8a0:	6940      	ldr	r0, [r0, #20]
  2eb8a2:	2800      	cmp	r0, #0
  2eb8a4:	d004      	beq.n	2eb8b0 <_ZN4Data14ActorSpyTarget8finalizeEv+0x14>
  2eb8a6:	f795 fdb7 	bl	281418 <_ZdaPv>
  2eb8aa:	2300      	movs	r3, #0
  2eb8ac:	6163      	str	r3, [r4, #20]
  2eb8ae:	6123      	str	r3, [r4, #16]
  2eb8b0:	bd10      	pop	{r4, pc}
