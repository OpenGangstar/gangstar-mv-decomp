/* _ZN4Data16VehicleStopChase8finalizeEv
 * Data::VehicleStopChase::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54996
 * Address: 0x002ebd65  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::VehicleStopChase
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54996
 * Status: analysis listing
 */

002ebd64 <_ZN4Data16VehicleStopChase8finalizeEv>:
  2ebd64:	b510      	push	{r4, lr}
  2ebd66:	1c04      	adds	r4, r0, #0
  2ebd68:	68c0      	ldr	r0, [r0, #12]
  2ebd6a:	2800      	cmp	r0, #0
  2ebd6c:	d004      	beq.n	2ebd78 <_ZN4Data16VehicleStopChase8finalizeEv+0x14>
  2ebd6e:	f795 fb53 	bl	281418 <_ZdaPv>
  2ebd72:	2300      	movs	r3, #0
  2ebd74:	60e3      	str	r3, [r4, #12]
  2ebd76:	60a3      	str	r3, [r4, #8]
  2ebd78:	bd10      	pop	{r4, pc}
