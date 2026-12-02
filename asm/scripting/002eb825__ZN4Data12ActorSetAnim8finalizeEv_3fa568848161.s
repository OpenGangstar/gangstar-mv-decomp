/* _ZN4Data12ActorSetAnim8finalizeEv
 * Data::ActorSetAnim::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51300
 * Address: 0x002eb825  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSetAnim
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51300
 * Status: analysis listing
 */

002eb824 <_ZN4Data12ActorSetAnim8finalizeEv>:
  2eb824:	b510      	push	{r4, lr}
  2eb826:	1c04      	adds	r4, r0, #0
  2eb828:	6980      	ldr	r0, [r0, #24]
  2eb82a:	2800      	cmp	r0, #0
  2eb82c:	d004      	beq.n	2eb838 <_ZN4Data12ActorSetAnim8finalizeEv+0x14>
  2eb82e:	f795 fdf3 	bl	281418 <_ZdaPv>
  2eb832:	2300      	movs	r3, #0
  2eb834:	61a3      	str	r3, [r4, #24]
  2eb836:	6163      	str	r3, [r4, #20]
  2eb838:	bd10      	pop	{r4, pc}
