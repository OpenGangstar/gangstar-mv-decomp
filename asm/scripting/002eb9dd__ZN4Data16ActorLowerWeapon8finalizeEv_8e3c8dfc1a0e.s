/* _ZN4Data16ActorLowerWeapon8finalizeEv
 * Data::ActorLowerWeapon::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49316
 * Address: 0x002eb9dd  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorLowerWeapon
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49316
 * Status: analysis listing
 */

002eb9dc <_ZN4Data16ActorLowerWeapon8finalizeEv>:
  2eb9dc:	b510      	push	{r4, lr}
  2eb9de:	1c04      	adds	r4, r0, #0
  2eb9e0:	68c0      	ldr	r0, [r0, #12]
  2eb9e2:	2800      	cmp	r0, #0
  2eb9e4:	d004      	beq.n	2eb9f0 <_ZN4Data16ActorLowerWeapon8finalizeEv+0x14>
  2eb9e6:	f795 fd17 	bl	281418 <_ZdaPv>
  2eb9ea:	2300      	movs	r3, #0
  2eb9ec:	60e3      	str	r3, [r4, #12]
  2eb9ee:	60a3      	str	r3, [r4, #8]
  2eb9f0:	bd10      	pop	{r4, pc}
