/* _ZN4Data18ActorUnequipWeapon8finalizeEv
 * Data::ActorUnequipWeapon::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62920
 * Address: 0x002ebafd  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorUnequipWeapon
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62920
 * Status: analysis listing
 */

002ebafc <_ZN4Data18ActorUnequipWeapon8finalizeEv>:
  2ebafc:	b510      	push	{r4, lr}
  2ebafe:	1c04      	adds	r4, r0, #0
  2ebb00:	68c0      	ldr	r0, [r0, #12]
  2ebb02:	2800      	cmp	r0, #0
  2ebb04:	d004      	beq.n	2ebb10 <_ZN4Data18ActorUnequipWeapon8finalizeEv+0x14>
  2ebb06:	f795 fc87 	bl	281418 <_ZdaPv>
  2ebb0a:	2300      	movs	r3, #0
  2ebb0c:	60e3      	str	r3, [r4, #12]
  2ebb0e:	60a3      	str	r3, [r4, #8]
  2ebb10:	bd10      	pop	{r4, pc}
