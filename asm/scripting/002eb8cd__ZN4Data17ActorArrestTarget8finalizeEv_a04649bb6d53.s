/* _ZN4Data17ActorArrestTarget8finalizeEv
 * Data::ActorArrestTarget::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46401
 * Address: 0x002eb8cd  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorArrestTarget
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46401
 * Status: analysis listing
 */

002eb8cc <_ZN4Data17ActorArrestTarget8finalizeEv>:
  2eb8cc:	b510      	push	{r4, lr}
  2eb8ce:	1c04      	adds	r4, r0, #0
  2eb8d0:	68c0      	ldr	r0, [r0, #12]
  2eb8d2:	2800      	cmp	r0, #0
  2eb8d4:	d004      	beq.n	2eb8e0 <_ZN4Data17ActorArrestTarget8finalizeEv+0x14>
  2eb8d6:	f795 fd9f 	bl	281418 <_ZdaPv>
  2eb8da:	2300      	movs	r3, #0
  2eb8dc:	60e3      	str	r3, [r4, #12]
  2eb8de:	60a3      	str	r3, [r4, #8]
  2eb8e0:	bd10      	pop	{r4, pc}
