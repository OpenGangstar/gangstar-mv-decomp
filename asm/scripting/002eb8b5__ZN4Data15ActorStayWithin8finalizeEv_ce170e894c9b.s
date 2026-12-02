/* _ZN4Data15ActorStayWithin8finalizeEv
 * Data::ActorStayWithin::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66684
 * Address: 0x002eb8b5  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorStayWithin
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66684
 * Status: analysis listing
 */

002eb8b4 <_ZN4Data15ActorStayWithin8finalizeEv>:
  2eb8b4:	b510      	push	{r4, lr}
  2eb8b6:	1c04      	adds	r4, r0, #0
  2eb8b8:	6940      	ldr	r0, [r0, #20]
  2eb8ba:	2800      	cmp	r0, #0
  2eb8bc:	d004      	beq.n	2eb8c8 <_ZN4Data15ActorStayWithin8finalizeEv+0x14>
  2eb8be:	f795 fdab 	bl	281418 <_ZdaPv>
  2eb8c2:	2300      	movs	r3, #0
  2eb8c4:	6163      	str	r3, [r4, #20]
  2eb8c6:	6123      	str	r3, [r4, #16]
  2eb8c8:	bd10      	pop	{r4, pc}
