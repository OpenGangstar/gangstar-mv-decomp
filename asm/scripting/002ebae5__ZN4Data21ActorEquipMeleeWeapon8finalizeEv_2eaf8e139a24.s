/* _ZN4Data21ActorEquipMeleeWeapon8finalizeEv
 * Data::ActorEquipMeleeWeapon::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57738
 * Address: 0x002ebae5  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorEquipMeleeWeapon
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57738
 * Status: analysis listing
 */

002ebae4 <_ZN4Data21ActorEquipMeleeWeapon8finalizeEv>:
  2ebae4:	b510      	push	{r4, lr}
  2ebae6:	1c04      	adds	r4, r0, #0
  2ebae8:	68c0      	ldr	r0, [r0, #12]
  2ebaea:	2800      	cmp	r0, #0
  2ebaec:	d004      	beq.n	2ebaf8 <_ZN4Data21ActorEquipMeleeWeapon8finalizeEv+0x14>
  2ebaee:	f795 fc93 	bl	281418 <_ZdaPv>
  2ebaf2:	2300      	movs	r3, #0
  2ebaf4:	60e3      	str	r3, [r4, #12]
  2ebaf6:	60a3      	str	r3, [r4, #8]
  2ebaf8:	bd10      	pop	{r4, pc}
