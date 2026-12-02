/* _ZN4Data13ActorCanFight8finalizeEv
 * Data::ActorCanFight::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52643
 * Address: 0x002ebca5  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorCanFight
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52643
 * Status: analysis listing
 */

002ebca4 <_ZN4Data13ActorCanFight8finalizeEv>:
  2ebca4:	b510      	push	{r4, lr}
  2ebca6:	1c04      	adds	r4, r0, #0
  2ebca8:	6900      	ldr	r0, [r0, #16]
  2ebcaa:	2800      	cmp	r0, #0
  2ebcac:	d004      	beq.n	2ebcb8 <_ZN4Data13ActorCanFight8finalizeEv+0x14>
  2ebcae:	f795 fbb3 	bl	281418 <_ZdaPv>
  2ebcb2:	2300      	movs	r3, #0
  2ebcb4:	6123      	str	r3, [r4, #16]
  2ebcb6:	60e3      	str	r3, [r4, #12]
  2ebcb8:	bd10      	pop	{r4, pc}
