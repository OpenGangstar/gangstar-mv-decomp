/* _ZN4Data12ActorSetMood8finalizeEv
 * Data::ActorSetMood::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59978
 * Address: 0x002eb855  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSetMood
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59978
 * Status: analysis listing
 */

002eb854 <_ZN4Data12ActorSetMood8finalizeEv>:
  2eb854:	b510      	push	{r4, lr}
  2eb856:	1c04      	adds	r4, r0, #0
  2eb858:	6900      	ldr	r0, [r0, #16]
  2eb85a:	2800      	cmp	r0, #0
  2eb85c:	d004      	beq.n	2eb868 <_ZN4Data12ActorSetMood8finalizeEv+0x14>
  2eb85e:	f795 fddb 	bl	281418 <_ZdaPv>
  2eb862:	2300      	movs	r3, #0
  2eb864:	6123      	str	r3, [r4, #16]
  2eb866:	60e3      	str	r3, [r4, #12]
  2eb868:	bd10      	pop	{r4, pc}
