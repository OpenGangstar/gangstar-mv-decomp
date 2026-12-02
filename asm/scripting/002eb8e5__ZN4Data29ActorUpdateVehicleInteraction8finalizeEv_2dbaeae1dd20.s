/* _ZN4Data29ActorUpdateVehicleInteraction8finalizeEv
 * Data::ActorUpdateVehicleInteraction::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50458
 * Address: 0x002eb8e5  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorUpdateVehicleInteraction
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50458
 * Status: analysis listing
 */

002eb8e4 <_ZN4Data29ActorUpdateVehicleInteraction8finalizeEv>:
  2eb8e4:	b510      	push	{r4, lr}
  2eb8e6:	1c04      	adds	r4, r0, #0
  2eb8e8:	6900      	ldr	r0, [r0, #16]
  2eb8ea:	2800      	cmp	r0, #0
  2eb8ec:	d004      	beq.n	2eb8f8 <_ZN4Data29ActorUpdateVehicleInteraction8finalizeEv+0x14>
  2eb8ee:	f795 fd93 	bl	281418 <_ZdaPv>
  2eb8f2:	2300      	movs	r3, #0
  2eb8f4:	6123      	str	r3, [r4, #16]
  2eb8f6:	60e3      	str	r3, [r4, #12]
  2eb8f8:	69a0      	ldr	r0, [r4, #24]
  2eb8fa:	2800      	cmp	r0, #0
  2eb8fc:	d004      	beq.n	2eb908 <_ZN4Data29ActorUpdateVehicleInteraction8finalizeEv+0x24>
  2eb8fe:	f795 fd8b 	bl	281418 <_ZdaPv>
  2eb902:	2300      	movs	r3, #0
  2eb904:	61a3      	str	r3, [r4, #24]
  2eb906:	6163      	str	r3, [r4, #20]
  2eb908:	bd10      	pop	{r4, pc}
