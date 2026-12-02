/* _ZN4Data14ActorSetWeapon8finalizeEv
 * Data::ActorSetWeapon::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48242
 * Address: 0x002eb86d  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSetWeapon
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48242
 * Status: analysis listing
 */

002eb86c <_ZN4Data14ActorSetWeapon8finalizeEv>:
  2eb86c:	b510      	push	{r4, lr}
  2eb86e:	1c04      	adds	r4, r0, #0
  2eb870:	6900      	ldr	r0, [r0, #16]
  2eb872:	2800      	cmp	r0, #0
  2eb874:	d004      	beq.n	2eb880 <_ZN4Data14ActorSetWeapon8finalizeEv+0x14>
  2eb876:	f795 fdcf 	bl	281418 <_ZdaPv>
  2eb87a:	2300      	movs	r3, #0
  2eb87c:	6123      	str	r3, [r4, #16]
  2eb87e:	60e3      	str	r3, [r4, #12]
  2eb880:	bd10      	pop	{r4, pc}
