/* _ZN4Data17ActorReloadWeapon8finalizeEv
 * Data::ActorReloadWeapon::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49265
 * Address: 0x002ebab5  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorReloadWeapon
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49265
 * Status: analysis listing
 */

002ebab4 <_ZN4Data17ActorReloadWeapon8finalizeEv>:
  2ebab4:	b510      	push	{r4, lr}
  2ebab6:	1c04      	adds	r4, r0, #0
  2ebab8:	68c0      	ldr	r0, [r0, #12]
  2ebaba:	2800      	cmp	r0, #0
  2ebabc:	d004      	beq.n	2ebac8 <_ZN4Data17ActorReloadWeapon8finalizeEv+0x14>
  2ebabe:	f795 fcab 	bl	281418 <_ZdaPv>
  2ebac2:	2300      	movs	r3, #0
  2ebac4:	60e3      	str	r3, [r4, #12]
  2ebac6:	60a3      	str	r3, [r4, #8]
  2ebac8:	bd10      	pop	{r4, pc}
