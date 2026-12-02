/* _ZN4Data17VehicleStartChase8finalizeEv
 * Data::VehicleStartChase::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62042
 * Address: 0x002ebd3d  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::VehicleStartChase
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62042
 * Status: analysis listing
 */

002ebd3c <_ZN4Data17VehicleStartChase8finalizeEv>:
  2ebd3c:	b510      	push	{r4, lr}
  2ebd3e:	1c04      	adds	r4, r0, #0
  2ebd40:	68c0      	ldr	r0, [r0, #12]
  2ebd42:	2800      	cmp	r0, #0
  2ebd44:	d004      	beq.n	2ebd50 <_ZN4Data17VehicleStartChase8finalizeEv+0x14>
  2ebd46:	f795 fb67 	bl	281418 <_ZdaPv>
  2ebd4a:	2300      	movs	r3, #0
  2ebd4c:	60e3      	str	r3, [r4, #12]
  2ebd4e:	60a3      	str	r3, [r4, #8]
  2ebd50:	6960      	ldr	r0, [r4, #20]
  2ebd52:	2800      	cmp	r0, #0
  2ebd54:	d004      	beq.n	2ebd60 <_ZN4Data17VehicleStartChase8finalizeEv+0x24>
  2ebd56:	f795 fb5f 	bl	281418 <_ZdaPv>
  2ebd5a:	2300      	movs	r3, #0
  2ebd5c:	6163      	str	r3, [r4, #20]
  2ebd5e:	6123      	str	r3, [r4, #16]
  2ebd60:	bd10      	pop	{r4, pc}
