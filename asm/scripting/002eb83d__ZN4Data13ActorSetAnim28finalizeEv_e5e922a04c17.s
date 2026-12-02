/* _ZN4Data13ActorSetAnim28finalizeEv
 * Data::ActorSetAnim2::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66009
 * Address: 0x002eb83d  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSetAnim2
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66009
 * Status: analysis listing
 */

002eb83c <_ZN4Data13ActorSetAnim28finalizeEv>:
  2eb83c:	b510      	push	{r4, lr}
  2eb83e:	1c04      	adds	r4, r0, #0
  2eb840:	6940      	ldr	r0, [r0, #20]
  2eb842:	2800      	cmp	r0, #0
  2eb844:	d004      	beq.n	2eb850 <_ZN4Data13ActorSetAnim28finalizeEv+0x14>
  2eb846:	f795 fde7 	bl	281418 <_ZdaPv>
  2eb84a:	2300      	movs	r3, #0
  2eb84c:	6163      	str	r3, [r4, #20]
  2eb84e:	6123      	str	r3, [r4, #16]
  2eb850:	bd10      	pop	{r4, pc}
