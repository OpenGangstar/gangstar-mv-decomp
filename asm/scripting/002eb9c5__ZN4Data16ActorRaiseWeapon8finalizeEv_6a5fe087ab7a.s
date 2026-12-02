/* _ZN4Data16ActorRaiseWeapon8finalizeEv
 * Data::ActorRaiseWeapon::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62589
 * Address: 0x002eb9c5  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorRaiseWeapon
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62589
 * Status: analysis listing
 */

002eb9c4 <_ZN4Data16ActorRaiseWeapon8finalizeEv>:
  2eb9c4:	b510      	push	{r4, lr}
  2eb9c6:	1c04      	adds	r4, r0, #0
  2eb9c8:	68c0      	ldr	r0, [r0, #12]
  2eb9ca:	2800      	cmp	r0, #0
  2eb9cc:	d004      	beq.n	2eb9d8 <_ZN4Data16ActorRaiseWeapon8finalizeEv+0x14>
  2eb9ce:	f795 fd23 	bl	281418 <_ZdaPv>
  2eb9d2:	2300      	movs	r3, #0
  2eb9d4:	60e3      	str	r3, [r4, #12]
  2eb9d6:	60a3      	str	r3, [r4, #8]
  2eb9d8:	bd10      	pop	{r4, pc}
