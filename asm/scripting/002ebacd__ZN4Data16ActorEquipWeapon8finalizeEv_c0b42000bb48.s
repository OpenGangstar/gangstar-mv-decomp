/* _ZN4Data16ActorEquipWeapon8finalizeEv
 * Data::ActorEquipWeapon::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69846
 * Address: 0x002ebacd  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorEquipWeapon
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69846
 * Status: analysis listing
 */

002ebacc <_ZN4Data16ActorEquipWeapon8finalizeEv>:
  2ebacc:	b510      	push	{r4, lr}
  2ebace:	1c04      	adds	r4, r0, #0
  2ebad0:	68c0      	ldr	r0, [r0, #12]
  2ebad2:	2800      	cmp	r0, #0
  2ebad4:	d004      	beq.n	2ebae0 <_ZN4Data16ActorEquipWeapon8finalizeEv+0x14>
  2ebad6:	f795 fc9f 	bl	281418 <_ZdaPv>
  2ebada:	2300      	movs	r3, #0
  2ebadc:	60e3      	str	r3, [r4, #12]
  2ebade:	60a3      	str	r3, [r4, #8]
  2ebae0:	bd10      	pop	{r4, pc}
