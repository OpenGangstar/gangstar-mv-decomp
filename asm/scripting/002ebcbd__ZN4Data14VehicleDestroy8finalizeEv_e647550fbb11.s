/* _ZN4Data14VehicleDestroy8finalizeEv
 * Data::VehicleDestroy::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59863
 * Address: 0x002ebcbd  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::VehicleDestroy
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59863
 * Status: analysis listing
 */

002ebcbc <_ZN4Data14VehicleDestroy8finalizeEv>:
  2ebcbc:	b510      	push	{r4, lr}
  2ebcbe:	1c04      	adds	r4, r0, #0
  2ebcc0:	68c0      	ldr	r0, [r0, #12]
  2ebcc2:	2800      	cmp	r0, #0
  2ebcc4:	d004      	beq.n	2ebcd0 <_ZN4Data14VehicleDestroy8finalizeEv+0x14>
  2ebcc6:	f795 fba7 	bl	281418 <_ZdaPv>
  2ebcca:	2300      	movs	r3, #0
  2ebccc:	60e3      	str	r3, [r4, #12]
  2ebcce:	60a3      	str	r3, [r4, #8]
  2ebcd0:	bd10      	pop	{r4, pc}
