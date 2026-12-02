/* _ZN4Data14VehicleSetLock8finalizeEv
 * Data::VehicleSetLock::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69880
 * Address: 0x002ebd7d  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::VehicleSetLock
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69880
 * Status: analysis listing
 */

002ebd7c <_ZN4Data14VehicleSetLock8finalizeEv>:
  2ebd7c:	b510      	push	{r4, lr}
  2ebd7e:	1c04      	adds	r4, r0, #0
  2ebd80:	6900      	ldr	r0, [r0, #16]
  2ebd82:	2800      	cmp	r0, #0
  2ebd84:	d004      	beq.n	2ebd90 <_ZN4Data14VehicleSetLock8finalizeEv+0x14>
  2ebd86:	f795 fb47 	bl	281418 <_ZdaPv>
  2ebd8a:	2300      	movs	r3, #0
  2ebd8c:	6123      	str	r3, [r4, #16]
  2ebd8e:	60e3      	str	r3, [r4, #12]
  2ebd90:	bd10      	pop	{r4, pc}
